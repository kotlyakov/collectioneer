extends CanvasLayer

const Session = preload("res://session/order_session.gd")
signal order_selected(order_id: int)
signal carousel_positioned
signal inspection_changed(inspecting: bool)

const SESSION_SEED := 4524
const PACKING_HINT := "Перетащи вещь в открытый ящик посередине"
const INSPECTION_HINT := "Нажми «Ящики», чтобы продолжить сборку"
var _orders: Array[Dictionary] = Session.generate(SESSION_SEED).orders
var selected_order := 1
var fulfillment: RefCounted
var _status: Label
var _selection: ButtonGroup = ButtonGroup.new()
var _title: Label
var _manifest: VBoxContainer
var _manifest_scroll: ScrollContainer
var _panel: PanelContainer
var _status_panel: PanelContainer

const CARD_MIN_WIDTH := 170.0
const CARD_HEIGHT := 210.0
var _queue: ScrollContainer
var _cards: HBoxContainer
var _buttons: Dictionary[int, Button] = {}
var _card_thumbnails: Dictionary[int, TextureRect] = {}
var _card_captions: Dictionary[int, Label] = {}
var _order_manifests: Dictionary[int, VBoxContainer] = {}
var _manifest_panels: Dictionary[int, PanelContainer] = {}
var _card_width := CARD_MIN_WIDTH
var _leading: Control
var _trailing: Control
var _closed_box: Texture2D
var _open_box: Texture2D
var _open_box_viewport: SubViewport
var _packed_preview: Node3D
var _closing := false

var _carousel_finger := -1
var _carousel_start := Vector2.ZERO
var _carousel_scroll_start := 0
var _carousel_dragged := false
var _manifest_finger := -1
var _manifest_start := Vector2.ZERO
var _manifest_touch_order := 0
var _manifest_scroll_start := 0
var _manifest_vertical := false
var _rejection_panel: PanelContainer
var _rejection_tween: Tween

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		_cancel_carousel_touch()

func _cancel_carousel_touch() -> void:
	if _carousel_finger != -1:
		_center_card(selected_order)
	_carousel_finger = -1
	_manifest_finger = -1

