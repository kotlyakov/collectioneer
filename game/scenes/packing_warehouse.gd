extends "res://scenes/warehouse_controls.gd"

const Session = preload("res://session/order_session.gd")
const Fulfillment = preload("res://session/order_fulfillment.gd")
const Layout = preload("res://session/packing_layout.gd")
const Lab = preload("res://scenes/physics_lab.gd")
const Dock = preload("res://ui/order_dock.gd")
const ItemRender = preload("res://scenes/room_item_render.gd")
const ItemMeshes = preload("res://art/item_meshes.gd")
const SettledHeap = preload("res://scenes/settled_heap.gd")
const MEASURE_DURATION_USEC := 10_000_000
const MAX_ACTIVE_BODIES := 48
const MAX_NEIGHBORS_PER_WAKE := 12
const Checkpoint = preload("res://session/session_checkpoint.gd")
const Room = preload("res://scenes/room_furniture.gd")

var _session := Session.generate(Dock.SESSION_SEED)
var _fulfillment := Fulfillment.new(_session)
var _geometry: Dictionary[String, Array] = {}
var _catalog: Dictionary[String, Dictionary] = {}
var _packings: Dictionary[int, Dictionary] = {}
var _packed: Dictionary[int, Array] = {}
var _room: Node3D
var _quiet_ticks: Dictionary[int, int] = {}
var _quiet_origin: Dictionary[int, Vector3] = {}
var _frame_samples: Array[float] = []
var _drag_samples: Array[float] = []
var _grab_latency_samples: Array[float] = []
var _camera_samples: Array[float] = []
var _idle_samples: Array[float] = []
var _previous_camera_pose := Transform3D.IDENTITY
var _previous_camera_fov := 0.0
var _idle_render_peak := Vector3i.ZERO
var _camera_render_peak := Vector3i.ZERO
var _active_bodies_peak := 0
var _measure_viewport_size := Vector2i.ZERO
var _measure_start := 0
var _previous_frame := 0
var _previous_render_scale := 1.0
var _stats: Label
const Feedback = preload("res://session/game_feedback.gd")
var _feedback := Feedback.new()
var settings_path := Feedback.SETTINGS_PATH
const GestureTutorial = preload("res://ui/gesture_tutorial.gd")

var tutorial_path := ""
var _tutorial: GestureTutorial
var _dock: CanvasLayer
var _item_render: Node3D
var _rejection_random := RandomNumberGenerator.new()
var _heap_bodies: Array[RigidBody3D] = []
var _rest_cells: Dictionary[Vector3i, Dictionary] = {}
var _moving: Dictionary[int, RigidBody3D] = {}
var _last_wake_point := Vector3.INF
var save_path := "user://room-checkpoint.dat"
var _deliveries: Array[Vector2i] = []
var _save_dirty := false
var _save_delay := 0.0

func _enter_tree() -> void:
	$OrderDock.fulfillment = _fulfillment

