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
	var args := OS.get_cmdline_user_args()
	var width := 960
	if "--wide" in args:
		width = 1170
		args.erase("--wide")
	if "--compact" in args:
		width = 1080
		args.erase("--compact")
	root.size = Vector2i(width, 540)
	var warehouse := (load("res://scenes/warehouse.tscn") as PackedScene).instantiate()
	var capture_path := args
	var order_dock := warehouse.get_node("OrderDock")
	if not capture_path.is_empty():
		var session_script := preload("res://session/order_session.gd")
		var fulfillment := preload("res://session/order_fulfillment.gd")
		order_dock.fulfillment = fulfillment.new(session_script.generate(4524))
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
	warehouse._grabbed = box
	var releases: Array[Vector2] = []
	warehouse.item_released.connect(func(_body: RigidBody3D, position: Vector2): releases.append(position))
	warehouse.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	var stale_release := InputEventScreenTouch.new()
	stale_release.position = focus
	warehouse._input(stale_release)
	if not warehouse._touches.is_empty() or warehouse._grabbed != null or not releases.is_empty():
		push_error("Focus loss must clear the grab without emitting a release")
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
	# Select the actual catalog entry with the shortest maximum dimension.
	var session := preload("res://session/order_session.gd")
	var meshes := preload("res://art/item_meshes.gd")
	var smallest: Dictionary = session.CATALOG[0]
	var shortest := INF
	for entry: Dictionary in session.CATALOG:
		var size: Vector3 = entry.size_m
		var longest := maxf(size.x, maxf(size.y, size.z))
		if longest < shortest:
			shortest = longest
			smallest = entry
	var dock := preload("res://ui/order_dock.gd")
	var base: Color = smallest.get("color", dock.realistic_item_color(smallest.type, session.CATALOG.find(smallest)))
	var model := meshes.make(smallest.type, smallest.size_m, base)
	var edge := Vector2(root.get_visible_rect().size.x * 0.13, 230)
	var edge_position: Vector3 = warehouse._project(edge, Plane(Vector3.UP, 1.2))
	var edge_item := RigidBody3D.new()
	edge_item.freeze = true
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = model.get_aabb().size
	collision.shape = shape
	edge_item.add_child(collision)
	var edge_mesh := MeshInstance3D.new()
	edge_mesh.mesh = model
	edge_item.add_child(edge_mesh)
	edge_item.position = edge_position
	warehouse.add_child(edge_item)
	await physics_frame
	await physics_frame
	var edge_hit: Dictionary = warehouse._ray_hit(edge)
	if edge_hit.get("collider") != edge_item:
		push_error("Edge pinch must start over the smallest item")
		quit(1)
		return
	var edge_anchor: Vector3 = edge_hit.position
	var edge_distance: float = warehouse._distance
	var model_top := Vector3(0, model.get_aabb().end.y, 0)
	var model_bottom := Vector3(0, model.get_aabb().position.y, 0)
	var edge_height_before := camera.unproject_position(edge_item.to_global(model_top)).distance_to(
		camera.unproject_position(edge_item.to_global(model_bottom)))
	warehouse.pinch_zoom_sensitivity = 1.25
	_tap(0, edge - Vector2(40, 0), true)
	_tap(1, edge + Vector2(40, 0), true)
	_drag(1, edge + Vector2(100, 0))
	var anchor_error := camera.unproject_position(edge_anchor).distance_to(edge + Vector2(30, 0))
	var edge_height_after := camera.unproject_position(edge_item.to_global(model_top)).distance_to(
		camera.unproject_position(edge_item.to_global(model_bottom)))
	_tap(0, edge - Vector2(40, 0), false)
	_tap(1, edge + Vector2(100, 0), false)
	var expected_distance := edge_distance * pow(80.0 / 140.0, 1.25 * 0.5)
	warehouse.pinch_zoom_sensitivity = 1.0
	if not is_equal_approx(warehouse._distance, expected_distance) or anchor_error > 2.0 or edge_height_after <= edge_height_before or warehouse._grabbed != null:
		push_error("An off-centre pinch must zoom around its actual hit without grabbing")
		quit(1)
		return
	print("PASS: ", smallest.type, " edge pinch at ", root.size, " anchor error ", anchor_error, " px, projected height ", edge_height_before, " → ", edge_height_after)
	var replacement_focus := camera.unproject_position(edge_anchor)
	var replacement_hit: Dictionary = warehouse._ray_hit(replacement_focus)
	if replacement_hit.get("collider") != edge_item:
		push_error("Replacement pinch must start over the smallest item")
		quit(1)
		return
	var replacement_anchor: Vector3 = replacement_hit.position
	var departing := replacement_focus - Vector2(98, 0)
	var remaining := replacement_focus - Vector2(34, 0)
	var arriving := replacement_focus + Vector2(34, 0)
	_tap(0, departing, true)
	_tap(1, remaining, true)
	_tap(2, arriving, true)
	_tap(0, departing, false)
	_drag(2, arriving + Vector2(36, 0))
	var replacement_error := camera.unproject_position(replacement_anchor).distance_to(replacement_focus + Vector2(18, 0))
	_tap(1, remaining, false)
	_tap(2, arriving + Vector2(36, 0), false)
	edge_item.free()
	if replacement_error > 2.0 or warehouse._grabbed != null or not releases.is_empty():
		push_error("A replaced finger must keep the new pinch focus on the elevated item: %.1f px" % replacement_error)
		quit(1)
		return
	print("PASS: replacement pinch anchor error %.3f px at %s" % [replacement_error, root.size])
	var vertices := PackedVector3Array()
	for surface in range(model.get_surface_count()):
		vertices.append_array(model.surface_get_arrays(surface)[Mesh.ARRAY_VERTEX])
	var pivot := Vector3(1.0, 1.2, 0.0)
	warehouse._target = pivot
	warehouse._distance = 7.8
	camera.fov = 75.0
	warehouse._update_camera()
	var screen_bounds := Rect2()
	var viewport_rect := root.get_visible_rect()
	for step in range(90):
		warehouse.zoom_by(0.9, viewport_rect.get_center())
		screen_bounds = Rect2(camera.unproject_position(pivot + vertices[0]), Vector2.ZERO)
		for vertex in vertices:
			var point := pivot + vertex
			if camera.is_position_behind(point):
				push_error("The smallest catalog model is clipped behind the close-up camera")
				quit(1)
				return
			screen_bounds = screen_bounds.expand(camera.unproject_position(point))
		if screen_bounds.size.y >= viewport_rect.size.y * 0.62:
			break
	if screen_bounds.size.y < viewport_rect.size.y * 0.62 or not viewport_rect.encloses(screen_bounds):
		push_error("The smallest catalog model must fill the short screen side without clipping")
		quit(1)
		return
	if not capture_path.is_empty():
		order_dock.get_node("InspectRoom").pressed.emit()
		order_dock.show_status(smallest.name)
		var renderer := preload("res://scenes/room_item_render.gd").new()
		warehouse.add_child(renderer)
		renderer.configure({smallest.type: [model]})
		var fixture := MeshInstance3D.new()
		fixture.mesh = renderer._meshes[smallest.type]
		fixture.position = pivot
		warehouse.add_child(fixture)
		fixture.hide()
		await RenderingServer.frame_post_draw
		var empty_frame := root.get_texture().get_image()
		fixture.show()
		await RenderingServer.frame_post_draw
		var closeup := root.get_texture().get_image()
		var first_row := closeup.get_height()
		var last_row := -1
		for y in range(floori(screen_bounds.position.y), ceili(screen_bounds.end.y)):
			for x in range(floori(screen_bounds.position.x), ceili(screen_bounds.end.x)):
				if closeup.get_pixel(x, y) != empty_frame.get_pixel(x, y):
					first_row = mini(first_row, y)
					last_row = y
					break
		var silhouette_height := last_row - first_row + 1
		if silhouette_height < ceili(closeup.get_height() * 0.6) or closeup.save_png(capture_path[0]) != OK:
			push_error("Close-up silhouette occupies only %d rows" % silhouette_height)
			quit(1)
			return
		print("PASS: rendered silhouette height: ", silhouette_height, " / ", closeup.get_height())
	print("PASS: actual smallest model close-up: ", smallest.type, " | ", screen_bounds.size)
	print("PASS: screen touch, focused zoom, close-up bounds, pinch orbit, and focus-loss cancellation")
	quit(0)
