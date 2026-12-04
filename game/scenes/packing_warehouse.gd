extends "res://scenes/warehouse_controls.gd"

const Session = preload("res://session/order_session.gd")
const Fulfillment = preload("res://session/order_fulfillment.gd")
const Layout = preload("res://session/packing_layout.gd")
const Lab = preload("res://scenes/physics_lab.gd")
const Dock = preload("res://ui/order_dock.gd")
const ItemMeshes = preload("res://art/item_meshes.gd")
const SettledHeap = preload("res://scenes/settled_heap.gd")
const MAX_ACTIVE_BODIES := 48
const MAX_NEIGHBORS_PER_WAKE := 12
const BOX_ORIGIN := Vector3(4.5, 0.06, 0.0)

var _session := Session.generate(Dock.SESSION_SEED)
var _fulfillment := Fulfillment.new(_session)
var _geometry: Dictionary[String, Array] = {}
var _catalog: Dictionary[String, Dictionary] = {}
var _packings: Dictionary[int, Dictionary] = {}
var _packed: Dictionary[int, Array] = {}
var _box_view: Node3D
var _dock: CanvasLayer
var _batches: Dictionary[String, MultiMesh] = {}
var _heap_bodies: Array[RigidBody3D] = []
var _moving: Dictionary[int, RigidBody3D] = {}
var _last_wake_point := Vector3.INF

func _enter_tree() -> void:
	$OrderDock.fulfillment = _fulfillment

func _ready() -> void:
	field_bounds = Vector2(6, 4.5)
	_distance = 8.0
	grab_lift = 0.30
	super._ready()
	$SampleBox.free()
	$DirectionalLight3D.shadow_enabled = false
	var floor_mesh := $Floor/Mesh.mesh.duplicate() as BoxMesh
	floor_mesh.size = Lab.FLOOR_SIZE
	$Floor/Mesh.mesh = floor_mesh
	var floor_shape := $Floor/Collision.shape.duplicate() as BoxShape3D
	floor_shape.size = Lab.FLOOR_SIZE
	$Floor/Collision.shape = floor_shape
	_add_boundary(Vector3(0, 0.6, 4.48), Vector3(12, 1.2, 0.04))
	_add_boundary(Vector3(0, 0.6, -4.48), Vector3(12, 1.2, 0.04))
	_add_boundary(Vector3(5.98, 0.6, 0), Vector3(0.04, 1.2, 9))
	_add_boundary(Vector3(-5.98, 0.6, 0), Vector3(0.04, 1.2, 9))
	_dock = $OrderDock
	for index in Session.CATALOG.size():
		var entry: Dictionary = Session.CATALOG[index]
		_catalog[entry.type] = entry
		var collision := BoxShape3D.new()
		collision.size = Vector3(entry.size_m.x, maxf(entry.size_m.y, 0.008), entry.size_m.z)
		_geometry[entry.type] = [ItemMeshes.make(entry.type, entry.size_m, Dock.ITEM_COLORS[index]), collision]
	_build_orders()
	_spawn_heap()
	_dock.order_selected.connect(_display_box)
	item_released.connect(_on_item_released)
	item_grabbed.connect(_wake_item)
	_display_box(1)
	_dock.show_status("Перетащи нужную вещь на список ящика")
	print("COLLECTIONEER_PACKING_READY ", _session.items.size())

func _add_boundary(point: Vector3, size: Vector3) -> void:
	var collider := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(size.x, maxf(size.y, 0.008), size.z)
	collider.shape = shape
	collider.position = point - $Floor.position
	$Floor.add_child(collider)

func _build_orders() -> void:
	for order: Dictionary in _session.orders:
		var types: Array[String] = []
		var sizes: Array[Vector3] = []
		for entry: Dictionary in Session.CATALOG:
			for count in order.required.get(entry.type, 0):
				types.append(entry.type)
				sizes.append(entry.size_m)
		var packing := Layout.arrange(sizes)
		packing["types"] = types
		packing["used"] = {}
		_packings[order.id] = packing
		_packed[order.id] = []