func _ready() -> void:
	var setup_start := Time.get_ticks_usec()
	var zoom := Feedback.read_zoom(settings_path)
	pinch_zoom_sensitivity = zoom / 100.0
	_feedback.settings = Feedback.read_settings(settings_path)
	add_child(_feedback)
	if OS.is_debug_build():
		print("COLLECTIONEER_ZOOM_APPLIED ", zoom)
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
	if Engine.has_singleton(&"CollectioneerDemoAds"):
		_dock.order_closed.connect(_show_order_demo_ad)
	var catalog_start := Time.get_ticks_usec()
	var viewport_root := get_tree().root
	var reuse_geometry := viewport_root.has_meta(&"warehouse_item_geometry")
	if reuse_geometry:
		_geometry = viewport_root.get_meta(&"warehouse_item_geometry")
	var primitives := {}
	for index in Session.CATALOG.size():
		var entry: Dictionary = Session.CATALOG[index]
		_catalog[entry.type] = entry
		if not reuse_geometry:
			var collision := BoxShape3D.new()
			collision.size = Vector3(entry.size_m.x, maxf(entry.size_m.y, 0.008), entry.size_m.z)
			var resources := [ItemMeshes.make(entry.type, entry.size_m, entry.get("color", Dock.realistic_item_color(entry.type, index)), primitives), collision]
			resources.make_read_only()
			_geometry[entry.type] = resources
	# Meshes and item shapes are read-only resources shared by room instances.
	if not reuse_geometry:
		_geometry.make_read_only()
		viewport_root.set_meta(&"warehouse_item_geometry", _geometry)
	var room_start := Time.get_ticks_usec()
	_room = Room.new()
	add_child(_room)
	_build_orders()
	var heap_start := Time.get_ticks_usec()
	var reuse_lod := false
	if not has_meta("bake_heap"):
		_item_render = ItemRender.new()
		reuse_lod = _item_render.configure(_geometry, viewport_root)
		add_child(_item_render)
		if OS.is_debug_build():
			_item_render.start_batch_profile()
	var bodies_start := Time.get_ticks_usec()
	_spawn_heap()
	var restore_start := Time.get_ticks_usec()
	_dock.set_item_thumbnails(_geometry)
	_dock.order_selected.connect(_refresh_packed_preview)
	_restore_checkpoint()
	_dock.order_selected.connect(func(_id: int): _save_dirty = true)

	item_released.connect(_on_item_released)
	item_grabbed.connect(_wake_item)
	_stats = Label.new()
	_stats.name = "DebugFrameStats"
	_stats.position = Vector2(320, 28)
	_stats.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_dock.add_child(_stats)
	set_process(false)
	if not _fulfillment.is_complete():
		_dock.show_status("Перетащи вещь в открытый ящик посередине")
	if not tutorial_path.is_empty() and not _fulfillment.is_complete():
		_tutorial = GestureTutorial.new(tutorial_path)
		add_child(_tutorial)
		_tutorial.hint_visibility_changed.connect(_dock.set_tutorial_visible)
		_dock.carousel_positioned.connect(_tutorial.offer.bind("drag"), CONNECT_ONE_SHOT)
	if OS.is_debug_build() and not has_meta("bake_heap"):
		var end := Time.get_ticks_usec()
		print("COLLECTIONEER_WAREHOUSE_SETUP total_us=%d catalog_us=%d room_orders_us=%d heap_us=%d restore_ui_us=%d geometry_reused=%d" % [
			end - setup_start, room_start - catalog_start, heap_start - room_start,
			restore_start - heap_start, end - restore_start, int(reuse_geometry)
		])
		var inventory: Vector4i = _item_render.mesh_inventory()
		print("COLLECTIONEER_HEAP_SETUP visual_us=%d bodies_us=%d lod_reused=%d lod_meshes=%d lod_vertices=%d lod_indices=%d lod_buffer_bytes=%d" % [
			bodies_start - heap_start, restore_start - bodies_start, int(reuse_lod),
			inventory.x, inventory.y, inventory.z, inventory.w
		])
		_finish_initial_batch_profile.call_deferred()
	print("COLLECTIONEER_PACKING_READY ", _session.items.size())

func _finish_initial_batch_profile() -> void:
	print("COLLECTIONEER_HEAP_INITIAL_BATCH ", _item_render.finish_batch_profile())

func _refresh_packed_preview(order_id: int) -> void:
	_dock.show_packed_items(_packings[order_id].inside, _packed[order_id], _geometry)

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

	var anchors: Array[Dictionary] = _room.item_anchors()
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
			_place_in_room(body, item.type, entry.size_m, anchors)
			body.freeze = true
		body.set_meta("spawn_pose", body.transform)
		var collision := CollisionShape3D.new()
		collision.shape = geometry[1]
		body.add_child(collision)
		add_child(body)
		_heap_bodies.append(body)
		if body.freeze:
			_index_resting(body)
		body.sleeping_state_changed.connect(_sync_sleep_state.bind(body))
		if not body.freeze and not body.sleeping and not settling:
			_moving[body.get_instance_id()] = body

