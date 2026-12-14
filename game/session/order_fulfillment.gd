extends RefCounted

var _items: Dictionary[int, Dictionary] = {}
var _remaining: Dictionary[int, int] = {}
var _required: Dictionary[int, Dictionary] = {}
var _accepted: Dictionary[int, bool] = {}
var completed_orders := 0

func _init(session: Dictionary) -> void:
	for order: Dictionary in session.orders:
		_required[order.id] = order.required.duplicate()
	for item: Dictionary in session.items:
		var id: int = item.id
		var order_id: int = item.order_id
		_items[id] = item
		_remaining[order_id] = _remaining.get(order_id, 0) + 1

func can_deliver(item_id: int, order_id: int) -> bool:
	if not _items.has(item_id) or _accepted.has(item_id):
		return false
	return required_count(order_id, _items[item_id].type) > 0

func deliver(item_id: int, order_id: int) -> bool:
	if not can_deliver(item_id, order_id):
		return false
	var type: String = _items[item_id].type
	var required := _required[order_id]
	required[type] -= 1
	_accepted[item_id] = true
	_remaining[order_id] -= 1
	if _remaining[order_id] == 0:
		completed_orders += 1
	return true

func required_count(order_id: int, item_type: String) -> int:
	var required: Dictionary = _required.get(order_id, {})
	return required.get(item_type, 0)

func remaining(order_id: int) -> int:
	return _remaining.get(order_id, -1)

func is_complete() -> bool:
	return completed_orders == _remaining.size() and not _remaining.is_empty()
