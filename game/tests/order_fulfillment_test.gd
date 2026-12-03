extends SceneTree

const Session = preload("res://session/order_session.gd")
const Fulfillment = preload("res://session/order_fulfillment.gd")

func _initialize() -> void:
	if not _validate():
		push_error("Order fulfillment failed validation")
		quit(1)
		return
	print("PASS: rejects wrong order, unknown and duplicate items; completes 100 orders in reverse order")
	quit(0)

func _validate() -> bool:
	var session := Session.generate(4524)
	var state := Fulfillment.new(session)
	var first: Dictionary = session.items[0]
	var before := state.remaining(first.order_id)
	if state.deliver(first.id, 100) or state.deliver(-1, first.order_id) or state.remaining(first.order_id) != before:
		return false
	for index in range(session.items.size() - 1, -1, -1):
		var item: Dictionary = session.items[index]
		if not state.deliver(item.id, item.order_id) or state.deliver(item.id, item.order_id):
			return false
	return state.is_complete() and state.completed_orders == 100