func _place_in_room(body: RigidBody3D, type: String, item_size: Vector3, anchors: Array[Dictionary]) -> void:
	for index in anchors.size():
		var slot := anchors[index]
		if slot.zone == "Hanging":
			if type != "jacket":
				continue
			body.quaternion = (Quaternion(Vector3.UP, PI / 2) * Quaternion(Vector3.RIGHT, PI / 2)).normalized()
			body.position = slot.point
		else:
			if item_size.x > 0.235 or item_size.z > (0.17 if slot.small else 0.235):
				continue
			if slot.zone == "Chair" and type == "banknote":
				continue
			var shape := _geometry[type][1] as BoxShape3D
			body.rotation = Vector3.ZERO
			body.position = slot.point + Vector3.UP * shape.size.y * 0.5
		body.set_meta("room_zone", slot.zone)
		anchors.remove_at(index)
		return
	var scattered_id := int(body.get_meta("item_id"))
	if scattered_id <= 132:
		var cell := (scattered_id - 1) % 66
		var side := -1.0 if scattered_id <= 66 else 1.0
		var x := 3.22 + float(cell % 6) * 0.39
		var z := -0.75 + floorf(cell / 6.0) * 0.39
		var jitter := sin(scattered_id * 12.9898) * 0.045
		var shape := _geometry[type][1] as BoxShape3D
		body.rotation = Vector3(0, jitter * 12, 0)
		body.position = Vector3(side * (x + jitter), shape.size.y * 0.5, z - jitter)
		body.set_meta("room_zone", "Floor")
		return
	var point := body.position
	var drift := Vector3(point.x * 0.26 + 0.19 * sin(point.z * 1.6), 0.0, point.z * 0.22 + 0.18 * cos(point.x * 1.7))
	body.position += drift
	body.set_meta("room_zone", "Floor")

func _physics_process(delta: float) -> void:
	super._physics_process(delta)
	if not _moving.is_empty():
		_save_dirty = true
	if _save_dirty and not save_path.is_empty() and not has_meta("bake_heap"):
		_save_delay += delta
		if _save_delay >= 2.0 and not is_instance_valid(_grabbed):
			save_checkpoint()
	if is_instance_valid(_grabbed) and not _grabbed.is_queued_for_deletion() and _grabbed.position.distance_squared_to(_last_wake_point) > 0.09:
		_wake_near(_grabbed)
	if is_instance_valid(_grabbed) and not _touches.is_empty():
		_dock.follow_carry(_touches.values()[0])
	if is_instance_valid(_room):
		_room.update_view(camera.global_position)
	if is_processing() and Time.get_ticks_usec() >= _measure_start:
		_active_bodies_peak = maxi(_active_bodies_peak, _moving.size())
	for body: RigidBody3D in _moving.values():
		_stabilize_floor_contact(body)

func _grab_completed(started_usec: int, completed_usec: int) -> void:
	if is_processing() and started_usec >= _measure_start and completed_usec < _measure_start + MEASURE_DURATION_USEC:
		_grab_latency_samples.append((completed_usec - started_usec) / 1000.0)

var performance_report_path := "user://performance-report.cfg"

func performance_report(include_context := false) -> String:
	var report := ConfigFile.new()
	report.load(performance_report_path)
	var entries := PackedStringArray()
	for section in ["100", "75"]:
		if not report.has_section_key(section, "summary"):
			continue
		var summary: String = report.get_value(section, "summary")
		if include_context and report.has_section_key(section, "build"):
			summary += "\nСборка: %s · ОС: %s %s\nИгровая область: %d×%d · seed %d" % [
				report.get_value(section, "build"),
				report.get_value(section, "os", ""),
				report.get_value(section, "os_version", ""),
				report.get_value(section, "viewport_width", 0),
				report.get_value(section, "viewport_height", 0),
				report.get_value(section, "seed", 0),
			]
		if include_context and report.has_section_key(section, "active_bodies_peak"):
			summary += "\nПик активных тел: %d" % report.get_value(section, "active_bodies_peak")
		if include_context and report.has_section_key(section, "grab_latency_count"):
			var count: int = report.get_value(section, "grab_latency_count")
			summary += "\nЗахваты: %d" % count
			if count > 0:
				summary += " · p95 %.1f мс · p99 %.1f мс" % [
					report.get_value(section, "grab_latency_p95_ms"),
					report.get_value(section, "grab_latency_p99_ms"),
				]
		entries.append(summary)
	if entries.is_empty() and not include_context:
		return "Сначала выполните замер игровой комнаты."
	return "\n\n".join(entries)