func _input(event: InputEvent) -> void:
	if fulfillment == null or _queue == null or not _panel.visible:
		return
	if event is InputEventScreenTouch:
		if event.pressed and _manifest_finger == -1 and _carousel_finger == -1 and _queue.get_global_rect().has_point(event.position):
			for order_id: int in _manifest_panels:
				var panel := _manifest_panels[order_id]
				if not panel.get_global_rect().has_point(event.position):
					continue
				_manifest_finger = event.index
				_manifest_touch_order = order_id
				_manifest_start = event.position
				_manifest_scroll_start = (panel.get_child(0) as ScrollContainer).scroll_vertical
				_manifest_vertical = false
				get_viewport().set_input_as_handled()
				return
		if not event.pressed and event.index == _manifest_finger:
			_manifest_finger = -1
			get_viewport().set_input_as_handled()
			if not event.canceled and not _manifest_vertical and event.position.distance_to(_manifest_start) < 8.0 and _manifest_touch_order != selected_order:
				_show_order(_manifest_touch_order - 1)
			return
	if event is InputEventScreenDrag and event.index == _manifest_finger:
		var drag: Vector2 = event.position - _manifest_start
		if not _manifest_vertical and absf(drag.x) > 24.0 and absf(drag.x) > absf(drag.y) * 1.2:
			_manifest_finger = -1
			_carousel_finger = event.index
			_carousel_start = _manifest_start
			_carousel_scroll_start = _queue.scroll_horizontal
			_carousel_dragged = true
			_queue.scroll_horizontal = _carousel_scroll_start - roundi(drag.x)
		elif _manifest_panels.has(_manifest_touch_order) and (_manifest_vertical or (absf(drag.y) > 8.0 and absf(drag.y) >= absf(drag.x))):
			var scroll := _manifest_panels[_manifest_touch_order].get_child(0) as ScrollContainer
			scroll.scroll_vertical = _manifest_scroll_start - roundi(drag.y)
			if OS.is_debug_build() and not _manifest_vertical and scroll.scroll_vertical > _manifest_scroll_start:
				print("COLLECTIONEER_MANIFEST_SCROLLED ", _manifest_touch_order)
			_manifest_vertical = true
		get_viewport().set_input_as_handled()
		return
	if event is InputEventScreenTouch:
		if event.pressed and _carousel_finger == -1 and _manifest_finger == -1 and _queue.get_global_rect().has_point(event.position):
			_carousel_finger = event.index
			_carousel_start = event.position
			_carousel_scroll_start = _queue.scroll_horizontal
			_carousel_dragged = false
			get_viewport().set_input_as_handled()
		elif not event.pressed and event.index == _carousel_finger:
			_carousel_finger = -1
			get_viewport().set_input_as_handled()
			if event.canceled or _closing:
				_center_card(selected_order)
				return
			var distance: float = event.position.x - _carousel_start.x
			if absf(distance) >= 24.0:
				var direction := 1 if distance < 0.0 else -1
				var steps := maxi(1, roundi(absf(distance) / (_card_width + 10.0)))
				var orders := _buttons.keys()
				var current := orders.find(selected_order)
				var target := clampi(current + direction * steps, 0, orders.size() - 1)
				_show_order(orders[target] - 1)
				return
			if not _carousel_dragged and event.position.distance_to(_carousel_start) < 8.0:
				for order_id: int in _buttons:
					if _buttons[order_id].get_global_rect().has_point(event.position):
						_show_order(order_id - 1)
						return
			_center_card(selected_order)
	elif event is InputEventScreenDrag and event.index == _carousel_finger:
		get_viewport().set_input_as_handled()
		if event.position.distance_to(_carousel_start) >= 8.0:
			_carousel_dragged = true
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
	_carry_icon.visible = _queue.is_visible_in_tree() and _queue.get_global_rect().has_point(point)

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
		measure.name = "DebugMeasure"
		measure.text = "Замер · 10 с"
		measure.position = Vector2(16, 16)
		measure.custom_minimum_size.y = 48
		measure.pressed.connect(func(): get_parent().measure_gameplay())
		add_child(measure)
		var reduced := Button.new()
		reduced.name = "DebugReducedMeasure"
		reduced.text = "Замер 3D · 75%"
		reduced.position = Vector2(740, 16)
		reduced.custom_minimum_size.y = 48
		reduced.pressed.connect(func(): get_parent().measure_gameplay(0.75))
		add_child(reduced)
		var report_button := Button.new()
		report_button.name = "DebugReport"
		report_button.text = "Отчёт"
		report_button.position = Vector2(868, 16)
		report_button.custom_minimum_size = Vector2(76, 48)
		var report_dialog := AcceptDialog.new()
		report_dialog.title = "Отчёт о плавности"
		report_dialog.ok_button_text = "Закрыть"
		add_child(report_dialog)
		var copy_button := report_dialog.add_button("Копировать", true, "copy")
		report_dialog.custom_action.connect(func(action: StringName):
			if action != &"copy":
				return
			var report_text: String = get_parent().performance_report(true)
			if report_text.is_empty():
				return
			copy_button.disabled = true
			DisplayServer.clipboard_set(report_text)
			# Android posts the clipboard write to its UI thread.
			for attempt in range(10):
				await get_tree().create_timer(0.1).timeout
				if not report_dialog.visible:
					return
				if DisplayServer.clipboard_get() == report_text:
					copy_button.text = "Скопировано"
					copy_button.disabled = false
					print("COLLECTIONEER_PERFORMANCE_REPORT_COPIED")
					return
			copy_button.text = "Повторить"
			copy_button.disabled = false
		)
		report_button.pressed.connect(func():
			copy_button.disabled = get_parent().performance_report(true).is_empty()
			copy_button.text = "Копировать"
			report_dialog.dialog_text = get_parent().performance_report()
			report_dialog.popup_centered(Vector2i(700, 420))
			print("COLLECTIONEER_PERFORMANCE_REPORT_OPENED")
			await get_tree().process_frame
			var point := Vector2(report_dialog.position) + copy_button.get_global_rect().get_center()
			var screen_center := get_viewport().get_screen_transform() * point
			print("COLLECTIONEER_PERFORMANCE_REPORT_COPY_BUTTON ", roundi(screen_center.x), " ", roundi(screen_center.y))
		)
		add_child(report_button)
		var lab := Button.new()
		lab.name = "DebugPhysicsLab"
		lab.text = "Физика · 1000"
		lab.position = Vector2(146, 16)
		lab.custom_minimum_size.y = 48
		lab.pressed.connect(func():
			if get_parent().save_checkpoint() == OK:
				get_tree().change_scene_to_file("res://scenes/physics_lab.tscn")
		)
		add_child(lab)
	var version := Label.new()
	version.name = "BuildVersion"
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
	_panel.offset_top = -232
	_status_panel = PanelContainer.new()
	_status_panel.name = "StatusToast"
	_status_panel.anchor_left = 0.5
	_status_panel.anchor_right = 0.5
	_status_panel.offset_left = -280
	_status_panel.offset_right = 280
	_status_panel.offset_top = 78
	_status_panel.offset_bottom = 136
	_status_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var status_style := StyleBoxFlat.new()
	status_style.bg_color = Color("#28343A").darkened(0.08)
	status_style.border_color = Color("#F1BD72")
	status_style.set_border_width_all(2)
	status_style.set_corner_radius_all(12)
	status_style.set_content_margin_all(10)
	_status_panel.add_theme_stylebox_override("panel", status_style)
	add_child(_status_panel)
	_status = Label.new()
	_status.name = "StatusMessage"
	_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_status.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status.custom_minimum_size = Vector2(540, 38)
	_status.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_status.add_theme_font_size_override("font_size", 18)
	_status.add_theme_color_override("font_color", Color("#fff7e8"))
	_status.add_theme_color_override("font_outline_color", Color("#29221b"))
	_status.add_theme_constant_override("outline_size", 5)
	_status_panel.add_child(_status)
	_queue = ScrollContainer.new()
	_queue.name = "OrderQueue"
	_queue.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_queue.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_queue.offset_left = 12
	_queue.offset_right = -12
	_queue.offset_top = 8
	_queue.offset_bottom = -8
	_queue.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_queue.follow_focus = true
	_panel.add_child(_queue)
	_cards = HBoxContainer.new()
	_cards.add_theme_constant_override("separation", 10)
	_queue.add_child(_cards)
	_open_box = _make_box_thumbnail()
	if fulfillment != null:
		_closed_box = _make_box_thumbnail(true)
	_leading = Control.new()
	_cards.add_child(_leading)
	for index in range(_orders.size()):
		var order_id := index + 1
		var button := Button.new()
		button.tooltip_text = "Ящик %d" % order_id
		button.custom_minimum_size = Vector2(CARD_MIN_WIDTH, CARD_HEIGHT)
		button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		button.toggle_mode = true
		button.button_group = _selection
		if fulfillment != null:
			# The carousel handles pointer gestures, including desktop mouse-to-touch.
			button.button_mask = 0
		button.pressed.connect(_show_order.bind(index))
		_cards.add_child(button)
		_buttons[order_id] = button
		var thumbnail := TextureRect.new()
		thumbnail.texture = _open_box if fulfillment == null or index == 0 else _closed_box
		thumbnail.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		thumbnail.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		thumbnail.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(thumbnail)
		_card_thumbnails[order_id] = thumbnail
		var label_style := StyleBoxFlat.new()
		label_style.bg_color = Color("#f5e6c6")
		label_style.border_color = Color("#6e472b")
		label_style.set_border_width_all(2)
		label_style.set_corner_radius_all(4)
		label_style.content_margin_left = 7
		label_style.content_margin_right = 7
		label_style.content_margin_top = 4
		label_style.content_margin_bottom = 4
		var label_panel := PanelContainer.new()
		label_panel.name = "ShippingLabel"
		label_panel.add_theme_stylebox_override("panel", label_style)
		label_panel.mouse_filter = Control.MOUSE_FILTER_STOP
		button.add_child(label_panel)
		_manifest_panels[order_id] = label_panel
		var scroll := ScrollContainer.new()
		scroll.name = "ManifestLabel"
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		scroll.mouse_filter = Control.MOUSE_FILTER_IGNORE
		label_panel.add_child(scroll)
		var lines := VBoxContainer.new()
		lines.name = "ManifestRows"
		lines.add_theme_constant_override("separation", 0)
		lines.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		scroll.add_child(lines)
		_order_manifests[order_id] = lines
		var caption := Label.new()
		caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		caption.add_theme_font_size_override("font_size", 15)
		caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(caption)
		_card_captions[order_id] = caption
		if index == 0:
			button.set_pressed_no_signal(true)
	_trailing = Control.new()
	_cards.add_child(_trailing)
	_queue.resized.connect(_resize_carousel)
	_resize_carousel.call_deferred()
	if fulfillment != null:
		_make_zoom_controls()
	refresh_manifest()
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
	camera.position = Vector3(1.7, 1.55, 2.0) if closed else Vector3(1.3, 2.6, 1.55)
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
	else:
		_open_box_viewport = viewport
		_packed_preview = Node3D.new()
		viewport.add_child(_packed_preview)
		var light := DirectionalLight3D.new()
		light.rotation_degrees = Vector3(-55, -25, 0)
		viewport.add_child(light)
	return viewport.get_texture()

