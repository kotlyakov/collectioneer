extends SceneTree

const Checkpoint = preload("res://session/session_checkpoint.gd")
const Session = preload("res://session/order_session.gd")
const Dock = preload("res://ui/order_dock.gd")

func _initialize() -> void:
	var paths := OS.get_cmdline_user_args()
	if paths.is_empty() or paths.size() > 2 or (paths.size() == 2 and paths[1] != "1"):
		quit(1)
		return
	var expected := 1 if paths.size() == 2 else 0
	var state := Checkpoint.read_for_session(paths[0], Session.generate(Dock.SESSION_SEED))
	if state.is_empty() or state.deliveries.size() != expected or state.selected != 1:
		push_error("Resume checkpoint did not have the expected number of deliveries for the first order")
		quit(1)
		return
	print("COLLECTIONEER_CANCEL_CHECKPOINT deliveries=%d selected=1" % expected)
	quit()
