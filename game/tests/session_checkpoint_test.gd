extends SceneTree

var _path := "user://checkpoint-test-%d.dat" % OS.get_process_id()
var _tutorial_path := "user://checkpoint-tutorial-%d.cfg" % OS.get_process_id()

func _initialize() -> void:
	call_deferred("_run")

func require(condition: bool, message: String) -> bool:
	if not condition:
		push_error(message)
		quit(1)
	return condition

func _open_room() -> Node:
	var room := (load("res://scenes/packing_warehouse.tscn") as PackedScene).instantiate()
	room.save_path = _path
	room.tutorial_path = _tutorial_path
	root.add_child(room)
	return room

func _run() -> void:
	root.size = Vector2i(960, 540)
	var room := _open_room()
	var dock := room.get_node("OrderDock")
	await dock.carousel_positioned
	var drop_point: Vector2 = dock._buttons[1].get_global_rect().get_center()
	if not require(dock.selected_order == 1 and dock.accepts_drop(drop_point)
			and room._tutorial._active == "drag" and not dock._status_panel.visible,
			"The first crate must accept a drop while the drag tutorial hides the status toast"):
		return
	var first_body: RigidBody3D
	for body: RigidBody3D in room._heap_bodies:
		if room._fulfillment.required_count(1, body.get_meta("item_type")) > 0:
			first_body = body
			break
	if not require(first_body != null, "The first order must have a matching body"):
		return
	var before: int = room._fulfillment.remaining(1)
	room.save_path = _path + "-missing/room.dat"
	var velocity := first_body.linear_velocity
	var first_id: int = first_body.get_meta("item_id")
	room.item_released.emit(first_body, drop_point)
	var feedback: PanelContainer = dock._rejection_panel
	if not require(is_instance_valid(feedback) and feedback.is_visible_in_tree()
			and feedback.get_node("Message").text == "Не удалось сохранить сдачу. Попробуйте ещё раз.",
			"A failed drop must show its save error while the tutorial hides the status toast"):
		return
	if not require(first_body.linear_velocity == velocity and not first_body.contact_monitor,
			"A save failure must not bounce a matching item as an incorrect delivery"):
		return
	if not require(room._heap_bodies.has(first_body) and not first_body.is_queued_for_deletion() and room._deliveries.is_empty() and room._packings[1].used.is_empty() and room._fulfillment.remaining(1) == before, "A failed checkpoint must leave the item and order intact"):
		return
	await create_timer(0.20).timeout
	if not require(feedback.visible and feedback.modulate.a > 0.9,
			"The save feedback must finish fading in while the tutorial is visible"):
		return
	room.save_path = _path
	room.item_released.emit(first_body, drop_point)
	if not require(not feedback.visible and room._deliveries.size() == 1
			and room._deliveries[0].x == first_id and room._fulfillment.remaining(1) == before - 1,
			"A successful retry must clear the save error and accept the same item once"):
		return
	var accepted: Array[int] = [first_id]
	for body: RigidBody3D in room._heap_bodies.duplicate():
		if room._fulfillment.required_count(1, body.get_meta("item_type")) > 0:
			accepted.append(body.get_meta("item_id"))
			room._pack(body, 1)
	if not require(room._fulfillment.remaining(1) == 0 and FileAccess.file_exists(_path), "Delivery must write a valid checkpoint immediately"):
		return
	await create_timer(0.7).timeout
	await process_frame
	var selected: int = dock.selected_order
	var moved: RigidBody3D
	for body: RigidBody3D in room._heap_bodies:
		if not room._fulfillment.can_deliver(body.get_meta("item_id"), selected):
			moved = body
			break
	if not require(moved != null, "The active order must have a mismatched item"):
		return
	var remaining: int = room._fulfillment.remaining(selected)
	var moved_id: int = moved.get_meta("item_id")
	moved.position = Vector3(3.2, 0.3, 1.8)
	room._index_resting(moved)
	room.item_released.emit(moved, dock._buttons[selected].get_global_rect().get_center())
	await physics_frame
	await physics_frame
	if not require(moved.linear_velocity.y > 0.0 and room._deliveries.size() == accepted.size(), "Wrong item must bounce without recording a delivery"):
		return
	var retained_pose := moved.transform
	var packed_type := ""
	for body: RigidBody3D in room._heap_bodies:
		if room._fulfillment.can_deliver(body.get_meta("item_id"), selected):
			packed_type = body.get_meta("item_type")
			accepted.append(body.get_meta("item_id"))
			if not require(room._pack(body, selected), "A partially fulfilled active order must save"):
				return
			break
	if not require(not packed_type.is_empty(), "Expected an accepted item in the active order"):
		return
	remaining -= 1
	room._save_dirty = true
	if not require(room.save_checkpoint() == OK, "Moved item position must be committed"):
		return
	room.free()
	# A partially written replacement from a killed process must be ignored.
	var incomplete := FileAccess.open(_path + ".tmp", FileAccess.WRITE)
	incomplete.store_string("incomplete")
	incomplete.close()
	var reopened := _open_room()
	dock = reopened.get_node("OrderDock")
	if not require(reopened._heap_bodies.size() == 1000 - accepted.size() and reopened._fulfillment.remaining(1) == 0 and not dock._buttons.has(1) and dock.selected_order == selected, "Restart must restore accepted items, remove completed boxes and restore the selected box"):
		return
	if not require(dock._packed_preview.get_child_count() == 1
			and dock._packed_preview.get_child(0).mesh == reopened._geometry[packed_type][0],
			"Restart must restore the packed item preview of the active crate"):
		return
	if not require(not reopened._fulfillment.deliver(accepted[0], 1), "Restored item cannot be accepted again"):
		return
	var restored := reopened.get_node("Item%d" % moved_id) as RigidBody3D
	if not require(restored != null and reopened._heap_bodies.has(restored) and restored.transform.is_equal_approx(retained_pose) and reopened._fulfillment.remaining(selected) == remaining, "Restart must restore the rejected item and leave the active order unchanged"):
		return
	reopened.free()
	var corrupt := FileAccess.open(_path, FileAccess.WRITE)
	corrupt.store_string("invalid checkpoint data with no valid checksum")
	corrupt.close()
	var fresh := _open_room()
	if not require(fresh._heap_bodies.size() == 1000 and fresh._fulfillment.completed_orders == 0, "Corrupt checkpoint must produce the normal clean room"):
		return
	fresh.free()
	DirAccess.remove_absolute(_path)
	DirAccess.remove_absolute(_path + ".tmp")
	DirAccess.remove_absolute(_tutorial_path)
	print("PASS: atomic checkpoint, interrupted replacement, corrupt data, order and item restore")
	quit(0)