func show_packed_items(inside: Vector3, items: Array, geometry: Dictionary) -> void:
	for child in _packed_preview.get_children():
		_packed_preview.remove_child(child)
		child.queue_free()
	# Use one scale for the entire layout to preserve the items' proportions.
	var scale := minf(0.82 / inside.x, minf(0.62 / inside.z, 0.31 / inside.y))
	var origin := Vector3(-inside.x * scale * 0.5, 0.08, -inside.z * scale * 0.5)
	for item: Dictionary in items:
		var model := MeshInstance3D.new()
		model.mesh = geometry[item.type][0]
		var slot: AABB = item.slot
		model.scale = Vector3.ONE * scale
		model.position = origin + slot.get_center() * scale
		_packed_preview.add_child(model)
	_open_box_viewport.render_target_update_mode = SubViewport.UPDATE_ONCE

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
			_card_thumbnails[selected_order].texture = _closed_box
		_card_thumbnails[index + 1].texture = _open_box
	if selected_order != index + 1:
		clear_rejection()
	selected_order = index + 1
	_title = _card_captions[selected_order]
	_manifest = _order_manifests[selected_order]
	_manifest_scroll = _manifest_panels[selected_order].get_child(0) as ScrollContainer
	order_selected.emit(selected_order)
	if fulfillment != null:
		_buttons[selected_order].set_pressed_no_signal(true)
		_resize_carousel.call_deferred()
		_center_after_layout.call_deferred(selected_order)
		if OS.is_debug_build() and selected_order != 1:
			print("COLLECTIONEER_CAROUSEL_CHANGED ", selected_order)

