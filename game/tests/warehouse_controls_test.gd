extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _tap(index: int, point: Vector2, pressed: bool) -> void:
	var event := InputEventScreenTouch.new()
	event.index = index
	event.position = point
	event.pressed = pressed
	root.push_input(event)

func _drag(index: int, point: Vector2) -> void:
	var event := InputEventScreenDrag.new()
	event.index = index
	event.position = point
	root.push_input(event)

func _run() -> void:
	root.size = Vector2i(960, 540)
	var warehouse := (load("res://scenes/warehouse.tscn") as PackedScene).instantiate()
	root.add_child(warehouse)
	for frame in range(90):
		await physics_frame
	var box := warehouse.get_node("SampleBox") as RigidBody3D
	var camera := warehouse.get_node("Camera3D") as Camera3D
	var start := box.position
	var center := camera.unproject_position(box.position)
	var near := center
	for step in range(1, 81):
		var candidate := center + Vector2(step, 0)
		if warehouse._ray_hit(candidate).get("collider") != box:
			near = candidate
			break
	if near == center or warehouse._pick_visible(near).get("collider") != box or not warehouse._pick_visible(near + Vector2(30, 0)).is_empty():
		push_error("A near miss should recover the visible box, but distant touches must stay empty")
		quit(1)
		return
	_tap(0, center, true)
	await physics_frame
	await physics_frame
	_drag(0, center + Vector2(70, 0))
	for frame in range(40):
		await physics_frame
	_tap(0, center + Vector2(70, 0), false)
	if box.position.x <= start.x + 0.2 or warehouse._grabbed != null:
		push_error("A visible box must follow a drag and release")
		quit(1)
		return
	var camera_start := camera.position
	_tap(0, Vector2(260, 120), true)
	_tap(1, Vector2(410, 120), true)
	_drag(1, Vector2(480, 155))
	if camera.position.distance_to(camera_start) < 0.1:
		push_error("Two fingers must move the orbit camera")
		quit(1)
		return
	warehouse.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	if not warehouse._touches.is_empty():
		push_error("Focus loss must clear tracked fingers")
		quit(1)
		return
	print("PASS: screen touch picks, moves and releases the box, pinch orbits, focus loss cancels")
	quit(0)