func measure_gameplay(scale_3d := 1.0) -> void:
	if is_processing():
		return
	_measure_viewport_size = Vector2i(get_viewport().get_visible_rect().size)
	_previous_render_scale = get_viewport().scaling_3d_scale
	get_viewport().scaling_3d_scale = scale_3d
	_frame_samples.clear()
	_drag_samples.clear()
	_grab_latency_samples.clear()
	_camera_samples.clear()
	_idle_samples.clear()
	_idle_render_peak = Vector3i.ZERO
	_camera_render_peak = Vector3i.ZERO
	_active_bodies_peak = 0
	_previous_camera_pose = camera.transform
	_previous_camera_fov = camera.fov
	_measure_start = Time.get_ticks_usec() + 1_000_000
	_previous_frame = 0
	_stats.text = "Замер игровой комнаты · 3D %d%%" % roundi(scale_3d * 100)
	set_process(true)
	print("COLLECTIONEER_GAMEPLAY_MEASURE scale=", roundi(scale_3d * 100))

func _process(_delta: float) -> void:
	var now := Time.get_ticks_usec()
	if now < _measure_start:
		return
	if _previous_frame == 0:
		_previous_frame = now
		_previous_camera_pose = camera.transform
		_previous_camera_fov = camera.fov
		if is_instance_valid(_item_render):
			_item_render.start_batch_profile()
		return
	var frame_ms := (now - _previous_frame) / 1000.0
	_frame_samples.append(frame_ms)
	var camera_moved := camera.transform != _previous_camera_pose or camera.fov != _previous_camera_fov
	if is_instance_valid(_grabbed):
		_drag_samples.append(frame_ms)
	elif camera_moved:
		_camera_samples.append(frame_ms)
		_camera_render_peak = _camera_render_peak.max(_render_counters())
	else:
		_idle_samples.append(frame_ms)
		_idle_render_peak = _idle_render_peak.max(_render_counters())
	_previous_camera_pose = camera.transform
	_previous_camera_fov = camera.fov
	_previous_frame = now
	if now - _measure_start < MEASURE_DURATION_USEC:
		return
	set_process(false)
	var percent := roundi(get_viewport().scaling_3d_scale * 100)
	get_viewport().scaling_3d_scale = _previous_render_scale
	_stats.text = _frame_summary(_frame_samples)
	var idle_summary := _frame_summary(_idle_samples)
	var camera_summary := _frame_summary(_camera_samples)
	var drag_summary := _frame_summary(_drag_samples)
	var details := "idle[%s] camera[%s] drag[%s]" % [idle_summary, camera_summary, drag_summary]
	var batch_summary := ""
	print("COLLECTIONEER_GAMEPLAY_RESULT scale=", percent, " ", _stats.text, " ", details)
	if is_instance_valid(_item_render):
		batch_summary = _item_render.finish_batch_profile()
		print("COLLECTIONEER_BATCH_RESULT scale=", percent, " ", batch_summary)
	print("COLLECTIONEER_RENDER_RESULT scale=%d idle_draws=%d idle_primitives=%d idle_shadow_draws=%d camera_draws=%d camera_primitives=%d camera_shadow_draws=%d" % [
		percent, _idle_render_peak.x, _idle_render_peak.y, _idle_render_peak.z,
		_camera_render_peak.x, _camera_render_peak.y, _camera_render_peak.z
	])
	var grab_count := _grab_latency_samples.size()
	var grab_p95_ms := 0.0
	var grab_p99_ms := 0.0
	var grab_details := "count=%d" % grab_count
	if grab_count > 0:
		_grab_latency_samples.sort()
		grab_p95_ms = _grab_latency_samples[ceili(grab_count * 0.95) - 1]
		grab_p99_ms = _grab_latency_samples[ceili(grab_count * 0.99) - 1]
		grab_details += " p95_ms=%.3f p99_ms=%.3f" % [grab_p95_ms, grab_p99_ms]
	if OS.is_debug_build():
		var report := ConfigFile.new()
		report.load(performance_report_path)
		var build := str(ProjectSettings.get_setting("application/config/version", "")).strip_edges()
		if build.is_empty():
			build = "Разработка"
		var summary := "%s · 3D %d%%\nОбщий: %s\nБез жеста: %s\nКамера: %s\nПеретаскивание: %s\nМеши: %s\nВызовы отрисовки — покой %d, камера %d" % [
			build, percent, _stats.text, idle_summary, camera_summary, drag_summary, batch_summary,
			_idle_render_peak.x, _camera_render_peak.x
		]
		var section := str(percent)
		report.set_value(section, "summary", summary)
		report.set_value(section, "build", build)
		report.set_value(section, "os", OS.get_name())
		report.set_value(section, "os_version", OS.get_version())
		report.set_value(section, "viewport_width", _measure_viewport_size.x)
		report.set_value(section, "viewport_height", _measure_viewport_size.y)
		report.set_value(section, "seed", _session.seed)
		report.set_value(section, "active_bodies_peak", _active_bodies_peak)
		report.set_value(section, "grab_latency_count", grab_count)
		if grab_count > 0:
			report.set_value(section, "grab_latency_p95_ms", grab_p95_ms)
			report.set_value(section, "grab_latency_p99_ms", grab_p99_ms)
		else:
			for key in ["grab_latency_p95_ms", "grab_latency_p99_ms"]:
				if report.has_section_key(section, key):
					report.erase_section_key(section, key)
		if report.save(performance_report_path) != OK:
			push_warning("Could not save gameplay performance report")
	print("COLLECTIONEER_GRAB_LATENCY scale=", percent, " ", grab_details)