func accepts_drop(screen_position: Vector2) -> bool:
	if fulfillment == null:
		return _title.get_parent().get_global_rect().has_point(screen_position)
	var card := _buttons.get(selected_order) as Button
	if not _queue.is_visible_in_tree() or _closing or card == null:
		return false
	var card_rect := card.get_global_rect()
	var viewport_center := get_viewport().get_visible_rect().get_center().x
	return absf(card_rect.get_center().x - viewport_center) <= 1.0 and card_rect.has_point(screen_position) and _queue.get_global_rect().has_point(screen_position)

func _carousel_center() -> float:
	return get_viewport().get_visible_rect().get_center().x - _queue.global_position.x

func _resize_carousel() -> void:
	if _trailing == null or _queue == null or _queue.size.x <= 0.0 or _buttons.is_empty():
		return
	var separation := _cards.get_theme_constant("separation")
	_card_width = maxf(CARD_MIN_WIDTH, (_queue.size.x - separation * 2.0) / 3.0)
	var remaining_orders := _buttons.keys()
	if selected_order == remaining_orders.front() or selected_order == remaining_orders.back():
		var center := _carousel_center()
		var available := minf(center, _queue.size.x - center)
		var boundary_width := (available - separation * 2.0) / 2.5
		_card_width = maxf(CARD_MIN_WIDTH, minf(_card_width, boundary_width))
	var card_height := maxf(CARD_HEIGHT, _queue.size.y - 8.0)
	for order_id: int in remaining_orders:
		var button := _buttons[order_id]
		button.custom_minimum_size = Vector2(_card_width, card_height)
		var thumbnail := _card_thumbnails[order_id]
		thumbnail.position = Vector2.ZERO
		thumbnail.size = Vector2(_card_width, card_height - 18.0)
		var panel := _manifest_panels[order_id]
		panel.position = Vector2(_card_width * 0.235, card_height * 0.42)
		panel.size = Vector2(_card_width * 0.68, card_height * 0.37)
		var caption := _card_captions[order_id]
		caption.position = Vector2(4, card_height - 25.0)
		caption.size = Vector2(_card_width - 8.0, 22.0)
	_leading.custom_minimum_size.x = maxf(0, _carousel_center() - _card_width * 0.5 - separation)
	_trailing.custom_minimum_size.x = maxf(0, _queue.size.x - _carousel_center() - _card_width * 0.5 - separation)
	_center_after_layout.call_deferred(selected_order)

