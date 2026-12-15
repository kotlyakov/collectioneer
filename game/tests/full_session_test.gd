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
	room.save_path = ""
	root.add_child(room)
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
	back.pressed.emit()
	if not require(not victory.visible and room._fulfillment.is_complete(), "Returning to the room must preserve completion"):
		return
	print("PASS: all 100 orders and 1000 items complete through the real room and carousel")
	quit(0)
