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
	var focus := camera.unproject_position(Vector3(box.position.x, 0.0, box.position.z))
	var focus_before := camera.unproject_position(Vector3(box.position.x, 0.0, box.position.z))
	var zoom_start: float = warehouse._distance
	warehouse.zoom_by(0.5, focus)
	var focus_after := camera.unproject_position(Vector3(box.position.x, 0.0, box.position.z))
	if warehouse._distance >= zoom_start or focus_before.distance_to(focus_after) > 4.0:
		push_error("Pinch zoom must magnify around its focal point")
		quit(1)
		return
	warehouse.zoom_by(0.000001, focus)
	if warehouse._distance < warehouse.MIN_CAMERA_DISTANCE or camera.fov > warehouse.MIN_CAMERA_FOV or camera.near > 0.005:
		push_error("Small objects must fill the view while staying in front of the camera near plane")
		quit(1)
		return
	var tiny_top := camera.unproject_position(Vector3(box.position.x, 0.008, box.position.z))
	var tiny_bottom := camera.unproject_position(Vector3(box.position.x, 0.0, box.position.z))
	if tiny_top.distance_to(tiny_bottom) < root.size.y * 0.6:
		push_error("A 8 mm test object must fill at least 60% of the short screen side at max zoom")
		quit(1)
		return
	warehouse.zoom_by(100.0)
	if warehouse._distance > warehouse.MAX_CAMERA_DISTANCE:
		push_error("Zoom out must stay within the camera range")
		quit(1)
		return
	warehouse.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	if not warehouse._touches.is_empty():
		push_error("Focus loss must clear tracked fingers")
		quit(1)
		return
	warehouse._distance = 7.8
	camera.fov = 75.0
	warehouse._target = Vector3.ZERO
	warehouse._update_camera()
	var shelf_point := Vector3(1.0, 1.2, 0.0)
	var shelf_screen := camera.unproject_position(shelf_point)
	var midpoint := shelf_screen + Vector2(18, 8)
	warehouse._zoom_at(shelf_screen, midpoint, 0.4, shelf_point.y, 0.1)
	if camera.unproject_position(shelf_point).distance_to(midpoint) > 1.0 or warehouse._target.y <= 0.0:
		push_error("Zoom and rotation must keep an elevated object between the fingers")
		quit(1)
		return
	print("PASS: screen touch, focused zoom, close-up bounds, pinch orbit, and focus-loss cancellation")
	quit(0)
