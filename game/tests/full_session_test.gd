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
	var room := (load("res://scenes/packing_warehouse.tscn") as PackedScene).instantiate()
	room.save_path = "user://full-session-restart-%s.dat" % Crypto.new().generate_random_bytes(8).hex_encode()
	root.add_child(room)
	current_scene = room
	await process_frame
	await process_frame
	var dock := room.get_node("OrderDock")
	var initial: Dictionary[int, RigidBody3D] = {}
	for body: RigidBody3D in room._heap_bodies:
		initial[body.get_meta("item_id")] = body
	var orders: Dictionary[int, Array] = {}
	for item: Dictionary in room._session.items:
		if not orders.has(item.order_id):
			orders[item.order_id] = []
		orders[item.order_id].append(item.id)
	for order_id in range(1, room.Session.BOX_COUNT + 1):
		if not require(dock.selected_order == order_id and dock._buttons.has(order_id), "Expected next open order %d" % order_id):
			return
		var point: Vector2 = dock._buttons[order_id].get_global_rect().get_center()
		var center := root.get_visible_rect().get_center().x
		if not require(absf(point.x - center) <= 2 and dock.accepts_drop(point), "Centered card must accept drops for order %d" % order_id):
			return
		for id: int in orders[order_id]:
			room.item_released.emit(initial[id], point)
		if not require(room._fulfillment.remaining(order_id) == 0 and dock._closing, "Order %d must fill and close" % order_id):
			return
		await create_timer(0.65).timeout
		if not require(not dock._buttons.has(order_id), "Closed box must disappear after animation"):
			return
	if not require(room._fulfillment.is_complete() and room._deliveries.size() == 1000 and room._heap_bodies.is_empty() and dock._buttons.is_empty() and dock._title.text == "Все ящики собраны", "Full session must finish with all items packed and a final message"):
		return
	var victory := dock.get_node_or_null("Victory") as Control
	if not require(victory != null and victory.visible, "The final delivery must display the victory panel"):
		return
	var back := victory.find_child("ReturnToRoom", true, false) as Button
	var again := victory.find_child("PlayAgain", true, false) as Button
	if not require(again != null, "Victory must offer Play Again"):
		return
	await process_frame
	print("Restart buttons at ", back.get_global_rect().get_center(), " / ", again.get_global_rect().get_center())
	var checkpoint_path: String = room.save_path
	var completed := FileAccess.get_file_as_bytes(checkpoint_path)
	if not require(not completed.is_empty(), "Completed session must be saved before restart"):
		return
	again.pressed.emit()
	if not require(victory.visible and room._fulfillment.is_complete() and FileAccess.get_file_as_bytes(checkpoint_path) == completed, "Opening confirmation must preserve the saved session"):
		return
	back.pressed.emit()
	if not require(victory.visible and room._fulfillment.is_complete() and FileAccess.get_file_as_bytes(checkpoint_path) == completed, "Cancelling must preserve the finished game"):
		return
	back.pressed.emit()
	if not require(not victory.visible and room._fulfillment.is_complete(), "Returning to the room must preserve completion"):
		return
	victory.show()
	again.pressed.emit()
	again.pressed.emit()
	await scene_changed
	var fresh := current_scene
	if not require(fresh._deliveries.is_empty() and fresh._heap_bodies.size() == 1000 and not fresh._fulfillment.is_complete() and fresh.get_node("OrderDock").selected_order == 1, "Confirming must restore the fresh playable room"):
		return
	if not require(not FileAccess.file_exists(checkpoint_path), "Confirming must clear the completed checkpoint"):
		return
	print("PASS: all 100 orders and 1000 items complete through the real room and carousel, and restart requires confirmation")
	quit(0)
