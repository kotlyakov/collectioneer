extends Control

const Checkpoint = preload("res://session/session_checkpoint.gd")
const Session = preload("res://session/order_session.gd")
const Dock = preload("res://ui/order_dock.gd")
const Warehouse = preload("res://scenes/packing_warehouse.tscn")

var save_path := "user://room-checkpoint.dat"
var _progress := -1
var _confirming := false
var _title: Label
var _summary: Label
var _continue: Button
var _new_game: Button

func _ready() -> void:
	var checkpoint := Checkpoint.read_for_session(save_path, Session.generate(Dock.SESSION_SEED))
	if not checkpoint.is_empty():
		_progress = checkpoint.deliveries.size()
	var panel := Panel.new()
	panel.set_anchors_preset(Control.PRESET_CENTER)
	panel.offset_left = -230
	panel.offset_right = 230
	panel.offset_top = -160
	panel.offset_bottom = 160
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#26383c")
	style.border_color = Color("#efbd72")
	style.set_border_width_all(2)
	style.set_corner_radius_all(16)
	panel.add_theme_stylebox_override("panel", style)
	add_child(panel)

	_title = _label(panel, 38, "Собери ящик", 34)
	_summary = _label(panel, 99, "", 18)
	_continue = _button(panel, 136, "ContinueGame")
	_new_game = _button(panel, 194, "NewGame")
	_continue.pressed.connect(_continue_pressed)
	_new_game.pressed.connect(_new_game_pressed)
	var build := str(ProjectSettings.get_setting("application/config/version")).strip_edges()
	_label(panel, 268, build if not build.is_empty() else "Разработка", 14)
	_show_choices()
	print("COLLECTIONEER_START_MENU_READY ", int(_progress >= 0))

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
	_title.text = "Собери ящик"
	_summary.text = "Собери 100 заказов"
	if _progress >= 0:
		_summary.text = "Упаковано %d из %d предметов" % [_progress, Session.ITEM_COUNT]
	_continue.text = "Продолжить"
	_continue.disabled = _progress < 0
	_new_game.text = "Новая игра"

func _continue_pressed() -> void:
	if _confirming:
		_show_choices()
		print("COLLECTIONEER_START_CANCELLED")
	elif _progress >= 0:
		_open_warehouse(false)

func _new_game_pressed() -> void:
	if _progress >= 0 and not _confirming:
		_confirming = true
		_title.text = "Начать заново?"
		_summary.text = "Текущий результат будет удалён"
		_continue.text = "Отмена"
		_new_game.text = "Начать заново"
		_continue.grab_focus()
		print("COLLECTIONEER_START_CONFIRMATION")
		return
	_open_warehouse(true)

func _open_warehouse(reset: bool) -> void:
	var room := Warehouse.instantiate()
	room.save_path = save_path
	if reset and FileAccess.file_exists(save_path):
		var error := DirAccess.remove_absolute(save_path)
		if error != OK:
			room.free()
			_summary.text = "Не удалось удалить сохранение"
			return
	var error := get_tree().change_scene_to_node(room)
	if error == OK:
		print("COLLECTIONEER_START_NEW_GAME" if reset else "COLLECTIONEER_START_CONTINUED")
	else:
		room.free()
		_summary.text = "Не удалось открыть комнату"
