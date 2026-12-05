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

const CARD_WIDTH := 150.0
var _queue: ScrollContainer
var _cards: HBoxContainer
var _buttons: Dictionary[int, Button] = {}
var _leading: Control
var _trailing: Control
var _closed_box: Texture2D
var _open_box: Texture2D
var _closing := false

var _carousel_finger := -1
var _carousel_start := Vector2.ZERO
var _carousel_scroll_start := 0

func _input(event: InputEvent) -> void:
	if fulfillment == null or _queue == null:
		return
	if event is InputEventScreenTouch:
		if event.pressed and _carousel_finger == -1 and _queue.get_global_rect().has_point(event.position):
			_carousel_finger = event.index
			_carousel_start = event.position
			_carousel_scroll_start = _queue.scroll_horizontal
			get_viewport().set_input_as_handled()
		elif not event.pressed and event.index == _carousel_finger:
			_carousel_finger = -1
			get_viewport().set_input_as_handled()
			if event.canceled or _closing:
				_center_card(selected_order)
				return
			var distance: float = event.position.x - _carousel_start.x
			if absf(distance) >= 24.0:
				_queue.scroll_horizontal = _carousel_scroll_start - roundi(distance)
				_snap_to_center()
			else:
				for order_id: int in _buttons:
					if _buttons[order_id].get_global_rect().has_point(event.position):
						_show_order(order_id - 1)
						break
	elif event is InputEventScreenDrag and event.index == _carousel_finger:
		get_viewport().set_input_as_handled()
		if not _closing:
			_queue.scroll_horizontal = _carousel_scroll_start - roundi(event.position.x - _carousel_start.x)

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

var _carry_view: SubViewport
var _carry_icon: TextureRect
var _carry_mesh: MeshInstance3D
var _carry_camera: Camera3D
var _carry_tween: Tween

func begin_carry(mesh: Mesh) -> void:
	if _carry_view == null:
		_carry_view = SubViewport.new()
		_carry_view.size = Vector2i(128, 128)
		_carry_view.own_world_3d = true
		_carry_view.transparent_bg = true
		add_child(_carry_view)
		_carry_camera = Camera3D.new()
		_carry_camera.projection = Camera3D.PROJECTION_ORTHOGONAL
		_carry_camera.position = Vector3(1, 0.9, 1)
		_carry_view.add_child(_carry_camera)
		_carry_camera.look_at(Vector3.ZERO)
		_carry_camera.current = true
		var light := DirectionalLight3D.new()
		light.rotation_degrees = Vector3(-60, -35, 0)
		_carry_view.add_child(light)
		_carry_mesh = MeshInstance3D.new()
		_carry_view.add_child(_carry_mesh)
		_carry_icon = TextureRect.new()
		_carry_icon.texture = _carry_view.get_texture()
		_carry_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		_carry_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_carry_icon.size = Vector2(76, 76)
		_carry_icon.pivot_offset = Vector2(38, 38)
		_carry_icon.z_index = 10
		add_child(_carry_icon)
	if _carry_tween != null:
		_carry_tween.kill()
	_carry_mesh.mesh = mesh
	_carry_camera.size = maxf(mesh.get_aabb().size.length() * 1.28, 0.06)
	_carry_view.render_target_update_mode = SubViewport.UPDATE_ONCE
	_carry_icon.scale = Vector2.ONE
	_carry_icon.hide()

func follow_carry(point: Vector2) -> void:
	if _carry_icon == null:
		return
	_carry_icon.position = point - Vector2(38, 68)
	_carry_icon.visible = _queue.get_global_rect().has_point(point)

func cancel_carry() -> void:
	if _carry_icon != null and (_carry_tween == null or not _carry_tween.is_running()):
		_carry_icon.hide()

func finish_carry(point: Vector2) -> void:
	if _carry_icon == null:
		return
	var card := _buttons.get(selected_order) as Button
	if card == null:
		return
	follow_carry(point)
	_carry_icon.show()
	_carry_tween = create_tween().set_parallel(true)
	_carry_tween.tween_property(_carry_icon, "position", card.get_global_rect().get_center() - Vector2(38, 52), 0.18)
	_carry_tween.tween_property(_carry_icon, "scale", Vector2(0.08, 0.08), 0.18)
	_carry_tween.finished.connect(_carry_icon.hide)

