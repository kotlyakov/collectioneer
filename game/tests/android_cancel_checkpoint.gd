extends SceneTree

const Checkpoint = preload("res://session/session_checkpoint.gd")
const Session = preload("res://session/order_session.gd")
const Dock = preload("res://ui/order_dock.gd")

func _initialize() -> void:
	var paths := OS.get_cmdline_user_args()
	if paths.size() != 1:
		quit(1)
		return
	var state := Checkpoint.read_for_session(paths[0], Session.generate(Dock.SESSION_SEED))
	if state.is_empty() or not state.deliveries.is_empty() or state.selected != 1:
		push_error("Cancelled grab must preserve a valid first order with zero deliveries")
		quit(1)
		return
	print("COLLECTIONEER_CANCEL_CHECKPOINT deliveries=0 selected=1")
	quit()