func _render_counters() -> Vector3i:
	var viewport := get_viewport()
	return Vector3i(
		viewport.get_render_info(Viewport.RENDER_INFO_TYPE_VISIBLE, Viewport.RENDER_INFO_DRAW_CALLS_IN_FRAME),
		viewport.get_render_info(Viewport.RENDER_INFO_TYPE_VISIBLE, Viewport.RENDER_INFO_PRIMITIVES_IN_FRAME),
		viewport.get_render_info(Viewport.RENDER_INFO_TYPE_SHADOW, Viewport.RENDER_INFO_DRAW_CALLS_IN_FRAME)
	)

static func _frame_summary(samples: Array[float]) -> String:
	if samples.is_empty():
		return "0 кадров"
	samples.sort()
	var count := samples.size()
	return "p95 %.1f мс  ·  p99 %.1f мс  ·  %d кадров" % [
		samples[ceili(count * 0.95) - 1], samples[ceili(count * 0.99) - 1], count
	]

func _stabilize_floor_contact(body: RigidBody3D) -> void:
	if has_meta("bake_heap") or not is_instance_valid(body) or body.is_queued_for_deletion():
		return
	var id := body.get_instance_id()
	var shape := _geometry[body.get_meta("item_type")][1] as BoxShape3D
	var basis := body.transform.basis
	var vertical_extent := Vector3(absf(basis.x.y), absf(basis.y.y), absf(basis.z.y)).dot(shape.size) * 0.5
	var supported := absf(body.position.y - vertical_extent) <= 0.075
	var origin := _quiet_origin.get(id, body.position) as Vector3
	if body == _grabbed or not supported or origin.distance_squared_to(body.position) > 0.0025:
		_quiet_ticks.erase(id)
		_quiet_origin.erase(id)
		return
	_quiet_origin[id] = origin
	var ticks := int(_quiet_ticks.get(id, 0)) + 1
	_quiet_ticks[id] = ticks
	if ticks >= 45:
		body.freeze = true
		body.linear_velocity = Vector3.ZERO
		body.angular_velocity = Vector3.ZERO
		body.position.y = vertical_extent + 0.002
		_index_resting(body, true)
		_quiet_ticks.erase(id)
		_quiet_origin.erase(id)
		_moving.erase(id)