func _center_after_layout(order_id: int) -> void:
	await get_tree().process_frame
	if order_id != selected_order or _closing:
		return
	_center_card(order_id)
	# ScrollContainer applies the new scroll offset during its next layout.
	await get_tree().process_frame
	if order_id == selected_order and not _closing:
		carousel_positioned.emit()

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
	refresh_manifest()
	for id: int in _buttons.keys():
		if fulfillment.remaining(id) == 0:
			var card := _buttons[id]
			_buttons.erase(id)
			_card_thumbnails.erase(id)
			_card_captions.erase(id)
			_order_manifests.erase(id)
			_manifest_panels.erase(id)
			_cards.remove_child(card)
			card.queue_free()
	if _buttons.is_empty():
		_show_completion()
	else:
		var active: int = order_id if _buttons.has(order_id) else _buttons.keys()[0]
		_show_order(active - 1)

func close_order(order_id: int) -> void:
	var card := _buttons.get(order_id) as Button
	if card == null or _closing:
		return
	_closing = true
	_card_thumbnails[order_id].texture = _closed_box
	card.disabled = true
	var tween := create_tween()
	tween.tween_interval(0.25)
	tween.tween_property(card, "modulate:a", 0.0, 0.24)
	await tween.finished
	_buttons.erase(order_id)
	_card_thumbnails.erase(order_id)
	_card_captions.erase(order_id)
	_order_manifests.erase(order_id)
	_manifest_panels.erase(order_id)
	_cards.remove_child(card)
	card.queue_free()
	_closing = false
	if _buttons.is_empty():
		_show_completion()
		return
	var next := int(_buttons.keys().back())
	for id: int in _buttons:
		if id > order_id:
			next = id
			break
	await get_tree().process_frame
	_show_order(next - 1)

func set_tutorial_visible(visible: bool) -> void:
	_status_panel.visible = not visible and not fulfillment.is_complete()

func show_status(message: String, show_when_hidden := false) -> void:
	_status.text = message
	if show_when_hidden and not _status_panel.is_visible_in_tree():
		show_rejection(message)

