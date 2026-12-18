extends SceneTree

const Warehouse := preload("res://scenes/packing_warehouse.tscn")
const Session := preload("res://session/order_session.gd")
const Meshes := preload("res://art/item_meshes.gd")
const Dock := preload("res://ui/order_dock.gd")

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	root.size = Vector2i(1080, 540)
	var args := OS.get_cmdline_user_args()
	if args.size() != 1:
		_fail("Expected an output checkpoint path")
		return
	var room := Warehouse.instantiate()
	room.save_path = ""
	root.add_child(room)
	await physics_frame
	var smallest: Dictionary = Session.CATALOG[0]
	for entry: Dictionary in Session.CATALOG:
		var size: Vector3 = entry.size_m
		var shortest: Vector3 = smallest.size_m
		if maxf(size.x, maxf(size.y, size.z)) < maxf(shortest.x, maxf(shortest.y, shortest.z)):
			smallest = entry
	var pin_id := 0
	var axis: Vector3 = room.camera.global_position.normalized()
	for body: RigidBody3D in room._heap_bodies:
		if body.get_meta("item_type") == smallest.type:
			body.transform = Transform3D(Basis.IDENTITY, axis * 0.035)
			pin_id = body.get_meta("item_id")
		elif Vector2(body.position.x, body.position.z).length() < 0.7:
			# Keep the normal camera ray clear without adding a test scene to the APK.
			body.position.x += 1.5
	if pin_id == 0:
		_fail("The smallest model is absent from the warehouse")
		return
	room.save_path = args[0]
	room._save_dirty = true
	if room.save_checkpoint() != OK:
		_fail("Could not save the inspection checkpoint")
		return
	room.free()
	room = Warehouse.instantiate()
	room.save_path = args[0]
	root.add_child(room)
	await physics_frame
	for body: RigidBody3D in room._heap_bodies:
		if body.get_meta("item_id") != pin_id:
			continue
		var dock := room.get_node("OrderDock")
		var inspect := dock.get_node("InspectRoom") as Button
		var zoom := dock.get_node("ZoomControls").get_child(1) as Button
		var viewport_rect := root.get_visible_rect()
		var base: Color = smallest.get("color", Dock.realistic_item_color(smallest.type, Session.CATALOG.find(smallest)))
		var model := Meshes.make(smallest.type, smallest.size_m, base)
		var vertices := PackedVector3Array()
		for surface in range(model.get_surface_count()):
			vertices.append_array(model.surface_get_arrays(surface)[Mesh.ARRAY_VERTEX])
		inspect.pressed.emit()
		for step in range(1, 41):
			zoom.pressed.emit()
			var bounds := Rect2(room.camera.unproject_position(body.to_global(vertices[0])), Vector2.ZERO)
			for vertex in vertices:
				var point := body.to_global(vertex)
				if room.camera.is_position_behind(point):
					_fail("Inspection camera crossed the smallest model")
					return
				bounds = bounds.expand(room.camera.unproject_position(point))
			if bounds.size.y < viewport_rect.size.y * 0.6:
				continue
			if not viewport_rect.encloses(bounds):
				_fail("The inspection buttons clipped the smallest model")
				return
			for _tap in step:
				(dock.get_node("ZoomControls").get_child(0) as Button).pressed.emit()
			inspect.pressed.emit()
			if room._pick_visible(viewport_rect.get_center()).get("collider") != body:
				_fail("The smallest model is no longer reachable after leaving inspection")
				return
			print("ANDROID_INSPECT %s %d %d %d %d %d" % [smallest.type, step, floori(bounds.position.x), floori(bounds.position.y), ceili(bounds.end.x), ceili(bounds.end.y)])
			quit(0)
			return
		break
	_fail("The smallest model could not fill 60% of the compact frame")

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
