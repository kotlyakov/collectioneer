extends CanvasLayer

const Session = preload("res://session/order_session.gd")
const SESSION_SEED := 4524
const ITEM_COLORS := [
	Color.SLATE_GRAY, Color.ORANGE_RED, Color.OLIVE, Color.SADDLE_BROWN,
	Color.ROYAL_BLUE, Color.MAROON, Color.TEAL, Color.GOLD,
	Color.CORAL, Color.SILVER, Color.DARK_ORANGE, Color.SEA_GREEN,
]

var _orders: Array[Dictionary] = Session.generate(SESSION_SEED).orders
var _selection: ButtonGroup = ButtonGroup.new()
var _title: Label
var _manifest: VBoxContainer
var _manifest_scroll: ScrollContainer
var _panel: PanelContainer

func _ready() -> void:
	var lab := Button.new()
	lab.text = "Физика · 1000"
	lab.position = Vector2(16, 16)
	lab.custom_minimum_size.y = 48
	lab.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/physics_lab.tscn"))
	add_child(lab)
	var version := Label.new()
	version.position = Vector2(16, 68)
	version.text = str(ProjectSettings.get_setting("application/config/version")).strip_edges()
	if version.text.is_empty():
		version.text = "Разработка"
	version.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(version)
	print("COLLECTIONEER_WAREHOUSE_READY ", version.text)
	_panel = PanelContainer.new()
	add_child(_panel)
	_panel.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	_panel.offset_top = -150
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 14)
	_panel.add_child(row)

	var summary := VBoxContainer.new()
	summary.custom_minimum_size.x = 200
	row.add_child(summary)
	_title = Label.new()
	summary.add_child(_title)
	_manifest_scroll = ScrollContainer.new()
	_manifest_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_manifest_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	summary.add_child(_manifest_scroll)
	_manifest = VBoxContainer.new()
	_manifest_scroll.add_child(_manifest)

	var queue := ScrollContainer.new()
	queue.name = "OrderQueue"
	queue.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	queue.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	queue.follow_focus = true
	row.add_child(queue)
	var cards := HBoxContainer.new()
	queue.add_child(cards)
	for index in range(_orders.size()):
		var button := Button.new()
		button.text = "Ящик %d" % (index + 1)
		button.custom_minimum_size = Vector2(108, 72)
		button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		button.toggle_mode = true
		button.button_group = _selection
		button.pressed.connect(_show_order.bind(index))
		cards.add_child(button)
		var previews := HBoxContainer.new()
		previews.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(previews)
		previews.position = Vector2(8, 8)
		var required: Dictionary = _orders[index].required
		var preview_count := 0
		for item_index in Session.CATALOG.size():
			if required.has(Session.CATALOG[item_index].type):
				previews.add_child(_swatch(item_index))
				preview_count += 1
				if preview_count == 3:
					break
		if index == 0:
			button.set_pressed_no_signal(true)
	_show_order(0)

func _show_order(index: int) -> void:
	_title.text = "Ящик %d из %d" % [index + 1, _orders.size()]
	for child in _manifest.get_children():
		_manifest.remove_child(child)
		child.queue_free()
	var required: Dictionary = _orders[index].required
	for item_index in Session.CATALOG.size():
		var item: Dictionary = Session.CATALOG[item_index]
		var count: int = required.get(item.type, 0)
		if count == 0:
			continue
		var row := HBoxContainer.new()
		_manifest.add_child(row)
		row.add_child(_swatch(item_index))
		var label := Label.new()
		label.text = "%s × %d" % [item.name, count]
		row.add_child(label)
	_manifest_scroll.scroll_vertical = 0

func _swatch(item_index: int) -> ColorRect:
	var rect := ColorRect.new()
	rect.color = ITEM_COLORS[item_index]
	rect.custom_minimum_size = Vector2(12, 12)
	rect.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return rect
