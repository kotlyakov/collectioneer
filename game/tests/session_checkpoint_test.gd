extends SceneTree

var _path := "user://checkpoint-test-%d.dat" % OS.get_process_id()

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
	root.add_child(room)
	return room

func _run() -> void:
	root.size = Vector2i(960, 540)
	var room := _open_room()
	var dock := room.get_node("OrderDock")
	dock._show_order(3)
	var first_body: RigidBody3D
	for body: RigidBody3D in room._heap_bodies:
		if room._fulfillment.required_count(1, body.get_meta("item_type")) > 0:
			first_body = body
			break
	if not require(first_body != null, "The first order must have a matching body"):
		return
	var before: int = room._fulfillment.remaining(1)
	room.save_path = _path + "-missing/room.dat"
	if not require(not room._pack(first_body, 1), "A failed checkpoint must reject the delivery"):
		return
	if not require(room._heap_bodies.has(first_body) and not first_body.is_queued_for_deletion() and room._deliveries.is_empty() and room._packings[1].used.is_empty() and room._fulfillment.remaining(1) == before, "A failed checkpoint must leave the item and order intact"):
		return
	room.save_path = _path
	var accepted: Array[int] = []
	for body: RigidBody3D in room._heap_bodies.duplicate():
		if room._fulfillment.required_count(1, body.get_meta("item_type")) > 0:
			accepted.append(body.get_meta("item_id"))
			room._pack(body, 1)
	if not require(room._fulfillment.remaining(1) == 0 and FileAccess.file_exists(_path), "Delivery must write a valid checkpoint immediately"):
		return
	var moved := room._heap_bodies[0] as RigidBody3D
	var moved_id: int = moved.get_meta("item_id")
	moved.position = Vector3(3.2, 0.3, 1.8)
	var retained_pose := moved.transform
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
	if not require(reopened._heap_bodies.size() == 1000 - accepted.size() and reopened._fulfillment.remaining(1) == 0 and not dock._buttons.has(1) and dock.selected_order == 4, "Restart must restore accepted items, remove completed boxes and restore the selected box"):
		return
	if not require(not reopened._fulfillment.deliver(accepted[0], 1), "Restored item cannot be accepted again"):
		return
	var restored := reopened.get_node("Item%d" % moved_id) as RigidBody3D
	if not require(restored.transform.is_equal_approx(retained_pose), "Restart must restore the moved pose"):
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
	print("PASS: atomic checkpoint, interrupted replacement, corrupt data, order and item restore")
	quit(0)