func _show_completion() -> void:
	if _title != null and is_instance_valid(_title) and _title.name == "Completion":
		return
	var overlay := CenterContainer.new()
	overlay.name = "Victory"
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(overlay)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(460, 254)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#26383c")
	style.border_color = Color("#efbd72")
	style.set_border_width_all(2)
	style.set_corner_radius_all(16)
	style.content_margin_top = 18
	style.content_margin_bottom = 18
	style.content_margin_left = 22
	style.content_margin_right = 22
	panel.add_theme_stylebox_override("panel", style)
	overlay.add_child(panel)
	var content := VBoxContainer.new()
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 10)
	panel.add_child(content)
	var icon := TextureRect.new()
	icon.texture = _closed_box
	icon.custom_minimum_size = Vector2(96, 72)
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	content.add_child(icon)
	var label := Label.new()
	label.name = "Completion"
	label.text = "Все ящики собраны"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", 28)
	label.add_theme_color_override("font_color", Color("#fff1cf"))
	content.add_child(label)
	var summary := Label.new()
	summary.text = "Заказы выполнены: %d из %d" % [fulfillment.completed_orders, Session.BOX_COUNT]
	summary.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	content.add_child(summary)
	var actions := HBoxContainer.new()
	actions.add_theme_constant_override("separation", 10)
	content.add_child(actions)
	var back := Button.new()
	back.name = "ReturnToRoom"
	back.text = "В комнату"
	back.custom_minimum_size.y = 46
	back.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	actions.add_child(back)
	var again := Button.new()
	again.name = "PlayAgain"
	again.text = "Играть снова"
	again.custom_minimum_size.y = 46
	again.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	actions.add_child(again)
	var victory_summary := summary.text
	back.pressed.connect(func():
		if back.text == "Отмена":
			label.text = "Все ящики собраны"
			summary.text = victory_summary
			back.text = "В комнату"
			again.text = "Играть снова"
			if OS.is_debug_build():
				print("COLLECTIONEER_RESTART_CANCELLED")
			return
		overlay.hide()
		if OS.is_debug_build():
			print("COLLECTIONEER_VICTORY_DISMISSED")
	)
	again.pressed.connect(func():
		if back.text != "Отмена":
			label.text = "Начать заново?"
			summary.text = "Результат текущей игры будет удалён."
			back.text = "Отмена"
			again.text = "Начать заново"
			back.grab_focus()
			if OS.is_debug_build():
				print("COLLECTIONEER_RESTART_CONFIRMATION")
			return
		var error: Error = get_parent().restart_completed_session()
		if error != OK:
			summary.text = "Не удалось начать заново. Попробуй ещё раз."
	)
	_title = label
	_status_panel.hide()
	_manifest = null
	_manifest_scroll = null
	if OS.is_debug_build():
		print("COLLECTIONEER_VICTORY_READY")

func clear_rejection() -> void:
	if _rejection_tween != null and _rejection_tween.is_valid():
		_rejection_tween.kill()
	if _rejection_panel != null:
		_rejection_panel.hide()

func show_rejection(message: String) -> void:
	clear_rejection()
	if _rejection_panel == null:
		var style := StyleBoxFlat.new()
		style.bg_color = Color("#29221ef2")
		style.border_color = Color("#f1bd72")
		style.set_border_width_all(3)
		style.set_corner_radius_all(16)
		style.shadow_color = Color("#00000099")
		style.shadow_size = 12
		style.content_margin_left = 22
		style.content_margin_right = 22
		style.content_margin_top = 14
		style.content_margin_bottom = 14
		_rejection_panel = PanelContainer.new()
		_rejection_panel.add_theme_stylebox_override("panel", style)
		_rejection_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
		_rejection_panel.offset_left = -230
		_rejection_panel.offset_top = -54
		_rejection_panel.offset_right = 230
		_rejection_panel.offset_bottom = 54
		_rejection_panel.pivot_offset = Vector2(230, 54)
		_rejection_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var label := Label.new()
		label.name = "Message"
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		label.add_theme_font_size_override("font_size", 23)
		label.add_theme_color_override("font_color", Color("#fff6df"))
		label.add_theme_color_override("font_outline_color", Color("#100d0b"))
		label.add_theme_constant_override("outline_size", 4)
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_rejection_panel.add_child(label)
		add_child(_rejection_panel)
	var message_label := _rejection_panel.get_node("Message") as Label
	message_label.text = message
	_rejection_panel.modulate.a = 0.0
	_rejection_panel.scale = Vector2(0.9, 0.9)
	_rejection_panel.show()
	_rejection_tween = create_tween().set_parallel(true)
	_rejection_tween.tween_property(_rejection_panel, "modulate:a", 1.0, 0.12)
	_rejection_tween.tween_property(_rejection_panel, "scale", Vector2.ONE, 0.16).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	_rejection_tween.chain().tween_interval(2.2)
	_rejection_tween.chain().tween_property(_rejection_panel, "modulate:a", 0.0, 0.45)
	_rejection_tween.finished.connect(_rejection_panel.hide)