func _ready() -> void:
	if fulfillment != null and OS.is_debug_build():
		var measure := Button.new()
		measure.text = "Замер · 10 с"
		measure.position = Vector2(16, 16)
		measure.custom_minimum_size.y = 48
		measure.pressed.connect(func(): get_parent().measure_gameplay())
		add_child(measure)
		var reduced := Button.new()
		reduced.text = "Замер 3D · 75%"
		reduced.position = Vector2(740, 16)
		reduced.custom_minimum_size.y = 48
		reduced.pressed.connect(func(): get_parent().measure_gameplay(0.75))
		add_child(reduced)
		var lab := Button.new()
		lab.text = "Физика · 1000"
		lab.position = Vector2(146, 16)
		lab.custom_minimum_size.y = 48
		lab.pressed.connect(func():
			if get_parent().save_checkpoint() == OK:
				get_tree().change_scene_to_file("res://scenes/physics_lab.tscn")
		)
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
	_panel.offset_top = -177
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
	_manifest.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_manifest_scroll.add_child(_manifest)

	_queue = ScrollContainer.new()
	var queue := _queue
	queue.name = "OrderQueue"
	queue.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	queue.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	queue.follow_focus = true
	row.add_child(queue)
	var cards := HBoxContainer.new()
	_cards = cards
	queue.add_child(cards)
	_open_box = _make_box_thumbnail()
	if fulfillment != null:
		_closed_box = _make_box_thumbnail(true)
		_leading = Control.new()
		cards.add_child(_leading)
		queue.resized.connect(_resize_carousel)

	for index in range(_orders.size()):
		var button := Button.new()
		var title := "Ящик %d" % (index + 1)
		button.tooltip_text = title
		button.custom_minimum_size = Vector2(CARD_WIDTH, 140)
		button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		button.toggle_mode = true
		button.button_group = _selection
		button.pressed.connect(_show_order.bind(index))
		cards.add_child(button)
		_buttons[index + 1] = button
		var thumbnail := TextureRect.new()
		thumbnail.texture = _open_box if fulfillment == null or index == 0 else _closed_box
		thumbnail.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		thumbnail.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		thumbnail.mouse_filter = Control.MOUSE_FILTER_IGNORE
		thumbnail.position = Vector2(15, 2)
		thumbnail.size = Vector2(120, 94)
		button.add_child(thumbnail)
		var caption := Label.new()
		caption.text = title
		caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		caption.position.y = 97
		caption.size.x = CARD_WIDTH
		caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(caption)
		var previews := HBoxContainer.new()
		previews.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(previews)
		previews.position = Vector2(53, 121)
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
	if fulfillment != null:
		_trailing = Control.new()
		cards.add_child(_trailing)
		_resize_carousel.call_deferred()
	_show_order(0)

var _item_icons: Dictionary[String, AtlasTexture] = {}

func set_item_thumbnails(geometry: Dictionary) -> void:
	var columns := ceili(sqrt(float(Session.CATALOG.size())))
	const PIXELS := 48
	var rows := ceili(float(Session.CATALOG.size()) / columns)
	var viewport := SubViewport.new()
	viewport.size = Vector2i(columns * PIXELS, rows * PIXELS)
	viewport.own_world_3d = true
	viewport.transparent_bg = true
	viewport.render_target_update_mode = SubViewport.UPDATE_ONCE
	add_child(viewport)
	var preview := Camera3D.new()
	preview.projection = Camera3D.PROJECTION_ORTHOGONAL
	preview.size = float(rows)
	preview.position.z = 8.0
	viewport.add_child(preview)
	preview.current = true
	var light := DirectionalLight3D.new()
	light.rotation_degrees = Vector3(-42, -24, 0)
	viewport.add_child(light)
	var sheet := viewport.get_texture()
	for index in Session.CATALOG.size():
		var entry: Dictionary = Session.CATALOG[index]
		var column := index % columns
		var row := floori(float(index) / columns)
		var model := MeshInstance3D.new()
		model.mesh = geometry[entry.type][0]
		model.position = Vector3(column - (columns - 1) * 0.5, (rows - 1) * 0.5 - row, 0)
		model.rotation_degrees = Vector3(-29, 27, -16)
		model.scale = Vector3.ONE * (0.81 / entry.size_m.length())
		viewport.add_child(model)
		var icon := AtlasTexture.new()
		icon.atlas = sheet
		icon.region = Rect2(column * PIXELS, row * PIXELS, PIXELS, PIXELS)
		icon.filter_clip = true
		_item_icons[entry.type] = icon

