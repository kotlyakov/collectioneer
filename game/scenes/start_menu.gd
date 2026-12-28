extends Control

const Checkpoint = preload("res://session/session_checkpoint.gd")
const Session = preload("res://session/order_session.gd")
const Dock = preload("res://ui/order_dock.gd")
const Warehouse = preload("res://scenes/packing_warehouse.tscn")

const Feedback = preload("res://session/game_feedback.gd")

var settings_path := Feedback.SETTINGS_PATH
const GestureTutorial = preload("res://ui/gesture_tutorial.gd")

var tutorial_path := GestureTutorial.SAVE_PATH
var save_path := "user://room-checkpoint.dat"
var _progress := -1
var _confirming := false
var _opening := false
var _title: Label
var _summary: Label
var _continue: Button
var _new_game: Button
var _settings_button: Button
var _tutorial_reset: Button
var _zoom_button: Button
var _licenses_button: Button
var _licenses_scroll: ScrollContainer
var _build_label: Label
var _zoom: int
var _settings_open := false
var _settings: Vector2i
var _panel_style: StyleBoxFlat

var _original_quit_on_go_back := true

func _ready() -> void:
	_original_quit_on_go_back = get_tree().quit_on_go_back
	get_tree().quit_on_go_back = false
	var checkpoint := Checkpoint.read_for_session(save_path, Session.generate(Dock.SESSION_SEED))
	if not checkpoint.is_empty():
		_progress = checkpoint.deliveries.size()
	var panel := Panel.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -230
	panel.offset_right = 230
	panel.offset_top = -160
	panel.offset_bottom = 190
	_panel_style = StyleBoxFlat.new()
	_panel_style.bg_color = Color("#26383c")
	_panel_style.border_color = Color("#efbd72")
	_panel_style.set_border_width_all(2)
	_panel_style.set_corner_radius_all(16)
	panel.add_theme_stylebox_override("panel", _panel_style)
	add_child(panel)

	_title = _label(panel, 38, "Собери ящик", 34)
	_summary = _label(panel, 99, "", 18)
	_continue = _button(panel, 136, "ContinueGame")
	_new_game = _button(panel, 194, "NewGame")
	_tutorial_reset = _button(panel, 81, "ResetTutorial")
	_tutorial_reset.position.x = 44
	_tutorial_reset.size.x = 182
	_tutorial_reset.add_theme_font_size_override("font_size", 16)
	_zoom_button = _button(panel, 81, "ZoomSensitivity")
	_zoom_button.position.x = 234
	_zoom_button.size.x = 182
	_zoom_button.add_theme_font_size_override("font_size", 16)
	_zoom_button.pressed.connect(_cycle_zoom)
	_tutorial_reset.pressed.connect(_reset_tutorial)
	_settings_button = _button(panel, 252, "Settings")
	_settings_button.pressed.connect(_settings_pressed)
	_continue.pressed.connect(_continue_pressed)
	_new_game.pressed.connect(_new_game_pressed)
	var build := str(ProjectSettings.get_setting("application/config/version")).strip_edges()
	_build_label = _label(panel, 302, build if not build.is_empty() else "Разработка", 14)
	_licenses_button = _button(panel, 308, "Licenses")
	_licenses_button.position.x = 130
	_licenses_button.size = Vector2(200, 30)
	_licenses_button.text = "Лицензии"
	_licenses_button.add_theme_font_size_override("font_size", 16)
	_licenses_button.pressed.connect(_show_licenses)
	_show_choices()
	print("COLLECTIONEER_START_MENU_READY ", int(_progress >= 0))

func _exit_tree() -> void:
	get_tree().quit_on_go_back = _original_quit_on_go_back

func _notification(what: int) -> void:
	if what != NOTIFICATION_WM_GO_BACK_REQUEST or _opening:
		return
	if _settings_open:
		_settings_pressed()
	elif _confirming:
		_continue_pressed()
	elif _original_quit_on_go_back:
		get_tree().quit()