func _wake_item(body: RigidBody3D) -> void:
	if not body.has_meta("item_type"):
		return
	_activate(body)
	_wake_near(body)
	_dock.show_status(_catalog[body.get_meta("item_type")].name)
	_dock.mark_pickup(body, camera)
	_feedback.play_cue("pickup")
	if _tutorial != null:
		_tutorial.offer("pile")
	_dock.begin_carry(_geometry[body.get_meta("item_type")][0])
	if OS.is_debug_build():
		print("COLLECTIONEER_ITEM_GRABBED ", body.get_meta("item_type"))

func _activate(body: RigidBody3D) -> void:
	_unindex_resting(body)
	body.freeze = false
	body.sleeping = false
	_moving[body.get_instance_id()] = body
	if _item_render != null:
		_item_render.show_moving(body)

func _rest_cell(point: Vector3) -> Vector3i:
	return Vector3i(floori(point.x / 0.8), floori(point.y / 0.8), floori(point.z / 0.8))

func _index_resting(body: RigidBody3D, defer_visual := false) -> void:
	_unindex_resting(body)
	var cell := _rest_cell(body.position)
	if not _rest_cells.has(cell):
		_rest_cells[cell] = {}
	_rest_cells[cell][body.get_instance_id()] = body
	body.set_meta("rest_cell", cell)
	if _item_render != null:
		if defer_visual:
			_item_render.settle_resting(body)
		else:
			_item_render.show_resting(body)

func _unindex_resting(body: RigidBody3D) -> void:
	if not body.has_meta("rest_cell"):
		return
	var cell: Vector3i = body.get_meta("rest_cell")
	var bucket := _rest_cells[cell]
	bucket.erase(body.get_instance_id())
	if bucket.is_empty():
		_rest_cells.erase(cell)
	body.remove_meta("rest_cell")

func _wake_near(body: RigidBody3D) -> void:
	_last_wake_point = body.position
	var available := mini(MAX_NEIGHBORS_PER_WAKE, MAX_ACTIVE_BODIES - _moving.size())
	if available <= 0:
		return
	var nearby: Array[RigidBody3D] = []
	var center := _rest_cell(_last_wake_point)
	for x in range(-1, 2):
		for y in range(-1, 2):
			for z in range(-1, 2):
				var cell := center + Vector3i(x, y, z)
				if not _rest_cells.has(cell):
					continue
				for neighbor: RigidBody3D in _rest_cells[cell].values():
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
		_index_resting(body, true)

func _sync_sleep_state(body: RigidBody3D) -> void:
	if body.is_queued_for_deletion():
		return
	if body.sleeping:
		_moving.erase(body.get_instance_id())
		if not has_meta("bake_heap"):
			_freeze_settled.call_deferred(body)
	else:
		_moving[body.get_instance_id()] = body
		if _item_render != null and not body.freeze:
			_item_render.show_moving(body)

func _release() -> void:
	super._release()
	if is_instance_valid(_dock):
		_dock.mark_pickup(null, camera)
		_dock.cancel_carry.call_deferred()

func _on_item_released(body: RigidBody3D, point: Vector2) -> void:
	if not body.has_meta("item_id"):
		return
	if _tutorial != null:
		_tutorial.offer("zoom")
	var type: String = body.get_meta("item_type")
	if not _dock.accepts_drop(point):
		_dock.show_status(_catalog[type].name)
		if OS.is_debug_build():
			print("COLLECTIONEER_ITEM_RELEASED_OUTSIDE ", type)
		return
	if not _fulfillment.can_deliver(body.get_meta("item_id"), _dock.selected_order):
		_dock.show_rejection("Эта вещь не нужна\nв ящике №%d" % _dock.selected_order)
		_feedback.play_cue("rejection")
		_bounce_rejected_item(body)
		if OS.is_debug_build():
			_trace_rebound_contact(body, _dock.selected_order, type)
			print("COLLECTIONEER_ITEM_REJECTED ", _dock.selected_order, " ", type)
		return
	if _pack(body, _dock.selected_order):
		_dock.finish_carry(point)