func _spawn_heap() -> void:
	var random := RandomNumberGenerator.new()
	random.seed = Dock.SESSION_SEED
	var positions := Lab._heap_positions(random)
	var indices := range(_session.items.size())
	for i in range(indices.size() - 1, 0, -1):
		var j := random.randi_range(0, i)
		var saved: int = indices[i]
		indices[i] = indices[j]
		indices[j] = saved
	var settling := has_meta("bake_heap")
	var transforms := PackedByteArray()
	if not settling:
		transforms = Marshalls.base64_to_raw(SettledHeap.DATA).decompress(_session.items.size() * 28, FileAccess.COMPRESSION_GZIP)
		assert(transforms.size() == _session.items.size() * 28, "Invalid settled heap data")
	var counts: Dictionary[String, int] = {}
	for item: Dictionary in _session.items:
		counts[item.type] = counts.get(item.type, 0) + 1
	for type: String in counts:
		var batch := MultiMesh.new()
		batch.transform_format = MultiMesh.TRANSFORM_3D
		batch.mesh = _geometry[type][0]
		batch.instance_count = counts[type]
		var visual := MultiMeshInstance3D.new()
		visual.multimesh = batch
		add_child(visual)
		_batches[type] = batch
		counts[type] = 0

	for index in indices.size():
		var item: Dictionary = _session.items[indices[index]]
		var entry := _catalog[item.type]
		var geometry := _geometry[item.type]
		var body := RigidBody3D.new()
		body.name = "Item%d" % item.id
		body.set_meta("item_id", item.id)
		body.set_meta("item_type", item.type)
		body.mass = entry.mass_kg
		body.continuous_cd = true
		if settling:
			body.position = positions[index] * Vector3(0.65, 0.57, 0.65)
			body.rotation.y = random.randf_range(-0.4, 0.4)
		else:
			var offset: int = (item.id - 1) * 28
			body.position = Vector3(transforms.decode_float(offset), transforms.decode_float(offset + 4), transforms.decode_float(offset + 8))
			body.quaternion = Quaternion(transforms.decode_float(offset + 12), transforms.decode_float(offset + 16), transforms.decode_float(offset + 20), transforms.decode_float(offset + 24)).normalized()
			body.freeze = true
		var slot: int = counts[item.type]
		counts[item.type] += 1
		body.set_meta("render_slot", slot)
		_batches[item.type].set_instance_transform(slot, body.transform)
		var collision := CollisionShape3D.new()
		collision.shape = geometry[1]
		body.add_child(collision)
		add_child(body)
		_heap_bodies.append(body)
		body.sleeping_state_changed.connect(_sync_sleep_state.bind(body))
		if not body.freeze and not body.sleeping and not settling:
			_moving[body.get_instance_id()] = body

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if is_instance_valid(_grabbed) and not _grabbed.is_queued_for_deletion() and _grabbed.position.distance_squared_to(_last_wake_point) > 0.09:
		_wake_near(_grabbed)
	for body: RigidBody3D in _moving.values():
		_sync_render(body)

func _wake_item(body: RigidBody3D) -> void:
	if not body.has_meta("item_type"):
		return
	_activate(body)
	_wake_near(body)
	_dock.show_status(_catalog[body.get_meta("item_type")].name)
	_dock.mark_pickup(body, camera)
	if OS.is_debug_build():
		print("COLLECTIONEER_ITEM_GRABBED")

func _activate(body: RigidBody3D) -> void:
	body.freeze = false
	body.sleeping = false
	_moving[body.get_instance_id()] = body

func _wake_near(body: RigidBody3D) -> void:
	_last_wake_point = body.position
	var available := mini(MAX_NEIGHBORS_PER_WAKE, MAX_ACTIVE_BODIES - _moving.size())
	if available <= 0:
		return
	var nearby: Array[RigidBody3D] = []
	for neighbor: RigidBody3D in _heap_bodies:
		if neighbor.freeze and not neighbor.is_queued_for_deletion() and neighbor.position.distance_squared_to(_last_wake_point) <= 0.64:
			nearby.append(neighbor)
	nearby.sort_custom(func(a: RigidBody3D, b: RigidBody3D):
		return a.position.distance_squared_to(_last_wake_point) < b.position.distance_squared_to(_last_wake_point)
	)
	for index in mini(available, nearby.size()):
		_activate(nearby[index])