func _label(panel: Control, y: float, caption: String, font_size: int) -> Label:
	var label := Label.new()
	label.position = Vector2(26, y)
	label.size.x = 408
	label.text = caption
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color("#fff1cf"))
	panel.add_child(label)
	return label

func _button(panel: Control, y: float, node_name: String) -> Button:
	var button := Button.new()
	button.name = node_name
	button.position = Vector2(54, y)
	button.size = Vector2(352, 48)
	button.add_theme_font_size_override("font_size", 22)
	panel.add_child(button)
	return button

func _show_choices() -> void:
	_confirming = false
	_settings_open = false
	_licenses_button.hide()
	_build_label.show()
	_panel_style.bg_color = Color("#26383c")
	_settings_button.text = "Настройки"
	_settings_button.show()
	_tutorial_reset.hide()
	_zoom_button.hide()
	_tutorial_reset.disabled = false
	_title.text = "Собери ящик"
	_summary.position.y = 99
	_summary.text = "Собери 100 заказов"
	if _progress >= 0:
		_summary.text = "Упаковано %d из %d предметов" % [_progress, Session.ITEM_COUNT]
	_continue.text = "Продолжить"
	_continue.disabled = _progress < 0
	_new_game.text = "Новая игра"

func _continue_pressed() -> void:
	if _settings_open:
		_flip_setting(Vector2i(1, 0))
		return
	if _confirming:
		_show_choices()
		print("COLLECTIONEER_START_CANCELLED")
	elif _progress >= 0:
		_open_warehouse(false)

func _new_game_pressed() -> void:
	if _settings_open:
		_flip_setting(Vector2i(0, 1))
		return
	if _progress >= 0 and not _confirming:
		_confirming = true
		_settings_button.hide()
		_title.text = "Начать заново?"
		_summary.text = "Текущий результат будет удалён"
		_continue.text = "Отмена"
		_new_game.text = "Начать заново"
		_continue.grab_focus()
		print("COLLECTIONEER_START_CONFIRMATION")
		return
	_open_warehouse(true)

func _settings_pressed() -> void:
	if _licenses_scroll != null and _licenses_scroll.visible:
		_licenses_scroll.hide()
		_panel_style.bg_color = Color("#304649")
		_title.text = "Настройки"
		_continue.show()
		_new_game.show()
		_tutorial_reset.show()
		_zoom_button.show()
		_licenses_button.show()
		print("COLLECTIONEER_LICENSES_CLOSED")
		return
	if _settings_open:
		_show_choices()
		print("COLLECTIONEER_SETTINGS_CLOSED")
		return
	_settings_open = true
	_settings = Feedback.read_settings(settings_path)
	_zoom = Feedback.read_zoom(settings_path)
	_panel_style.bg_color = Color("#304649")
	_settings_button.text = "Назад"
	_continue.disabled = false
	_title.text = "Настройки"
	_summary.position.y = 10
	_tutorial_reset.text = "Повторить обучение"
	_tutorial_reset.show()
	_zoom_button.show()
	_build_label.hide()
	_licenses_button.show()
	_show_settings()
	print("COLLECTIONEER_SETTINGS_READY ", Feedback.describe(_settings), " zoom=", _zoom)

func _license_label(node_name: String, contents: String) -> Label:
	var label := Label.new()
	label.name = node_name
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.text = contents
	return label

