extends SceneTree

const Warehouse := preload("res://scenes/packing_warehouse.tscn")

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	root.size = Vector2i(960, 540)
	var room := Warehouse.instantiate()
	room.save_path = ""
	root.add_child(room)
	await physics_frame
	await physics_frame

	var cases := [
		["cufflink", "mini_school_globe", Vector2(700, 300)],
		["crowned_checker", "hanging_bird_feeder", Vector2(230, 300)],
	]
	var items := {}
	for body: RigidBody3D in room._heap_bodies:
		items[body.get_meta("item_type")] = body

	for example in cases:
		var target: RigidBody3D = items[example[0]]
		var blocker: RigidBody3D = items[example[1]]
		var drop: Vector2 = example[2]
		var point: Vector2 = room.camera.unproject_position(target.global_position).round()
		if not _require(target.freeze and blocker.freeze and room._ray_hit(point).get("collider") == blocker,
				"Startup ray must hit %s before the obscured %s" % [example[1], example[0]]):
			return
		var initial_blocker_position := blocker.global_position
		_touch(point, true)
		await physics_frame
		await physics_frame
		if not _require(room._grabbed == blocker, "Normal touch must grab the foreground item"):
			return
		for frame in range(1, 61):
			var event := InputEventScreenDrag.new()
			event.index = 0
			event.position = point.lerp(drop, float(frame) / 60.0)
			root.push_input(event)
			await physics_frame
		_touch(drop, false)
		for frame in 120:
			await physics_frame

		var exposed: Vector2 = room.camera.unproject_position(target.global_position).round()
		if not _require(blocker.global_position.distance_to(initial_blocker_position) > 0.5
				and room._ray_hit(exposed).get("collider") == target,
				"Moving the blocker must expose %s to the normal warehouse ray" % example[0]):
			return
		_touch(exposed, true)
		await physics_frame
		await physics_frame
		if not _require(room._grabbed == target and room._deliveries.is_empty(),
				"The exposed %s must be pickable without affecting order progress" % example[0]):
			return
		_touch(exposed, false)
		print("HEAP_ACCESS ", example[0], " revealed by moving ", example[1])

	print("PASS: foreground items can be moved to pick obscured small items from the baked heap")
	quit(0)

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