func _make_zoom_controls() -> void:
	var controls := HBoxContainer.new()
	controls.name = "ZoomControls"
	controls.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	controls.add_theme_constant_override("separation", 8)
	add_child(controls)
	for data in [["−", 1.35], ["+", 0.74]]:
		var button := Button.new()
		button.text = data[0]
		button.tooltip_text = "Приблизить" if data[0] == "+" else "Отдалить"
		button.custom_minimum_size = Vector2(48, 48)
		button.add_theme_font_size_override("font_size", 26)
		button.pressed.connect(func(): get_parent().zoom_by(data[1]))
		controls.add_child(button)

	var inspect := Button.new()
	inspect.name = "InspectRoom"
	inspect.text = "Осмотр"
	inspect.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	add_child(inspect)
	inspect.pressed.connect(func():
		_cancel_carousel_touch()
		_panel.visible = not _panel.visible
		var toast_anchor := 0.0 if _panel.visible else 1.0
		_status_panel.anchor_top = toast_anchor
		_status_panel.anchor_bottom = toast_anchor
		_status_panel.offset_top = 78 if _panel.visible else -72
		_status_panel.offset_bottom = 136 if _panel.visible else -14
		inspect.text = "Осмотр" if _panel.visible else "Ящики"
		if _status.text in [PACKING_HINT, INSPECTION_HINT]:
			_status.text = PACKING_HINT if _panel.visible else INSPECTION_HINT
		inspection_changed.emit(not _panel.visible)
	)
	get_viewport().size_changed.connect(_update_inspect_layout.bind(controls, inspect))
	_update_inspect_layout(controls, inspect)

func _update_inspect_layout(controls: Control, inspect: Control) -> void:
	var viewport := get_viewport()
	var visible_rect := viewport.get_visible_rect()
	var safe_rect := visible_rect
	var has_cutout := OS.has_feature("android") and not DisplayServer.get_display_cutouts().is_empty()
	if has_cutout:
		var physical_safe_rect := Rect2(DisplayServer.get_display_safe_area())
		safe_rect = viewport.get_screen_transform().affine_inverse() * physical_safe_rect
	_place_inspect_controls(controls, inspect, visible_rect, safe_rect)
	if OS.is_debug_build() and OS.has_feature("android"):
		_log_inspect_safe_area.call_deferred(controls, inspect, safe_rect)

func _log_inspect_safe_area(controls: Control, inspect: Control, safe_rect: Rect2) -> void:
	var safe := safe_rect.encloses(controls.get_global_rect()) and safe_rect.encloses(inspect.get_global_rect())
	var center := get_viewport().get_screen_transform() * inspect.get_global_rect().get_center()
	print("COLLECTIONEER_INSPECT_SAFE ", int(safe), " ", roundi(center.x), " ", roundi(center.y))

func _place_inspect_controls(controls: Control, inspect: Control, visible_rect: Rect2, safe_rect: Rect2) -> void:
	var safe := visible_rect.intersection(safe_rect)
	if not safe.has_area():
		safe = visible_rect
	var inset_right := visible_rect.end.x - safe.end.x
	var inset_top := safe.position.y - visible_rect.position.y
	controls.offset_left = -118 - inset_right
	controls.offset_top = 76 + inset_top
	controls.offset_right = -16 - inset_right
	controls.offset_bottom = 128 + inset_top
	inspect.offset_left = -137 - inset_right
	inspect.offset_top = 136 + inset_top
	inspect.offset_right = -16 - inset_right
	inspect.offset_bottom = 184 + inset_top

func refresh_manifest(order_id := 0) -> void:
	if order_id == 0:
		for id: int in _buttons:
			refresh_manifest(id)
		return
	var rows := _order_manifests[order_id]
	var required: Dictionary = _orders[order_id - 1].required
	if rows.get_child_count() == 0:
		for item: Dictionary in Session.CATALOG:
			if not required.has(item.type):
				continue
			var label := Label.new()
			label.set_meta("item_type", item.type)
			label.set_meta("item_name", item.name)
			label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			label.mouse_filter = Control.MOUSE_FILTER_IGNORE
			label.add_theme_font_size_override("font_size", 14)
			label.add_theme_color_override("font_color", Color("#33251a"))
			rows.add_child(label)
		_card_captions[order_id].text = "Ящик %d из %d" % [order_id, _orders.size()]
	for label: Label in rows.get_children():
		var type: String = label.get_meta("item_type")
		var item_name: String = label.get_meta("item_name")
		var count: int = required[type]
		if fulfillment == null:
			label.text = "%s × %d" % [item_name, count]
		else:
			var left: int = fulfillment.required_count(order_id, type)
			label.text = "%s %d/%d" % [item_name, count - left, count]
			if OS.is_debug_build() and order_id == selected_order and count > left:
				print("COLLECTIONEER_MANIFEST_ROW ", order_id, " ", type, " ", label.text)

