extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	root.size = Vector2i(960, 540)
	var room := preload("res://scenes/packing_warehouse.tscn").instantiate()
	room.save_path = ""
	root.add_child(room)
	await physics_frame
	await physics_frame
	var dock := room.get_node("OrderDock")
	var drop: Vector2i = Vector2i(dock._buttons[1].get_global_rect().get_center().round())
	var accepted := _find_pick(room, true)
	if accepted.is_empty():
		push_error("No reachable item for the first order")
		quit(1)
		return
	var rejected := _find_pick(room, false, accepted.point)
	if rejected.is_empty():
		push_error("No reachable mismatched item far from the accepted pick")
		quit(1)
		return
	print("ANDROID_DROP %d %d %d %d %s" % [int(accepted.point.x), int(accepted.point.y), drop.x, drop.y, accepted.type])
	print("ANDROID_REJECT %d %d %s" % [int(rejected.point.x), int(rejected.point.y), rejected.type])
	quit(0)

func _find_pick(room: Node, matching: bool, accepted_point := Vector2.ZERO) -> Dictionary:
	var farthest := 160.0
	var candidate := {}
	for body: RigidBody3D in room._heap_bodies:
		var type: String = body.get_meta("item_type")
		if (room._fulfillment.required_count(1, type) > 0) != matching:
			continue
		var point: Vector2 = room.camera.unproject_position(body.global_position).round()
		if not Rect2(24, 132, 912, 208).has_point(point):
			continue
		var distance := absf(point.x - accepted_point.x)
		if not matching and distance <= farthest:
			continue
		if not _supports_touch(room, body, point):
			continue
		candidate = {"point": point, "type": type}
		if matching:
			return candidate
		farthest = distance
	return candidate

func _supports_touch(room: Node, body: RigidBody3D, point: Vector2) -> bool:
	for offset in [Vector2.ZERO, Vector2.LEFT * 3, Vector2.RIGHT * 3, Vector2.UP * 3, Vector2.DOWN * 3]:
		if room._ray_hit(point + offset).get("collider") != body:
			return false
	return true
