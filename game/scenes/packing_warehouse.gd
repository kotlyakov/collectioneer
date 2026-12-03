extends "res://scenes/warehouse_controls.gd"

const Session = preload("res://session/order_session.gd")
const Fulfillment = preload("res://session/order_fulfillment.gd")
const Layout = preload("res://session/packing_layout.gd")
const Lab = preload("res://scenes/physics_lab.gd")
const Dock = preload("res://ui/order_dock.gd")
const BOX_ORIGIN := Vector3(4.5, 0.06, 0.0)

var _session := Session.generate(Dock.SESSION_SEED)
var _fulfillment := Fulfillment.new(_session)
var _geometry: Dictionary[String, Array] = {}
var _catalog: Dictionary[String, Dictionary] = {}
var _packings: Dictionary[int, Dictionary] = {}
var _packed: Dictionary[int, Array] = {}
var _box_view: Node3D
var _dock: CanvasLayer

func _enter_tree() -> void:
	$OrderDock.fulfillment = _fulfillment

func _ready() -> void:
	field_bounds = Vector2(6, 4.5)
	_distance = 12.0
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
		_geometry[entry.type] = _make_geometry(entry.size_m, Dock.ITEM_COLORS[index])
	_build_orders()
	_spawn_heap()
	_dock.order_selected.connect(_display_box)
	item_released.connect(_on_item_released)
	item_grabbed.connect(func(body: RigidBody3D):
		if body.has_meta("item_type"):
			_dock.show_status(_catalog[body.get_meta("item_type")].name)
	)
	_display_box(1)
	_dock.show_status("Перетащи нужную вещь на список ящика")
	print("COLLECTIONEER_PACKING_READY ", _session.items.size())

func _add_boundary(point: Vector3, size: Vector3) -> void:
	var collider := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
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
		body.position = positions[index] * Vector3(0.65, 0.57, 0.65)
		body.rotation.y = random.randf_range(-0.4, 0.4)
		_add_mesh(body, geometry[0], Vector3.ZERO)
		var collision := CollisionShape3D.new()
		collision.shape = geometry[1]
		body.add_child(collision)
		add_child(body)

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
	shape.size = size
	return [mesh, shape]

func _add_box_part(size: Vector3, point: Vector3, color: Color) -> void:
	_add_mesh(_box_view, _make_geometry(size, color)[0], point)

func _add_mesh(parent: Node3D, resource: Mesh, point: Vector3) -> void:
	var visual := MeshInstance3D.new()
	visual.mesh = resource
	visual.position = point
	parent.add_child(visual)