func _make_box_thumbnail(closed := false) -> Texture2D:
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
	if closed:
		_box_piece(viewport, Vector3(1.02, 0.06, 0.78), Vector3(0, 0.44, 0), Color("#e5ad68"))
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
	if _closing or not _buttons.has(index + 1):
		return
	if fulfillment != null:
		var old := _buttons.get(selected_order) as Button
		if old != null:
			(old.get_child(0) as TextureRect).texture = _closed_box
		(_buttons[index + 1].get_child(0) as TextureRect).texture = _open_box
	selected_order = index + 1
	refresh_manifest()
	order_selected.emit(selected_order)
	if fulfillment != null:
		_buttons[selected_order].set_pressed_no_signal(true)
		_center_card.call_deferred(selected_order)
		if OS.is_debug_build() and selected_order != 1:
			print("COLLECTIONEER_CAROUSEL_CHANGED ", selected_order)

func accepts_drop(screen_position: Vector2) -> bool:
	if fulfillment == null:
		return _title.get_parent().get_global_rect().has_point(screen_position)
	var card := _buttons.get(selected_order) as Button
	return not _closing and card != null and card.get_global_rect().has_point(screen_position) and _queue.get_global_rect().has_point(screen_position)

func _carousel_center() -> float:
	return get_viewport().get_visible_rect().get_center().x - _queue.global_position.x

func _resize_carousel() -> void:
	if _trailing == null:
		return
	var separation := _cards.get_theme_constant("separation")
	_leading.custom_minimum_size.x = maxf(0, _carousel_center() - CARD_WIDTH * 0.5 - separation)
	_trailing.custom_minimum_size.x = maxf(0, _queue.size.x - _carousel_center() - CARD_WIDTH * 0.5 - separation)
	_center_card.call_deferred(selected_order)

func _center_card(order_id: int) -> void:
	if order_id != selected_order or _closing:
		return
	var card := _buttons.get(order_id) as Button
	if card != null:
		_queue.scroll_horizontal = roundi(card.position.x + card.size.x * 0.5 - _carousel_center())

func _snap_to_center() -> void:
	if _closing or _buttons.is_empty():
		return
	var center := _carousel_center() + _queue.scroll_horizontal
	var nearest := selected_order
	var distance := INF
	for order_id: int in _buttons:
		var card := _buttons[order_id]
		var delta := absf(card.position.x + card.size.x * 0.5 - center)
		if delta < distance:
			nearest = order_id
			distance = delta
	_show_order(nearest - 1)

func restore_selection(order_id: int) -> void:
	for id: int in _buttons.keys():
		if fulfillment.remaining(id) == 0:
			var card := _buttons[id]
			_buttons.erase(id)
			_cards.remove_child(card)
			card.queue_free()
	if _buttons.is_empty():
		_title.text = "Все ящики собраны"
		for row in _manifest.get_children():
			row.queue_free()
	else:
		var active: int = order_id if _buttons.has(order_id) else _buttons.keys()[0]
		_show_order(active - 1)

func close_order(order_id: int) -> void:
	var card := _buttons.get(order_id) as Button
	if card == null or _closing:
		return
	_closing = true
	var icon := card.get_child(0) as TextureRect
	icon.texture = _closed_box
	card.disabled = true
	var tween := create_tween()
	tween.tween_interval(0.25)
	tween.tween_property(card, "modulate:a", 0.0, 0.24)
	await tween.finished
	_buttons.erase(order_id)
	_cards.remove_child(card)
	card.queue_free()
	_closing = false
	if _buttons.is_empty():
		_title.text = "Все ящики собраны"
		for row in _manifest.get_children():
			row.queue_free()
		return
	var next := int(_buttons.keys().back())
	for id: int in _buttons:
		if id > order_id:
			next = id
			break
	await get_tree().process_frame
	_show_order(next - 1)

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
		if _item_icons.has(item.type):
			var icon := TextureRect.new()
			icon.texture = _item_icons[item.type]
			icon.custom_minimum_size = Vector2(26, 26)
			icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
			row.add_child(icon)
		else:
			row.add_child(_swatch(item_index))
		var label := Label.new()
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if fulfillment == null:
			label.text = "%s × %d" % [item.name, count]
		else:
			var left: int = fulfillment.required_count(selected_order, item.type)
			label.text = "%s %d/%d" % [item.name, count - left, count]
		row.add_child(label)
	_manifest_scroll.scroll_vertical = 0

func _swatch(item_index: int) -> ColorRect:
	var rect := ColorRect.new()
	rect.color = Session.CATALOG[item_index].get("color", item_color(item_index))
	rect.custom_minimum_size = Vector2(12, 12)
	rect.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return rect

static func item_color(index: int) -> Color:
	if index < ITEM_COLORS.size():
		return ITEM_COLORS[index]
	return Color.from_hsv(fposmod(index * 0.618034, 1.0), 0.65, 0.88)
