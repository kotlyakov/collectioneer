extends SceneTree

const Feedback = preload("res://session/game_feedback.gd")
var _settings_path := "user://feedback-smoke-%d.cfg" % OS.get_process_id()

var _tutorial_path := "user://tutorial-smoke-%d.cfg" % OS.get_process_id()
var _path := "user://startup-smoke-%d.dat" % OS.get_process_id()

func _initialize() -> void:
	_run.call_deferred()

func _require(condition: bool, message: String) -> bool:
	if not condition:
		push_error(message)
		quit(1)
	return condition

func _open_menu(scene: PackedScene) -> Node:
	# Let deferred warehouse layout finish before simulating a relaunch.
	await process_frame
	await process_frame
	var menu := scene.instantiate()
	menu.save_path = _path
	menu.tutorial_path = _tutorial_path
	menu.settings_path = _settings_path
	change_scene_to_node(menu)
	await scene_changed
	return menu

func _run() -> void:
	DirAccess.remove_absolute(_path)
	root.size = Vector2i(960, 540)
	if not _require(ProjectSettings.get_setting("application/boot_splash/show_image") == false, "Boot splash image must remain disabled"):
		return
	var scene := load(ProjectSettings.get_setting("application/run/main_scene")) as PackedScene
	var menu := await _open_menu(scene)
	if not _require(menu.name == "StartMenu", "Project must load the start menu"):
		return
	var new_game := menu.find_child("NewGame", true, false) as Button
	var resume := menu.find_child("ContinueGame", true, false) as Button
	await process_frame
	if not _require(new_game.get_global_rect().get_center() == Vector2(480, 328) and resume.get_global_rect().get_center() == Vector2(480, 270), "Startup controls must be centered at 960×540"):
		return
	if not _require(resume.disabled, "Continue must be disabled before the first save"):
		return
	var settings := menu.find_child("Settings", true, false) as Button
	if not _require(settings != null and settings.get_global_rect().get_center() == Vector2(480, 386), "Settings must stay within the startup panel"):
		return
	if FileAccess.file_exists(_settings_path):
		DirAccess.remove_absolute(_settings_path)
	settings.pressed.emit()
	var licenses := menu.find_child("Licenses", true, false) as Button
	menu.settings_path = "user://"
	resume.pressed.emit()
	menu.settings_path = _settings_path
	await process_frame
	var settings_error: Label = menu._summary
	if not _require(settings_error.text == "Не удалось сохранить настройки" and menu._settings == Vector2i.ONE,
			"A failed settings write must display an error and keep the previous values"):
		return
	for control in [menu._title, menu._tutorial_reset, menu._zoom_button, resume, new_game, settings, licenses]:
		if not _require(not settings_error.get_global_rect().intersects(control.get_global_rect()),
				"Settings error must be readable without covering any control"):
			return
	licenses.pressed.emit()
	if not _require(settings_error.text.is_empty(), "An old save error must not appear over the licenses"):
		return
	var notices := menu.find_child("LicenseNotices", true, false) as Label
	var llvm_notices := menu.find_child("LibcxxNotices", true, false) as Label
	var components := Engine.get_copyright_info()
	if not _require(notices != null and notices.is_visible_in_tree() and notices.text.contains(Engine.get_license_text())
			and not components.is_empty() and notices.text.contains(components[0].name)
			and notices.text.contains("Kotlin 2.1.21\n\n" + FileAccess.get_file_as_string("res://licenses/kotlin.txt"))
			and notices.text.contains("Kotlin Coroutines 1.6.4\n\n" + FileAccess.get_file_as_string("res://licenses/kotlinx-coroutines.txt"))
			and FileAccess.get_file_as_string("res://licenses/kotlin.txt").contains("Apache License")
			and FileAccess.get_file_as_string("res://licenses/kotlinx-coroutines.txt").contains("Apache License")
			and notices.text.contains("AndroidX · Apache License 2.0")
			and notices.text.contains("JetBrains Annotations 13.0 · Apache License 2.0\n\n"
				+ FileAccess.get_file_as_string("res://licenses/androidx-apache-2.0.txt"))
			and FileAccess.get_file_as_string("res://licenses/androidx-apache-2.0.txt").contains("END OF TERMS AND CONDITIONS")
			and llvm_notices != null and llvm_notices.text.contains("LLVM libc++\n\n"
				+ FileAccess.get_file_as_string("res://licenses/libcxx-license.txt") + "\n\n"
				+ FileAccess.get_file_as_string("res://licenses/libcxx-credits.txt"))
			and llvm_notices.text.contains("LLVM Exceptions to the Apache 2.0 License")
			and FileAccess.get_file_as_string("res://licenses/libcxx-credits.txt").contains("LLVM/libc++"),
			"License settings must show the engine license and component attributions offline"):
		return
	menu.notification(Node.NOTIFICATION_WM_GO_BACK_REQUEST)
	if not _require(not notices.is_visible_in_tree() and resume.is_visible_in_tree(), "Android Back from licenses must restore the settings controls"):
		return
	resume.pressed.emit()
	if not _require(Feedback.read_settings(_settings_path) == Vector2i(0, 1), "Sound toggle must preserve vibration"):
		return
	var zoom := menu.find_child("ZoomSensitivity", true, false) as Button
	await process_frame
	if not _require(zoom != null and zoom.get_global_rect().get_center() == Vector2(575, 215), "Zoom control must fit alongside the tutorial reset"):
		return
	if not _require(Feedback.read_zoom(_settings_path) == 100, "Existing settings must use normal sensitivity by default"):
		return
	zoom.pressed.emit()
	new_game.pressed.emit()
	menu.notification(Node.NOTIFICATION_WM_GO_BACK_REQUEST)
	if not _require(menu._title.text == "Собери ящик" and not quit_on_go_back, "Android Back from settings must return to the start screen"):
		return
	menu = await _open_menu(scene)
	settings = menu.find_child("Settings", true, false) as Button
	settings.pressed.emit()
	if not _require(menu._settings == Vector2i.ZERO and menu._zoom == 125, "Feedback and sensitivity must persist independently across menu instances"):
		return
	settings.pressed.emit()
	new_game = menu.find_child("NewGame", true, false) as Button
	new_game.pressed.emit()
	if not _require(menu._opening and menu._title.text == "Загружаем склад" and not new_game.visible, "Show loading and hide its controls before switching scenes"):
		return
	new_game.pressed.emit()
	await scene_changed
	var room := current_scene
	if not _require(quit_on_go_back, "Entering the warehouse must restore its original Android Back behavior"):
		return
	if not _require(is_equal_approx(room.pinch_zoom_sensitivity, 1.25), "Warehouse must load the saved sensitivity"):
		return
	DirAccess.remove_absolute(_settings_path)
	await process_frame
	var tutorial = room._tutorial
	if not _require(tutorial._active.is_empty(), "Do not draw the tutorial over the unsnapped carousel"):
		return
	await room._dock.carousel_positioned
	var dismiss := tutorial.find_child("DismissGestureHint", true, false) as Button
	if not _require(tutorial._active == "drag" and dismiss.get_global_rect().get_center() == Vector2(480, 156), "Fresh launch must show an accessible drag tutorial"):
		return
	if not _require(not room._dock._status_panel.visible, "Tutorial must hide the overlapping status toast"):
		return
	var inspection := room.get_node("OrderDock/InspectRoom") as Button
	inspection.pressed.emit()
	if not _require(not dismiss.is_visible_in_tree() and room._dock._status_panel.visible and room._dock._status.text.contains("«Ящики»"), "Inspection must pause the drag tutorial and explain how to return"):
		return
	inspection.pressed.emit()
	if not _require(tutorial._active == "drag" and dismiss.is_visible_in_tree() and not room._dock._status_panel.visible, "Returning to the crates must resume the unacknowledged drag tutorial"):
		return
	room._dock.show_status("Предмет выбран")
	dismiss.pressed.emit()
	if not _require(room._dock._status_panel.visible and room._dock._status.text == "Предмет выбран", "Closing the tutorial must restore the latest status"):
		return
	tutorial.offer("pile")
	tutorial.offer("zoom")
	dismiss.pressed.emit()
	if not _require(tutorial._active == "zoom" and not room._dock._status_panel.visible, "Dismissing the pile hint must reveal the queued zoom hint"):
		return
	dismiss.pressed.emit()

	var camera := room.get_node_or_null("Camera3D") as Camera3D
	if not _require(camera != null and camera.current and room._session.items.size() == 1000 and room._session.orders.size() == 100 and not room.has_node("SampleBox"), "New Game must open the real, playable warehouse"):
		return
	for body in room._heap_bodies:
		if room._fulfillment.can_deliver(body.get_meta("item_id"), 1):
			room._pack(body, 1)
			break
	if not _require(tutorial._active.is_empty(), "Dismissing the final tutorial must hide it"):
		return
	menu = await _open_menu(scene)
	var before := FileAccess.get_file_as_bytes(_path)
	new_game = menu.find_child("NewGame", true, false) as Button
	resume = menu.find_child("ContinueGame", true, false) as Button
	if not _require(not before.is_empty() and not resume.disabled, "A valid checkpoint must enable Continue"):
		return
	new_game.pressed.emit()
	if not _require(menu._confirming and FileAccess.get_file_as_bytes(_path) == before, "New Game must ask before deleting progress"):
		return
	menu.notification(Node.NOTIFICATION_WM_GO_BACK_REQUEST)
	if not _require(not menu._confirming and FileAccess.get_file_as_bytes(_path) == before, "Android Back must cancel restart without touching the checkpoint"):
		return
	resume.pressed.emit()
	await scene_changed
	if not _require(current_scene._tutorial._active.is_empty(), "Completed hints must stay hidden after Continue"):
		return
	if not _require(current_scene._deliveries.size() == 1, "Continue must restore the actual accepted item"):
		return
	menu = await _open_menu(scene)
	new_game = menu.find_child("NewGame", true, false) as Button
	new_game.pressed.emit()
	new_game.pressed.emit()
	await scene_changed
	if not _require(not FileAccess.file_exists(_path) and current_scene._heap_bodies.size() == 1000 and current_scene._deliveries.is_empty(), "Confirmed New Game must clear progress and start a fresh room"):
		return
	var corrupt := FileAccess.open(_path, FileAccess.WRITE)
	corrupt.store_string("invalid save")
	corrupt.close()
	menu = await _open_menu(scene)
	if not _require(menu.find_child("ContinueGame", true, false).disabled, "An invalid checkpoint must disable Continue"):
		return
	DirAccess.remove_absolute(_path)
	menu.find_child("Settings", true, false).pressed.emit()
	menu.find_child("ResetTutorial", true, false).pressed.emit()
	if not _require(not FileAccess.file_exists(_tutorial_path), "Settings must reset tutorial progress"):
		return
	print("PASS: default project opens the start menu, restores a valid session, and safely starts a new one")
	quit(0)
