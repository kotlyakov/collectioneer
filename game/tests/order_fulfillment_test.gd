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
	var other_order := 2 if first.order_id == 1 else 1
	if state.deliver(first.id, other_order):
		return false
	if not _validate_equivalent_items():
		return false
	for index in range(session.items.size() - 1, -1, -1):
		var item: Dictionary = session.items[index]
		if not state.deliver(item.id, item.order_id) or state.deliver(item.id, item.order_id):
			return false
	return state.is_complete() and state.completed_orders == 100


# Keep the interchangeable-item rule covered without adding repeats to the room.
func _validate_equivalent_items() -> bool:
	var state := Fulfillment.new({
		"orders": [{"id": 1, "required": {"fixture": 1}}, {"id": 2, "required": {"fixture": 1}}],
		"items": [{"id": 1, "type": "fixture", "order_id": 1}, {"id": 2, "type": "fixture", "order_id": 2}],
	})
	return state.deliver(2, 1) and state.deliver(1, 2) and state.is_complete()
