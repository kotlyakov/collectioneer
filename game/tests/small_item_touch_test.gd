extends SceneTree

const Warehouse := preload("res://scenes/packing_warehouse.tscn")
const TOUCH_COUNT := 30

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	root.size = Vector2i(960, 540)
	var room := Warehouse.instantiate()
	room.save_path = ""
	root.add_child(room)
	await physics_frame
	await physics_frame

	# These two real catalog bodies overlap in projection in the baked start.
	var front: RigidBody3D
	for body: RigidBody3D in room._heap_bodies:
		if body.get_meta("item_type") != "cufflink":
			continue
		var point: Vector2 = room.camera.unproject_position(body.global_position).round()
		front = room._ray_hit(point).get("collider") as RigidBody3D
		if not _require(front != null and front.get_meta("item_type") == "mini_school_globe"
				and room.camera.global_position.distance_squared_to(front.global_position)
					< room.camera.global_position.distance_squared_to(body.global_position),
				"The globe must cover the farther cufflink at the same touch point"):
			return
		if not await _pick(room, point, front):
			return
		break
	if not _require(front != null, "The nearest-layer fixture must be present in the baked heap"):
		return

	# Isolate 30 small bodies in turn. Use the real mesh and collider, but
	# place each one on the floor at the middle of the playable touch area.
	room.zoom_by(0.45)
	var touched := {}
	for body: RigidBody3D in room._heap_bodies:
		body.collision_layer = 0
		body.collision_mask = 0
		body.freeze = true
	for body: RigidBody3D in room._heap_bodies:
		var type: String = body.get_meta("item_type")
		var size: Vector3 = room._catalog[type].size_m
		if size[size.max_axis_index()] > 0.06:
			continue
		body.freeze = true
		body.linear_velocity = Vector3.ZERO
		body.angular_velocity = Vector3.ZERO
		body.global_transform = Transform3D(Basis.IDENTITY, Vector3(0, size.y * 0.5 + 0.01, 0))
		body.collision_layer = 1
		await physics_frame
		await physics_frame
		var point: Vector2 = room.camera.unproject_position(body.global_position).round()
		if not await _pick(room, point, body):
			return
		body.freeze = true
		body.collision_layer = 0
		touched[type] = true
		if touched.size() == TOUCH_COUNT:
			break
	if not _require(touched.size() == TOUCH_COUNT and room._deliveries.is_empty(),
			"Expected 30 distinct small catalog items without altering order progress, got %d" % touched.size()):
		return
	print("PASS: ", TOUCH_COUNT, " distinct small catalog items and nearest-layer touch priority")
	quit(0)

func _pick(room: Node, point: Vector2, expected: RigidBody3D) -> bool:
	_touch(point, true)
	await physics_frame
	await physics_frame
	if not _require(room._grabbed == expected, "Touch must grab %s at %s" % [expected.get_meta("item_type"), point]):
		return false
	_touch(point, false)
	await physics_frame
	return _require(room._grabbed == null, "Release must clear the grab")

func _touch(point: Vector2, pressed: bool) -> void:
	var event := InputEventScreenTouch.new()
	event.index = 0
	event.position = point
	event.pressed = pressed
	root.push_input(event)

func _require(condition: bool, message: String) -> bool:
	if not condition:
		push_error(message)
		quit(1)
	return condition