func _trace_rebound_contact(body: RigidBody3D, order: int, type: String) -> void:
	if body.contact_monitor:
		return
	body.max_contacts_reported = 8
	body.contact_monitor = true
	var on_contact := func(other: Node) -> void:
		if other is RigidBody3D and other.has_meta("item_id") and not body.has_meta("rebound_contact_reported"):
			body.set_meta("rebound_contact_reported", true)
			print("COLLECTIONEER_REBOUND_HEAP_CONTACT ", order, " ", type)
	body.body_entered.connect(on_contact)
	get_tree().create_timer(2.5).timeout.connect(func():
		if is_instance_valid(body):
			body.body_entered.disconnect(on_contact)
			body.contact_monitor = false
			body.max_contacts_reported = 0
			body.remove_meta("rebound_contact_reported")
	)

func _bounce_rejected_item(body: RigidBody3D) -> void:
	if not is_instance_valid(body) or body.is_queued_for_deletion():
		return
	_activate(body)
	_wake_near(body)
	# Toss toward a random point inside the heap rather than into a room edge.
	var landing := Vector3(_rejection_random.randf_range(-1.2, 1.2), body.position.y, _rejection_random.randf_range(-0.9, 0.9))
	# Aim above the floor so the item can meet the pile on descent.
	const FLIGHT_TIME := 0.8
	const LANDING_HEIGHT := 0.25
	var gravity := float(ProjectSettings.get_setting("physics/3d/default_gravity")) * body.gravity_scale
	var launch := (landing - body.position) / FLIGHT_TIME
	launch.y = maxf(1.7, (LANDING_HEIGHT - body.position.y) / FLIGHT_TIME + 0.5 * gravity * FLIGHT_TIME)
	body.linear_velocity = Vector3.ZERO
	body.apply_central_impulse(launch * body.mass)
	body.apply_torque_impulse(Vector3(_rejection_random.randf_range(-0.2, 0.2), _rejection_random.randf_range(-0.3, 0.3), _rejection_random.randf_range(-0.2, 0.2)) * body.mass)

func _pack(body: RigidBody3D, order_id: int, restoring := false) -> bool:
	var packing: Dictionary = _packings.get(order_id, {})
	if packing.is_empty() or not body.has_meta("item_id"):
		return false
	var type: String = body.get_meta("item_type")
	var item_id: int = body.get_meta("item_id")
	if not _fulfillment.can_deliver(item_id, order_id):
		return false
	for index in packing.types.size():
		if packing.types[index] != type or packing.used.has(index):
			continue
		var delivery := Vector2i(item_id, order_id)
		if not restoring and not save_path.is_empty():
			if _write_checkpoint(delivery) != OK:
				_dock.show_status("Не удалось сохранить сдачу. Попробуйте ещё раз.")
				return false
			_save_dirty = false
			_save_delay = 0.0
		_fulfillment.deliver(item_id, order_id)
		packing.used[index] = true
		_packed[order_id].append({"type": type, "slot": packing.slots[index]})
		if not restoring:
			_wake_near(body)
		_moving.erase(body.get_instance_id())
		_quiet_ticks.erase(body.get_instance_id())
		_quiet_origin.erase(body.get_instance_id())
		_unindex_resting(body)
		_heap_bodies.erase(body)
		if _item_render != null:
			_item_render.hide_item(body)
		body.queue_free()
		_deliveries.append(delivery)
		if restoring:
			return true
		_dock.refresh_manifest(order_id)
		if order_id == _dock.selected_order and _fulfillment.remaining(order_id) > 0:
			_refresh_packed_preview(order_id)
		var message := "%s в ящике %d · осталось %d" % [_catalog[type].name, order_id, _fulfillment.remaining(order_id)]
		if _fulfillment.is_complete():
			message = "Все 100 ящиков собраны"
		_dock.show_status(message)
		if _fulfillment.remaining(order_id) == 0:
			_dock.close_order(order_id)
			_feedback.play_cue("order_complete")
		else:
			_feedback.play_cue("delivery")
		print("COLLECTIONEER_ITEM_PACKED ", order_id, " ", type)
		return true
	return false


