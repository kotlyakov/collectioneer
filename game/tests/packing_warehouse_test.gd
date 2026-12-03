extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func require(condition: bool, message: String) -> bool:
	if not condition:
		push_error(message)
		quit(1)
	return condition

func _run() -> void:
	root.size = Vector2i(960, 540)
	var game := (load("res://scenes/packing_warehouse.tscn") as PackedScene).instantiate()
	root.add_child(game)
	await process_frame
	await process_frame
	var order: Dictionary = game._session.orders[0]
	var wanted: RigidBody3D
	var wanted_type := ""
	var bad: RigidBody3D
	var count := 0
	for body in game.get_children():
		if not body.has_meta("item_id"):
			continue
		count += 1
		if order.required.has(body.get_meta("item_type")):
			wanted = body
			wanted_type = body.get_meta("item_type")
		else:
			bad = body
	if not require(count == 1000 and wanted != null and bad != null, "Gameplay must contain matching and mismatched bodies in the heap"):
		return
	for frame in range(240):
		await physics_frame
	var hidden := 0
	var world := game.get_world_3d() as World3D
	for body in game.get_children():
		if not body.has_meta("item_id"):
			continue
		var point: Vector3 = body.global_position
		var ray := PhysicsRayQueryParameters3D.create(point + Vector3.UP * 5, point)
		var hit := world.direct_space_state.intersect_ray(ray)
		if hit.get("collider") is RigidBody3D and hit.collider != body:
			hidden += 1
	if not require(hidden >= 150, "The playable heap must keep at least 150 bodies covered, got %d" % hidden):
		return
	print("PASS: %d catalog bodies covered in the playable heap" % hidden)
	var initial: int = game._fulfillment.remaining(1)
	var dock := game.get_node("OrderDock")
	var drop: Vector2 = dock._title.get_parent().get_global_rect().get_center()
	game.item_released.emit(bad, drop)
	if not require(not bad.is_queued_for_deletion() and game._fulfillment.remaining(1) == initial, "Wrong type must stay on the floor"):
		return
	game.item_released.emit(wanted, Vector2(560, 200))
	if not require(not wanted.is_queued_for_deletion() and game._fulfillment.remaining(1) == initial, "Dropping outside the box must leave the item on the floor"):
		return
	wanted.freeze = true
	wanted.position = Vector3(3.35, 0.8, -1.0)
	var camera := game.get_node("Camera3D") as Camera3D
	for frame in range(3):
		await physics_frame
	var point := camera.unproject_position(wanted.position)
	var press := InputEventScreenTouch.new()
	press.position = point
	press.pressed = true
	root.push_input(press)
	for frame in range(3):
		await physics_frame
	if not require(game._grabbed == wanted, "Touch must pick the intended visible item"):
		return
	var release := InputEventScreenTouch.new()
	release.position = drop
	root.push_input(release)
	game.item_released.emit(wanted, drop)
	if not require(wanted.is_queued_for_deletion() and game._fulfillment.remaining(1) == initial - 1 and game._packed[1].size() == 1 and game._packed[1][0].type == wanted_type, "Valid item must be placed in one slot exactly once"):
		return
	var packed_mesh := game._box_view.get_child(game._box_view.get_child_count() - 1) as MeshInstance3D
	var slot: AABB = game._packed[1][0].slot
	if not require(packed_mesh.position == slot.get_center() and packed_mesh.mesh.size == slot.size, "Packed model must use slot coordinates and real dimensions"):
		return
	dock._show_order(1)
	if not require(game._box_view.get_child_count() == 5, "Selecting another order must show a different empty box"):
		return
	dock._show_order(0)
	if not require(game._box_view.get_child_count() == 6, "Returning to the order must show its packed item"):
		return
	print("PASS: 1000 catalog bodies, release routing, rejection, single delivery, physical slot and order switching")
	quit(0)
