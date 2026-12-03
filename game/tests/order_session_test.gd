extends SceneTree

const Session = preload("res://session/order_session.gd")

func _initialize() -> void:
	var session := Session.generate(4524)
	if not _validate(session) or session != Session.generate(4524) or session == Session.generate(26):
		push_error("Session must be balanced and reproducible, while different seeds change orders")
		quit(1)
		return
	print("PASS: 100 orders, 1000 unique items, exact counts by type and destination, seeded variation")
	quit(0)

func _validate(session: Dictionary) -> bool:
	if session.orders.size() != 100 or session.items.size() != 1000:
		return false
	var seen := {}
	var grouped := {}
	for item in session.items:
		if seen.has(item.id) or item.order_id < 1 or item.order_id > 100:
			return false
		seen[item.id] = true
		if not grouped.has(item.order_id):
			grouped[item.order_id] = {}
		var counts: Dictionary = grouped[item.order_id]
		counts[item.type] = counts.get(item.type, 0) + 1
	var lengths := {}
	for index in session.orders.size():
		var order: Dictionary = session.orders[index]
		if order.id != index + 1 or grouped.get(order.id) != order.required:
			return false
		var size := 0
		for quantity: int in order.required.values():
			size += quantity
		lengths[size] = true
	return lengths.size() > 1