func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.pressed and Engine.has_singleton(&"CollectioneerDemoAds"):
		Engine.get_singleton(&"CollectioneerDemoAds").cancel_pending_demo()
	super._input(event)


func _show_order_demo_ad(order_id: int) -> void:
	# The experimental build only offers the demo after the first order.
	if order_id == 1 and _touches.is_empty() and not is_instance_valid(_grabbed):
		Engine.get_singleton(&"CollectioneerDemoAds").show_demo_banner()


func _notification(what: int) -> void:
	super._notification(what)
	if what == NOTIFICATION_APPLICATION_PAUSED or what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_checkpoint()

func _exit_tree() -> void:
	if is_processing():
		get_viewport().scaling_3d_scale = _previous_render_scale
	save_checkpoint()

func restart_completed_session() -> Error:
	var tree := get_tree()
	if tree.current_scene != self or not _fulfillment.is_complete():
		return ERR_UNAVAILABLE
	var scene := load(scene_file_path) as PackedScene
	if scene == null:
		return ERR_CANT_OPEN
	var fresh := scene.instantiate()
	fresh.save_path = save_path
	fresh.tutorial_path = tutorial_path
	fresh.settings_path = settings_path
	if not save_path.is_empty() and FileAccess.file_exists(save_path):
		var error := DirAccess.remove_absolute(save_path)
		if error != OK:
			fresh.free()
			return error
	_save_dirty = false
	if OS.is_debug_build():
		print("COLLECTIONEER_RESTART_CONFIRMED")
	return tree.change_scene_to_node(fresh)

func save_checkpoint() -> Error:
	if not _save_dirty or save_path.is_empty() or not is_instance_valid(_dock) or has_meta("bake_heap"):
		return OK
	var error := _write_checkpoint()
	_save_delay = 0.0
	_save_dirty = error != OK
	return error

func _write_checkpoint(pending_delivery := Vector2i.ZERO) -> Error:
	var poses := {}
	for body: RigidBody3D in _heap_bodies:
		if not is_instance_valid(body):
			continue
		var item_id: int = body.get_meta("item_id")
		if item_id == pending_delivery.x:
			continue
		var pose := body.transform
		if not Checkpoint.valid_pose(pose):
			pose = body.get_meta("spawn_pose")
		poses[item_id] = pose
	var deliveries := _deliveries.duplicate()
	if pending_delivery != Vector2i.ZERO:
		deliveries.append(pending_delivery)
	return Checkpoint.write(save_path, {
		"version": Checkpoint.VERSION,
		"seed": _session.seed,
		"deliveries": deliveries,
		"poses": poses,
		"selected": _dock.selected_order
	})

func _restore_checkpoint() -> void:
	if save_path.is_empty() or has_meta("bake_heap"):
		return
	var state := Checkpoint.read_for_session(save_path, _session)
	if state.is_empty():
		return
	var deliveries: Array = state.deliveries
	var poses: Dictionary = state.poses
	var bodies: Dictionary[int, RigidBody3D] = {}
	for body: RigidBody3D in _heap_bodies:
		bodies[body.get_meta("item_id")] = body
	for entry: Vector2i in deliveries:
		_pack(bodies[entry.x], entry.y, true)
	for id: int in poses:
		var body := bodies[id]
		body.transform = poses[id]
		_index_resting(body)
	_dock.restore_selection(state.selected)
	print("COLLECTIONEER_PROGRESS_RESTORED ", deliveries.size())
