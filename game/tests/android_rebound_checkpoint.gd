extends SceneTree

const Checkpoint = preload("res://session/session_checkpoint.gd")
const Session = preload("res://session/order_session.gd")
const Dock = preload("res://ui/order_dock.gd")

func _initialize() -> void:
	call_deferred("_verify")

func _verify() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() != 3:
		push_error("Expected the initial checkpoint, saved checkpoint and rejected item type")
		quit(1)
		return
	var session := Session.generate(Dock.SESSION_SEED)
	var before := Checkpoint.read_for_session(args[0], session)
	var saved := Checkpoint.read_for_session(args[1], session)
	if before.is_empty() or saved.is_empty():
		push_error("Rejection checkpoint is invalid")
		quit(1)
		return
	if before.deliveries.size() != 1 or saved.deliveries != before.deliveries \
			or before.selected != 1 or saved.selected != before.selected:
		push_error("Rejected drop changed the accepted delivery or active order")
		quit(1)
		return

	var rejected_id := -1
	for item: Dictionary in session.items:
		if item.type == args[2]:
			rejected_id = item.id
			break
	if not before.poses.has(rejected_id) or not saved.poses.has(rejected_id):
		push_error("Rejected item is missing from the warehouse checkpoint")
		quit(1)
		return
	var pose: Transform3D = saved.poses[rejected_id]
	var original: Transform3D = before.poses[rejected_id]
	if pose.origin.distance_to(original.origin) < 0.1:
		push_error("Rejected item still has its original position")
		quit(1)
		return

	var room := preload("res://scenes/packing_warehouse.tscn").instantiate()
	room.save_path = args[1]
	root.add_child(room)
	for body: RigidBody3D in room._heap_bodies:
		if body.get_meta("item_id") == rejected_id and body.transform.is_equal_approx(pose):
			print("COLLECTIONEER_REBOUND_CHECKPOINT ", args[2], " id=", rejected_id, " deliveries=1")
			quit()
			return
	push_error("Rejected item was not restored to its saved warehouse pose")
	quit(1)
