extends SceneTree

const Checkpoint = preload("res://session/session_checkpoint.gd")
const Session = preload("res://session/order_session.gd")
const Dock = preload("res://ui/order_dock.gd")

func _initialize() -> void:
	var paths := OS.get_cmdline_user_args()
	if paths.is_empty() or paths.size() > 3 or (paths.size() >= 2 and paths[1] not in ["0", "1", "2"]) \
			or (paths.size() == 3 and paths[2] != "2"):
		quit(1)
		return
	var expected := int(paths[1]) if paths.size() >= 2 else 0
	var selected := 2 if paths.size() == 3 else 1
	var state := Checkpoint.read_for_session(paths[0], Session.generate(Dock.SESSION_SEED))
	if state.is_empty() or state.deliveries.size() != expected or state.selected != selected:
		push_error("Resume checkpoint did not have the expected number of deliveries or the expected selected order")
		quit(1)
		return
	print("COLLECTIONEER_CANCEL_CHECKPOINT deliveries=%d selected=%d" % [expected, selected])
	quit()