func _show_licenses() -> void:
	if _licenses_scroll == null:
		_licenses_scroll = ScrollContainer.new()
		_licenses_scroll.position = Vector2(54, 91)
		_licenses_scroll.size = Vector2(352, 149)
		_licenses_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		_title.get_parent().add_child(_licenses_scroll)
		var notices := PackedStringArray(["Godot Engine", Engine.get_license_text()])
		for component: Dictionary in Engine.get_copyright_info():
			notices.append(component.name)
			for part: Dictionary in component.parts:
				notices.append("\n".join(part.copyright))
				notices.append(part.license)
		var license_texts := Engine.get_license_info()
		for license: String in license_texts:
			notices.append(license)
			notices.append(license_texts[license])
		notices.append("Kotlin 2.1.21")
		notices.append(FileAccess.get_file_as_string("res://licenses/kotlin.txt"))
		notices.append("Kotlin Coroutines 1.6.4")
		notices.append(FileAccess.get_file_as_string("res://licenses/kotlinx-coroutines.txt"))
		notices.append("AndroidX · Apache License 2.0")
		notices.append("JetBrains Annotations 13.0 · Apache License 2.0")
		notices.append(FileAccess.get_file_as_string("res://licenses/androidx-apache-2.0.txt"))
		var sections := VBoxContainer.new()
		sections.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		sections.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_licenses_scroll.add_child(sections)
		sections.add_child(_license_label("LicenseNotices", "\n\n".join(notices)))
		var llvm_notices := PackedStringArray([
			"LLVM libc++",
			FileAccess.get_file_as_string("res://licenses/libcxx-license.txt"),
			FileAccess.get_file_as_string("res://licenses/libcxx-credits.txt"),
		])
		sections.add_child(_license_label("LibcxxNotices", "\n\n".join(llvm_notices)))
	_panel_style.bg_color = Color("#36454d")
	_title.text = "Лицензии"
	_summary.text = ""
	_continue.hide()
	_new_game.hide()
	_tutorial_reset.hide()
	_zoom_button.hide()
	_licenses_button.hide()
	_licenses_scroll.show()
	print("COLLECTIONEER_LICENSES_OPENED")

func _reset_tutorial() -> void:
	if FileAccess.file_exists(tutorial_path) and DirAccess.remove_absolute(tutorial_path) != OK:
		_tutorial_reset.text = "Ошибка сброса"
		return
	_tutorial_reset.text = "Обучение сброшено"
	_tutorial_reset.disabled = true

func _cycle_zoom() -> void:
	var presets := Feedback.ZOOM_PRESETS
	var next := presets[(presets.find(_zoom) + 1) % presets.size()]
	if Feedback.save_zoom(settings_path, next) != OK:
		_summary.text = "Не удалось сохранить настройки"
		return
	_zoom = next
	_show_settings()
	print("COLLECTIONEER_ZOOM_SAVED ", _zoom)

func _show_settings() -> void:
	_summary.text = ""
	_zoom_button.text = "Приближение · %d%%" % _zoom
	_continue.text = "Звук · " + ("вкл" if _settings.x else "выкл")
	_new_game.text = "Вибрация · " + ("вкл" if _settings.y else "выкл")

func _flip_setting(axis: Vector2i) -> void:
	var next := Vector2i(_settings.x ^ axis.x, _settings.y ^ axis.y)
	if Feedback.save_settings(settings_path, next) != OK:
		_summary.text = "Не удалось сохранить настройки"
		return
	_settings = next
	_show_settings()
	print("COLLECTIONEER_SETTINGS_SAVED ", Feedback.describe(_settings))

func _open_warehouse(reset: bool) -> void:
	if _opening:
		return
	_opening = true
	_panel_style.bg_color = Color("#344148")
	_title.text = "Загружаем склад"
	_summary.text = "Готовим предметы и заказы"
	_continue.hide()
	_new_game.hide()
	_settings_button.hide()
	# Present the panel while the menu still owns the window.
	if DisplayServer.get_name() == "headless":
		await get_tree().process_frame
	else:
		await RenderingServer.frame_post_draw
	var room := Warehouse.instantiate()
	room.save_path = save_path
	room.tutorial_path = tutorial_path
	room.settings_path = settings_path
	if reset and FileAccess.file_exists(save_path):
		var error := DirAccess.remove_absolute(save_path)
		if error != OK:
			room.free()
			_show_opening_error("Не удалось удалить сохранение")
			return
	var error := get_tree().change_scene_to_node(room)
	if error == OK:
		print("COLLECTIONEER_START_NEW_GAME" if reset else "COLLECTIONEER_START_CONTINUED")
	else:
		room.free()
		_show_opening_error("Не удалось открыть комнату")

func _show_opening_error(message: String) -> void:
	_opening = false
	_continue.show()
	_new_game.show()
	_show_choices()
	_summary.text = message