func _freeze_settled(body: RigidBody3D) -> void:
	if is_instance_valid(body) and not body.is_queued_for_deletion() and body.sleeping and body != _grabbed:
		body.freeze = true

func _sync_sleep_state(body: RigidBody3D) -> void:
	if body.is_queued_for_deletion():
		return
	if body.sleeping:
		_sync_render(body)
		_moving.erase(body.get_instance_id())
		if not has_meta("bake_heap"):
			_freeze_settled.call_deferred(body)
	else:
		_moving[body.get_instance_id()] = body

func _sync_render(body: RigidBody3D) -> void:
	if is_instance_valid(body) and not body.is_queued_for_deletion():
		_batches[body.get_meta("item_type")].set_instance_transform(body.get_meta("render_slot"), body.transform)

func _release() -> void:
	super._release()
	if is_instance_valid(_dock):
		_dock.mark_pickup(null, camera)

func _on_item_released(body: RigidBody3D, point: Vector2) -> void:
	if not body.has_meta("item_id"):
		return
	var type: String = body.get_meta("item_type")
	if not _dock.accepts_drop(point):
		_dock.show_status(_catalog[type].name)
		return
	if not _pack(body, _dock.selected_order):
		_dock.show_status("%s не требуется в этом ящике" % _catalog[type].name)

func _pack(body: RigidBody3D, order_id: int) -> bool:
	var packing: Dictionary = _packings.get(order_id, {})
	if packing.is_empty() or not body.has_meta("item_id"):
		return false
	var type: String = body.get_meta("item_type")
	for index in packing.types.size():
		if packing.types[index] != type or packing.used.has(index):
			continue
		if not _fulfillment.deliver(body.get_meta("item_id"), order_id):
			return false
		packing.used[index] = true
		_packed[order_id].append({"type": type, "slot": packing.slots[index]})
		_wake_near(body)
		_moving.erase(body.get_instance_id())
		_heap_bodies.erase(body)
		_batches[type].set_instance_transform(body.get_meta("render_slot"), Transform3D(Basis.from_scale(Vector3.ZERO), Vector3.ZERO))
		body.queue_free()
		_display_box(_dock.selected_order)
		_dock.refresh_manifest()
		var message := "%s в ящике %d · осталось %d" % [_catalog[type].name, order_id, _fulfillment.remaining(order_id)]
		if _fulfillment.is_complete():
			message = "Все 100 ящиков собраны"
		_dock.show_status(message)
		print("COLLECTIONEER_ITEM_PACKED ", order_id, " ", type)
		return true
	return false

func _display_box(order_id: int) -> void:
	if is_instance_valid(_box_view):
		_box_view.queue_free()
	_box_view = Node3D.new()
	_box_view.position = BOX_ORIGIN
	add_child(_box_view)
	var inside: Vector3 = _packings[order_id].inside
	var wall := 0.025
	var color := Color(0.72, 0.45, 0.23)
	_add_box_part(Vector3(inside.x + wall * 2, wall, inside.z + wall * 2), Vector3(inside.x / 2, -wall / 2, inside.z / 2), color)
	for x in [-wall / 2, inside.x + wall / 2]:
		_add_box_part(Vector3(wall, inside.y, inside.z + wall * 2), Vector3(x, inside.y / 2, inside.z / 2), color)
	for z in [-wall / 2, inside.z + wall / 2]:
		_add_box_part(Vector3(inside.x, inside.y, wall), Vector3(inside.x / 2, inside.y / 2, z), color)
	for item: Dictionary in _packed[order_id]:
		var slot: AABB = item.slot
		_add_mesh(_box_view, _geometry[item.type][0], slot.get_center())

func _make_geometry(size: Vector3, color: Color) -> Array:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = material
	var shape := BoxShape3D.new()
	shape.size = Vector3(size.x, maxf(size.y, 0.008), size.z)
	return [mesh, shape]

func _add_box_part(size: Vector3, point: Vector3, color: Color) -> void:
	_add_mesh(_box_view, _make_geometry(size, color)[0], point)

func _add_mesh(parent: Node3D, resource: Mesh, point: Vector3) -> void:
	var visual := MeshInstance3D.new()
	visual.mesh = resource
	visual.position = point
	parent.add_child(visual)
