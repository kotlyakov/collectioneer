extends CanvasLayer

const Session = preload("res://session/order_session.gd")
signal order_selected(order_id: int)

const SESSION_SEED := 4524
const ITEM_COLORS := [
	Color.SLATE_GRAY, Color.ORANGE_RED, Color.OLIVE, Color.SADDLE_BROWN,
	Color.ROYAL_BLUE, Color.MAROON, Color.TEAL, Color.GOLD,
	Color.CORAL, Color.SILVER, Color.DARK_ORANGE, Color.SEA_GREEN,
]

var _orders: Array[Dictionary] = Session.generate(SESSION_SEED).orders
var selected_order := 1
var fulfillment: RefCounted
var _status: Label
var _selection: ButtonGroup = ButtonGroup.new()
var _title: Label
var _manifest: VBoxContainer
var _manifest_scroll: ScrollContainer
var _panel: PanelContainer

var _pickup_marker: Label
var _marked_body: RigidBody3D
var _marker_camera: Camera3D

func mark_pickup(body: RigidBody3D, camera: Camera3D) -> void:
	if _pickup_marker == null and body == null:
		return
	if _pickup_marker == null:
		_pickup_marker = Label.new()
		_pickup_marker.text = "◆"
		_pickup_marker.add_theme_font_size_override("font_size", 18)
		_pickup_marker.add_theme_color_override("font_color", Color("#fff4b1"))
		_pickup_marker.add_theme_color_override("font_outline_color", Color("#20252b"))
		_pickup_marker.add_theme_constant_override("outline_size", 5)
		_pickup_marker.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(_pickup_marker)
	_marked_body = body
	_marker_camera = camera
	_update_pickup_marker()

func _update_pickup_marker() -> void:
	var visible_body := is_instance_valid(_marked_body) and not _marker_camera.is_position_behind(_marked_body.global_position)
	_pickup_marker.visible = visible_body
	if visible_body:
		_pickup_marker.position = _marker_camera.unproject_position(_marked_body.global_position) - Vector2(8, 28)

func _process(_delta: float) -> void:
	if _pickup_marker != null:
		_update_pickup_marker()

func _ready() -> void:
	var lab := Button.new()
	lab.text = "Физика · 1000"
	lab.position = Vector2(16, 16)
	lab.custom_minimum_size.y = 48
	lab.pressed.connect(func(): get_tree().change_scene_to_file("res://scenes/physics_lab.tscn"))
	add_child(lab)
	var play := Button.new()
	play.name = "PlayOrders"
	play.text = "Собирать заказы" if fulfillment == null else "К складу"
	play.position = Vector2(146, 16)
	play.custom_minimum_size.y = 48
	play.pressed.connect(func():
		var path := "res://scenes/packing_warehouse.tscn" if fulfillment == null else "res://scenes/warehouse.tscn"
		get_tree().change_scene_to_file(path)
	)
	add_child(play)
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
	_status = Label.new()
	_status.position = Vector2(16, 96)
	_status.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_status)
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
	var box_thumbnail := _make_box_thumbnail()
	for index in range(_orders.size()):
		var button := Button.new()
		var title := "Ящик %d" % (index + 1)
		button.tooltip_text = title
		button.custom_minimum_size = Vector2(108, 112)
		button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		button.toggle_mode = true
		button.button_group = _selection
		button.pressed.connect(_show_order.bind(index))
		cards.add_child(button)
		var thumbnail := TextureRect.new()
		thumbnail.texture = box_thumbnail
		thumbnail.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		thumbnail.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		thumbnail.mouse_filter = Control.MOUSE_FILTER_IGNORE
		thumbnail.position = Vector2(13, 3)
		thumbnail.size = Vector2(82, 65)
		button.add_child(thumbnail)
		var caption := Label.new()
		caption.text = title
		caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		caption.position.y = 68
		caption.size.x = 108
		caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(caption)
		var previews := HBoxContainer.new()
		previews.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(previews)
		previews.position = Vector2(32, 94)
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

func _make_box_thumbnail() -> Texture2D:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(128, 104)
	viewport.own_world_3d = true
	viewport.transparent_bg = true
	viewport.render_target_update_mode = SubViewport.UPDATE_ONCE
	add_child(viewport)
	var camera := Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = 1.65
	camera.position = Vector3(1.7, 1.55, 2.0)
	viewport.add_child(camera)
	camera.look_at(Vector3(0, 0.18, 0))
	camera.current = true
	_box_piece(viewport, Vector3(1.0, 0.08, 0.76), Vector3(0, 0.04, 0), Color("#8c562f"))
	_box_piece(viewport, Vector3(1.0, 0.4, 0.06), Vector3(0, 0.22, 0.35), Color("#c48549"))
	_box_piece(viewport, Vector3(1.0, 0.4, 0.06), Vector3(0, 0.22, -0.35), Color("#b7793e"))
	_box_piece(viewport, Vector3(0.06, 0.4, 0.70), Vector3(0.47, 0.22, 0), Color("#a56536"))
	_box_piece(viewport, Vector3(0.06, 0.4, 0.70), Vector3(-0.47, 0.22, 0), Color("#db9954"))
	return viewport.get_texture()

func _box_piece(parent: Node, dimensions: Vector3, point: Vector3, color: Color) -> void:
	var shape := BoxMesh.new()
	shape.size = dimensions
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.albedo_color = color
	shape.material = material
	var part := MeshInstance3D.new()
	part.mesh = shape
	part.position = point
	parent.add_child(part)

func _show_order(index: int) -> void:
	selected_order = index + 1
	refresh_manifest()
	order_selected.emit(selected_order)

func accepts_drop(screen_position: Vector2) -> bool:
	return _title.get_parent().get_global_rect().has_point(screen_position)

func show_status(message: String) -> void:
	_status.text = message

func refresh_manifest() -> void:
	var index := selected_order - 1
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
		if fulfillment == null:
			label.text = "%s × %d" % [item.name, count]
		else:
			var left: int = fulfillment.required_count(selected_order, item.type)
			label.text = "%s %d/%d" % [item.name, count - left, count]
		row.add_child(label)
	_manifest_scroll.scroll_vertical = 0

func _swatch(item_index: int) -> ColorRect:
	var rect := ColorRect.new()
	rect.color = ITEM_COLORS[item_index]
	rect.custom_minimum_size = Vector2(12, 12)
	rect.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return rect