static func realistic_item_color(type: String, index: int) -> Color:
	var key := type.to_lower()
	var palette: Array[Color]
	if _has_any(key, ["food", "apple", "pear", "banana", "lemon", "carrot", "bread", "dough", "cake", "pastry", "fruit", "vegetable", "mushroom", "coffee", "tea", "wine", "milk", "cheese", "soup", "tomato", "grape", "berry", "potato", "biscuit", "baking"]):
		palette = [Color("#a94735"), Color("#d59b48"), Color("#78934c"), Color("#e1bd63"), Color("#7d5140"), Color("#b76f58")]
	elif _has_any(key, ["plant", "seed", "leaf", "tree", "flower", "garden", "bonsai", "pine", "cattail", "lavender", "tulip", "sunflower", "acorn", "maple", "fern", "reed", "moss", "sprout"]):
		palette = [Color("#58784b"), Color("#798c58"), Color("#93805a"), Color("#7d6a53"), Color("#6a805e")]
	elif _has_any(key, ["wood", "timber", "book", "archive", "paper", "post", "parcel", "cardboard", "board", "shelf", "desk", "envelope", "letter", "card", "pencil", "clipboard", "folder"]):
		palette = [Color("#b49a72"), Color("#876446"), Color("#d2c19e"), Color("#705647"), Color("#9b7952")]
	elif _has_any(key, ["sock", "shirt", "clothing", "garment", "jacket", "scarf", "tie", "fabric", "cloth", "yarn", "knit", "textile", "dress", "robe", "blanket", "purse", "backpack", "sail", "shoe", "mittens", "hoodie", "jeans"]):
		palette = [Color("#526a82"), Color("#6f6658"), Color("#8c5a51"), Color("#9a8b70"), Color("#55685e"), Color("#d0c4aa")]
	elif _has_any(key, ["glass", "bottle", "lens", "crystal", "aquarium", "vase", "jar", "mirror", "window", "spectacle", "eyeglass"]):
		palette = [Color("#8eabb0"), Color("#bac9c1"), Color("#7f9a92"), Color("#a6b5c3")]
	elif _has_any(key, ["ceramic", "porcelain", "clay", "pottery", "mug", "cup", "plate", "bowl", "tile", "sink", "toilet"]):
		palette = [Color("#d2c8b7"), Color("#9e7d63"), Color("#78868a"), Color("#c5b08c")]
	elif _has_any(key, ["steel", "metal", "iron", "brass", "copper", "screw", "wrench", "plier", "clamp", "saw", "tool", "bike", "wheel", "key", "spoon", "fork", "knife", "solder", "measuring", "tripod", "hinge", "wire", "hardware", "lock", "chain", "chrome", "bolt", "drill"]):
		palette = [Color("#92999a"), Color("#6e777b"), Color("#b2b1a7"), Color("#7a7064")]
		if _has_any(key, ["brass", "gold", "copper"]):
			palette = [Color("#a77b45"), Color("#bf985c"), Color("#8d633d")]
	elif _has_any(key, ["toy", "plastic", "electronics", "computer", "mouse", "remote", "keyboard", "router", "phone", "circuit", "robot", "gadget", "gamepad"]):
		palette = [Color("#657d8a"), Color("#82909a"), Color("#8c7869"), Color("#617461"), Color("#9b7955")]
	else:
		palette = [Color("#626c70"), Color("#71766d"), Color("#8d7b65"), Color("#526577"), Color("#82706b"), Color("#9a8c77")]
	var choice := posmod(hash(key) + index, palette.size())
	return palette[choice]

static func _has_any(value: String, parts: Array[String]) -> bool:
	for part in parts:
		if value.contains(part):
			return true
	return false

