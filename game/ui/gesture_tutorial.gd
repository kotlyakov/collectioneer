extends CanvasLayer

signal hint_visibility_changed(visible: bool)

const SAVE_PATH := "user://gesture-tutorial.cfg"
const MESSAGES := {
	"drag": "Перетащи вещь в открытый ящик",
	"pile": "Разгребай вещи, чтобы открыть нижние",
	"zoom": "Разведи два пальца, чтобы приблизить",
}

var _path: String
var _seen := ConfigFile.new()
var _pending: Array[String] = []
var _active := ""
var _inspecting := false
var _panel: Panel
var _label: Label

func _init(path := SAVE_PATH) -> void:
	_path = path
	_seen.load(_path)

func _ready() -> void:
	layer = 8
	_panel = Panel.new()
	_panel.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_panel.offset_left = -230
	_panel.offset_right = 230
	_panel.offset_top = 78
	_panel.offset_bottom = 178
	_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#304649")
	style.border_color = Color("#efbd72")
	style.set_border_width_all(2)
	style.set_corner_radius_all(14)
	_panel.add_theme_stylebox_override("panel", style)
	add_child(_panel)
	_label = Label.new()
	_label.position = Vector2(12, 12)
	_label.size.x = 436
	_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label.add_theme_font_size_override("font_size", 20)
	_panel.add_child(_label)
	var dismiss := Button.new()
	dismiss.name = "DismissGestureHint"
	dismiss.text = "Понятно"
	dismiss.position = Vector2(160, 56)
	dismiss.size = Vector2(140, 44)
	dismiss.pressed.connect(_dismiss)
	_panel.add_child(dismiss)
	_panel.hide()

func offer(cue: String) -> void:
	if _seen.get_value("seen", cue, false) or cue == _active or _pending.has(cue):
		return
	_pending.append(cue)
	_show_next()

func set_inspecting(inspecting: bool) -> void:
	_inspecting = inspecting
	if _active == "drag":
		_update_visibility()

func _show_next() -> void:
	if not _active.is_empty() or _pending.is_empty():
		return
	_active = _pending.pop_front()
	_label.text = MESSAGES[_active]
	_update_visibility()

func _update_visibility() -> void:
	var visible_hint := not _active.is_empty() and not (_active == "drag" and _inspecting)
	_panel.visible = visible_hint
	hint_visibility_changed.emit(visible_hint)
	if visible_hint and OS.is_debug_build():
		print("COLLECTIONEER_TUTORIAL_SHOWN ", _active)

func _dismiss() -> void:
	_seen.set_value("seen", _active, true)
	var error := _seen.save(_path)
	if error != OK:
		push_warning("Gesture tutorial progress was not saved: %s" % error_string(error))
	if OS.is_debug_build():
		print("COLLECTIONEER_TUTORIAL_DISMISSED ", _active)
	_active = ""
	if _pending.is_empty():
		_update_visibility()
	else:
		_show_next()
