extends SceneTree

const Session = preload("res://session/order_session.gd")
const Layout = preload("res://session/packing_layout.gd")

func _initialize() -> void:
	if not _validate():
		push_error("Packing layout failed geometry checks")
		quit(1)
		return
	print("PASS: 100 valid layouts, rejects long thin item, overlap, and blocked opening")
	quit(0)

func _validate() -> bool:
	var session := Session.generate(4524)
	var catalog := {}
	for entry in Session.CATALOG:
		catalog[entry.type] = entry.size_m
	var dimensions := {}
	for item in session.items:
		if not dimensions.has(item.order_id):
			var sizes: Array[Vector3] = []
			dimensions[item.order_id] = sizes
		dimensions[item.order_id].append(catalog[item.type])
	for order in session.orders:
		var packing := Layout.arrange(dimensions[order.id])
		var inside: Vector3 = packing.inside
		if not Layout.validate(inside, Rect2(0, 0, inside.x, inside.z), packing.slots):
			return false
	var inside := Vector3.ONE
	var opening := Rect2(0, 0, 1, 1)
	var long_item := AABB(Vector3.ZERO, Vector3(1.1, 0.01, 0.01))
	var slot := AABB(Vector3(0.1, 0.0, 0.1), Vector3(0.2, 0.2, 0.2))
	var blocked := AABB(Vector3(0.7, 0.0, 0.1), Vector3(0.2, 0.2, 0.2))
	return not Layout.validate(inside, opening, [long_item]) and not Layout.validate(inside, opening, [slot, slot]) and not Layout.validate(inside, Rect2(0, 0, 0.5, 1), [blocked])
