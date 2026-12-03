extends SceneTree

const Session = preload("res://session/order_session.gd")
const Fulfillment = preload("res://session/order_fulfillment.gd")

func _initialize() -> void:
	if not _validate():
		push_error("Order fulfillment failed validation")
		quit(1)
		return
	print("PASS: rejects invalid deliveries, accepts equivalent items and completes 100 orders in reverse order")
	quit(0)

func _validate() -> bool:
	var session := Session.generate(4524)
	var state := Fulfillment.new(session)
	var first: Dictionary = session.items[0]
	var before := state.remaining(first.order_id)
	if state.deliver(first.id, 101) or state.deliver(-1, first.order_id) or state.remaining(first.order_id) != before:
		return false
	var swapped_id := -1
	var swapped_order := -1
	for item: Dictionary in session.items:
		if item.order_id != first.order_id and item.type == first.type:
			swapped_id = item.id
			swapped_order = item.order_id
			break
	if swapped_id < 0 or not state.deliver(swapped_id, first.order_id) or not state.deliver(first.id, swapped_order):
		return false
	for index in range(session.items.size() - 1, -1, -1):
		var item: Dictionary = session.items[index]
		if item.id == swapped_id or item.id == first.id:
			continue
		if not state.deliver(item.id, item.order_id) or state.deliver(item.id, item.order_id):
			return false
	return state.is_complete() and state.completed_orders == 100
