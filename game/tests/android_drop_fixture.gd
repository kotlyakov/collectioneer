extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var args := OS.get_cmdline_user_args()
	var cutout := args.has("--cutout")
	root.size = Vector2i(1080, 540) if cutout else Vector2i(960, 540)
	var room := preload("res://scenes/packing_warehouse.tscn").instantiate()
	var resumed := args.has("--resumed")
	var next_delivery := args.has("--next-delivery")
	room.save_path = args[0] if resumed or next_delivery else ""
	root.add_child(room)
	await physics_frame
	await physics_frame
	if args.has("--seed-first-order"):
		_seed_first_order(room, args[0])
		return
	if next_delivery:
		var next := _find_pick(room, true, Vector2.ZERO, true)
		if next.is_empty():
			push_error("No reachable remaining item for the restored first order")
			quit(1)
			return
		print("ANDROID_NEXT_DELIVERY %d %d %s" % [int(next.point.x), int(next.point.y), next.type])
		quit()
		return
	if resumed:
		var candidate := _find_pick(room, false, Vector2(480, 236))
		if candidate.is_empty():
			push_error("No reachable item after resuming the cancelled grab")
			quit(1)
			return
		var accepted := _find_pick(room, true)
		if accepted.is_empty():
			push_error("No reachable first-order delivery after resuming")
			quit(1)
			return
		print("ANDROID_RESUME_PICK %d %d %s" % [int(candidate.point.x), int(candidate.point.y), candidate.type])
		print("ANDROID_RESUME_DROP %d %d %s" % [int(accepted.point.x), int(accepted.point.y), accepted.type])
		quit()
		return
	var dock := room.get_node("OrderDock")
	var drop: Vector2i = Vector2i(dock._buttons[1].get_global_rect().get_center().round())
	var accepted := _find_pick(room, true)
	if accepted.is_empty():
		push_error("No reachable item for the first order")
		quit(1)
		return
	# Model the state after the first real touch. Packing wakes nearby rigid
	# bodies, so a rejection coordinate chosen before that interaction can go
	# stale before the Android smoke test sends its second gesture.
	if not room._pack(accepted.body, 1):
		push_error("Could not simulate the first accepted delivery")
		quit(1)
		return
	for _frame in 240:
		await physics_frame
	var rejected := _find_pick(room, false, accepted.point)
	if rejected.is_empty():
		push_error("No reachable mismatched item far from the accepted pick")
		quit(1)
		return
	print("ANDROID_DROP %d %d %d %d %s" % [int(accepted.point.x), int(accepted.point.y), drop.x, drop.y, accepted.type])
	print("ANDROID_REJECT %d %d %s" % [int(rejected.point.x), int(rejected.point.y), rejected.type])
	if not args.is_empty():
		var orders := [1] if cutout else [1, 50, 100]
		for order_id in orders:
			dock.restore_selection(order_id)
			await process_frame
			await process_frame
			room.save_path = args[0].path_join("android-order-%d.dat" % order_id)
			room._save_dirty = true
			if room.save_checkpoint() != OK:
				push_error("Could not save order checkpoint")
				quit(1)
				return
			var centers := PackedStringArray()
			var first := clampi(order_id - 1, 1, 98)
			for label_id in range(first, first + 3):
				var panel: Control = dock._manifest_panels[label_id]
				centers.append(str(roundi(panel.get_global_rect().get_center().x)))
			print("ANDROID_ORDER_LABELS ", order_id, " ", " ".join(centers))
		if cutout:
			quit(0)
			return
		var deliveries: Array[Vector2i] = []
		for item in room._session.items:
			deliveries.append(Vector2i(item.id, item.order_id))
		var file := args[0].path_join("android-completed.dat")
		if room.Checkpoint.write(file, {"version": room.Checkpoint.VERSION, "seed": room._session.seed, "deliveries": deliveries, "poses": {}, "selected": 100}) != OK:
			push_error("Could not save completed checkpoint")
			quit(1)
			return
	quit(0)

func _seed_first_order(room: Node, path: String) -> void:
	var last := _find_pick(room, true)
	if last.is_empty():
		push_error("No reachable last item for the first order")
		quit(1)
		return
	var deliveries: Array[Vector2i] = []
	var poses := {}
	for body: RigidBody3D in room._heap_bodies:
		var id: int = body.get_meta("item_id")
		if body != last.body and room._fulfillment.can_deliver(id, 1):
			deliveries.append(Vector2i(id, 1))
		else:
			poses[id] = body.transform
	var state := {"version": room.Checkpoint.VERSION, "seed": room._session.seed,
		"deliveries": deliveries, "poses": poses, "selected": 1}
	if room.Checkpoint.write(path, state) != OK or room.Checkpoint.read_for_session(path, room._session).is_empty():
		push_error("Could not save valid first-order fixture")
		quit(1)
		return
	var drop: Vector2i = Vector2i(room.get_node("OrderDock")._buttons[1].get_global_rect().get_center().round())
	print("ANDROID_FIRST_ORDER_FINAL_DROP %d %d %d" % [deliveries.size(), drop.x, drop.y])
	quit(0)

func _find_pick(room: Node, matching: bool, accepted_point := Vector2.ZERO, remaining_only := false) -> Dictionary:
	var farthest := 160.0
	var candidate := {}
	for body: RigidBody3D in room._heap_bodies:
		var type: String = body.get_meta("item_type")
		if (room._fulfillment.required_count(1, type) > 0) != matching:
			continue
		if remaining_only and not room._fulfillment.can_deliver(body.get_meta("item_id"), 1):
			continue
		var point: Vector2 = room.camera.unproject_position(body.global_position).round()
		# Keep fixture taps above the dock's top edge (308 px at 960×540), so
		# overlay controls cannot capture the touch instead of the 3D item.
		if not Rect2(24, 132, 912, 152).has_point(point):
			continue
		var distance := absf(point.x - accepted_point.x)
		if not matching and distance <= farthest:
			continue
		if not _supports_touch(room, body, point):
			continue
		candidate = {"point": point, "type": type, "body": body}
		if matching:
			return candidate
		farthest = distance
	return candidate

func _supports_touch(room: Node, body: RigidBody3D, point: Vector2) -> bool:
	for offset in [Vector2.ZERO, Vector2.LEFT * 3, Vector2.RIGHT * 3, Vector2.UP * 3, Vector2.DOWN * 3]:
		if room._ray_hit(point + offset).get("collider") != body:
			return false
	return true
