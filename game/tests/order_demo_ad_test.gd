extends SceneTree

const Warehouse := preload("res://scenes/packing_warehouse.tscn")

class DemoAds:
	extends RefCounted

	var requests := 0
	var room: Node
	var saved_at_request := 0
	var order_at_request := 0

	func show_demo_banner() -> void:
		requests += 1
		var checkpoint: Dictionary = room.Checkpoint.read_for_session(room.save_path, room._session)
		saved_at_request = checkpoint.get("deliveries", []).size()
		order_at_request = room.get_node("OrderDock").selected_order

var _path := "user://demo-ad-test-%d.dat" % OS.get_process_id()
var _ads := DemoAds.new()

func _initialize() -> void:
	call_deferred("_run")

func require(condition: bool, message: String) -> bool:
	if not condition:
		push_error(message)
		quit(1)
	return condition

func open_room() -> Node:
	var room := Warehouse.instantiate()
	room.save_path = _path
	_ads.room = room
	root.add_child(room)
	return room

func _run() -> void:
	root.size = Vector2i(960, 540)
	Engine.register_singleton(&"CollectioneerDemoAds", _ads)
	var room := open_room()
	var required: int = room._fulfillment.remaining(1)
	var wrong: RigidBody3D
	for body: RigidBody3D in room._heap_bodies:
		if not room._fulfillment.can_deliver(body.get_meta("item_id"), 1):
			wrong = body
			break
	if not require(wrong != null and not room._pack(wrong, 1) and _ads.requests == 0,
			"A wrong item must not request a demo ad"):
		return
	for body: RigidBody3D in room._heap_bodies.duplicate():
		if room._fulfillment.can_deliver(body.get_meta("item_id"), 1):
			if not require(room._pack(body, 1), "Each matching item must be accepted"):
				return
			if not require(_ads.requests == 0, "The ad must wait until the order transition finishes"):
				return
	if not require(room._fulfillment.remaining(1) == 0, "Expected a completed first order"):
		return
	await create_timer(0.65).timeout
	if not require(_ads.requests == 1 and _ads.saved_at_request == required and _ads.order_at_request == 2,
			"Expected exactly one demo request after the durable delivery and transition to order 2"):
		return
	room.free()
	room = open_room()
	await create_timer(0.65).timeout
	if not require(_ads.requests == 1 and room.get_node("OrderDock").selected_order == 2,
			"Restoring the completed order must not request a demo again"):
		return
	room.free()
	Engine.unregister_singleton(&"CollectioneerDemoAds")
	DirAccess.remove_absolute(_path)
	print("PASS: demo ad follows the first durable order transition and is not replayed on restore")
	quit(0)
