extends SceneTree

const Session = preload("res://session/order_session.gd")
const Fulfillment = preload("res://session/order_fulfillment.gd")

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	root.size = Vector2i(960, 540)
	var scene := load("res://scenes/warehouse.tscn") as PackedScene
	var warehouse := scene.instantiate()
	warehouse.get_node("OrderDock").fulfillment = Fulfillment.new(Session.generate(4524))
	root.add_child(warehouse)
	await process_frame
	await process_frame
	var dock := warehouse.get_node("OrderDock")
	var toast := dock.get_node("StatusToast") as Control
	for node_name in ["DebugMeasure", "DebugPhysicsLab", "DebugReducedMeasure", "BuildVersion"]:
		var control := dock.get_node(node_name) as Control
		if toast.get_global_rect().intersects(control.get_global_rect()):
			push_error("Status toast must not overlap build diagnostics or version labels")
			quit(1)
			return
	dock.show_rejection("Эта вещь не нужна")
	var rejection: PanelContainer = dock._rejection_panel
	var animation: Tween = dock._rejection_tween
	animation.pause()
	animation.custom_step(1.0)
	if not rejection.visible or rejection.modulate.a < 0.99:
		push_error("A rejection must be fully readable after one second")
		quit(1)
		return
	animation.custom_step(1.55)
	if rejection.modulate.a <= 0.0 or rejection.modulate.a >= 1.0:
		push_error("A held rejection must dissolve gradually")
		quit(1)
		return
	animation.custom_step(0.5)
	if rejection.visible:
		push_error("The rejection must hide after the dissolve")
		quit(1)
		return
	var queue := dock.find_child("OrderQueue", true, false) as ScrollContainer
	var cards: HBoxContainer = dock._cards as HBoxContainer
	if dock._buttons.size() != 100 or dock._title.text != "Ящик 1 из 100":
		push_error("Expected 100 boxes with the first selected")
		quit(1)
		return
	var first_thumb := dock._card_thumbnails[1] as TextureRect
	var second_thumb := dock._card_thumbnails[2] as TextureRect
	var last_thumb := dock._card_thumbnails[100] as TextureRect
	if first_thumb == null or second_thumb == null or last_thumb == null or first_thumb.texture == second_thumb.texture or second_thumb.texture != last_thumb.texture or not first_thumb.texture is ViewportTexture or not second_thumb.texture is ViewportTexture:
		push_error("Order cards must reuse the open and closed 3D box thumbnails")
		quit(1)
		return
	var visible_count := 0
	for order_id: int in dock._buttons:
		if queue.get_global_rect().intersects(dock._buttons[order_id].get_global_rect()):
			visible_count += 1
		if dock._buttons[order_id].find_child("ShippingLabel", true, false) == null:
			push_error("Every crate must carry its own readable shipping label")
			quit(1)
			return
	if visible_count != 3:
		push_error("Exactly three enlarged crates must fit in the bottom carousel")
		quit(1)
		return
	var first_card := dock._buttons[1] as Button
	var padding_start := Vector2(120, first_card.get_global_rect().get_center().y)
	var padding_touch := InputEventScreenTouch.new()
	padding_touch.position = padding_start
	padding_touch.pressed = true
	root.push_input(padding_touch)
	var padding_drag := InputEventScreenDrag.new()
	padding_drag.position = padding_start - Vector2(15, 0)
	root.push_input(padding_drag)
	if not queue.get_global_rect().has_point(padding_start) or first_card.get_global_rect().has_point(padding_start) or queue.scroll_horizontal != 15:
		push_error("Short swipe fixture must move the first crate from empty padding")
		quit(1)
		return
	var padding_release := InputEventScreenTouch.new()
	padding_release.position = padding_drag.position
	root.push_input(padding_release)
	await process_frame
	if dock.selected_order != 1 or not dock.accepts_drop(first_card.get_global_rect().get_center()):
		push_error("A short swipe released over padding must center the active crate and allow delivery")
		quit(1)
		return
	var neighbor := dock._buttons[2] as Button
	var neighbor_rect := neighbor.get_global_rect()
	var vertical_start := Vector2(neighbor_rect.get_center().x, neighbor_rect.position.y + 55.0)
	var vertical_end := vertical_start + Vector2(0, 48)
	if not neighbor_rect.has_point(vertical_start) or not neighbor_rect.has_point(vertical_end) or dock._manifest_panels[2].get_global_rect().has_point(vertical_start):
		push_error("Vertical gesture fixture must start over a neighboring crate outside its label")
		quit(1)
		return
	padding_touch.position = vertical_start
	padding_drag.position = vertical_end
	# A touch release can report a position close to the start after a drag.
	padding_release.position = vertical_start
	root.push_input(padding_touch)
	root.push_input(padding_drag)
	root.push_input(padding_release)
	await process_frame
	if dock.selected_order != 1 or not dock.accepts_drop(first_card.get_global_rect().get_center()):
		push_error("A vertical drag over a neighboring crate must keep the active order")
		quit(1)
		return
	# Exercise the GUI mouse path as well. Godot 4.7 handles touch-emulated
	# mouse clicks in BaseButton even when the screen gesture is handled.
	var mouse_press := InputEventMouseButton.new()
	mouse_press.button_index = MOUSE_BUTTON_LEFT
	mouse_press.button_mask = MOUSE_BUTTON_MASK_LEFT
	mouse_press.pressed = true
	mouse_press.position = vertical_start
	mouse_press.global_position = vertical_start
	root.push_input(mouse_press, true)
	var mouse_drag := InputEventMouseMotion.new()
	mouse_drag.button_mask = MOUSE_BUTTON_MASK_LEFT
	mouse_drag.position = vertical_end
	mouse_drag.global_position = vertical_end
	mouse_drag.relative = vertical_end - vertical_start
	root.push_input(mouse_drag, true)
	var mouse_release := mouse_press.duplicate() as InputEventMouseButton
	mouse_release.pressed = false
	mouse_release.button_mask = 0
	mouse_release.position = vertical_end
	mouse_release.global_position = vertical_end
	root.push_input(mouse_release, true)
	if dock.selected_order != 1:
		push_error("Button mouse input must not bypass the carousel gesture")
		quit(1)
		return
	root.push_input(padding_touch)
	root.push_input(padding_release)
	if dock.selected_order != 2:
		push_error("An actual tap on a neighboring crate must still select it")
		quit(1)
		return
	first_card.pressed.emit()
	for frame in range(3):
		await process_frame
	queue.scroll_horizontal = int(queue.get_h_scroll_bar().max_value)
	await process_frame
	if queue.scroll_horizontal <= 0:
		push_error("Crate carousel must scroll independently")
		quit(1)
		return
	var expected: Dictionary = dock._orders[99].required
	var last := dock._buttons[100] as Button
	dock.show_rejection("Эта вещь не нужна\nв ящике №1")
	animation = dock._rejection_tween
	animation.pause()
	animation.custom_step(0.2)
	first_card.pressed.emit()
	if not rejection.visible or not animation.is_valid():
		push_error("Selecting the same crate must keep its rejection warning")
		quit(1)
		return
	last.button_pressed = true
	last.pressed.emit()
	if rejection.visible or animation.is_valid():
		push_error("Selecting a different crate must dismiss the previous crate's rejection")
		quit(1)
		return
	await process_frame
	await process_frame
	if dock._title.text != "Ящик 100 из 100" or dock._manifest.get_child_count() != expected.size():
		push_error("Last order must show its complete generated manifest")
		quit(1)
		return
	var visible_rows := {}
	for row in dock._manifest.get_children():
		var label := row as Label
		visible_rows[label.text] = true
	var catalog: Array = dock.Session.CATALOG
	for item: Dictionary in catalog:
		if expected.has(item.type) and not visible_rows.has("%s 0/%d" % [item.name, expected[item.type]]):
			push_error("Manifest row must match the generated item type and quantity")
			quit(1)
			return
	var label_scroll := dock._manifest_scroll as ScrollContainer
	var label_center := label_scroll.get_global_rect().get_center()
	var carousel_before := queue.scroll_horizontal
	var touch := InputEventScreenTouch.new()
	touch.position = label_center
	touch.pressed = true
	root.push_input(touch)
	var drag := InputEventScreenDrag.new()
	drag.position = label_center - Vector2(0, 58)
	root.push_input(drag)
	var release := InputEventScreenTouch.new()
	release.position = drag.position
	root.push_input(release)
	if label_scroll.scroll_vertical <= 0 or queue.scroll_horizontal != carousel_before or dock.selected_order != 100:
		push_error("A vertical drag must scroll the manifest without moving the carousel")
		quit(1)
		return
	var first_row := dock._manifest.get_child(0) as Label
	var scroll_before := label_scroll.scroll_vertical
	var other_manifest: VBoxContainer = dock._order_manifests[1]
	var other_row := other_manifest.get_child(0)
	dock.refresh_manifest(100)
	await process_frame
	if first_row != dock._manifest.get_child(0) or other_row != other_manifest.get_child(0) or scroll_before != label_scroll.scroll_vertical:
		push_error("Manifest refresh must preserve row nodes and the current scroll position")
		quit(1)
		return
	var inspect := dock.get_node("InspectRoom") as Button
	var drop_point: Vector2 = last.get_global_rect().get_center()
	dock.begin_carry(BoxMesh.new())
	dock.follow_carry(drop_point)
	if not dock._carry_icon.is_visible_in_tree():
		push_error("Carrying over a visible crate must show its preview")
		quit(1)
		return
	inspect.pressed.emit()
	dock.follow_carry(drop_point)
	if dock._carry_icon.is_visible_in_tree():
		push_error("Carrying in inspection must not show a preview over the hidden carousel")
		quit(1)
		return
	if queue.is_visible_in_tree() or dock.accepts_drop(drop_point) or toast.get_global_rect().position.y < 460:
		push_error("Inspection must hide the carousel and prevent hidden drops")
		quit(1)
		return
	inspect.pressed.emit()
	dock.follow_carry(drop_point)
	if not queue.is_visible_in_tree() or not dock._carry_icon.is_visible_in_tree() or dock.selected_order != 100 or toast.get_global_rect().position.y != 78:
		push_error("Leaving inspection must restore the selected order")
		quit(1)
		return
	root.size = Vector2i(1170, 540)
	var middle := dock._buttons[50] as Button
	middle.pressed.emit()
	for frame in range(5):
		await process_frame
	if queue.get_global_rect().size.x < 1100.0:
		push_error("A wide landscape screen must extend the playable carousel")
		quit(1)
		return
	for order_id in [49, 50, 51]:
		var label_panel: Control = dock._manifest_panels[order_id]
		if not queue.get_global_rect().encloses(label_panel.get_global_rect()) or label_panel.size.x < 150.0:
			push_error("The three middle-order manifests must fit on a wide screen")
			quit(1)
			return
	var centered_scroll := queue.scroll_horizontal
	var interrupted_start: Vector2 = dock._manifest_panels[50].get_global_rect().get_center()
	touch.position = interrupted_start
	root.push_input(touch)
	drag.position = interrupted_start - Vector2(180, 0)
	root.push_input(drag)
	if queue.scroll_horizontal <= centered_scroll:
		push_error("A horizontal gesture on a label must move the carousel before interruption")
		quit(1)
		return
	await process_frame
	var moving_card := dock._buttons[50] as Button
	var off_center := moving_card.get_global_rect().get_center()
	if not queue.get_global_rect().has_point(off_center) or absf(off_center.x - root.get_visible_rect().get_center().x) < 100.0:
		push_error("Drop fixture must keep the moving crate visible and away from the screen center")
		quit(1)
		return
	if dock.accepts_drop(off_center):
		push_error("A moving crate away from the center must not accept a drop")
		quit(1)
		return
	dock.notification(Node.NOTIFICATION_APPLICATION_FOCUS_OUT)
	release.position = drag.position
	root.push_input(release)
	if dock.selected_order != 50 or queue.scroll_horizontal != centered_scroll:
		push_error("Focus loss must cancel the carousel swipe and restore the selected card")
		quit(1)
		return
	await process_frame
	if not dock.accepts_drop(moving_card.get_global_rect().get_center()):
		push_error("The centered crate must accept a drop again after the interrupted swipe")
		quit(1)
		return
	root.push_input(touch)
	root.push_input(drag)
	if queue.scroll_horizontal <= centered_scroll:
		push_error("Inspection fixture must start with the selected crate displaced")
		quit(1)
		return
	inspect.pressed.emit()
	root.push_input(release)
	inspect.pressed.emit()
	await process_frame
	if dock.selected_order != 50 or not dock.accepts_drop(moving_card.get_global_rect().get_center()):
		push_error("Returning from inspection must center the interrupted crate and restore delivery")
		quit(1)
		return
	root.push_input(touch)
	root.push_input(drag)
	root.push_input(release)
	if dock.selected_order != 51:
		push_error("The first swipe after returning must select the next order")
		quit(1)
		return
	await dock.close_order(51)
	middle.pressed.emit()
	for frame in range(5):
		await process_frame
	var start: Vector2 = dock._manifest_panels[50].get_global_rect().get_center()
	touch.position = start
	root.push_input(touch)
	drag.position = start - Vector2(220, 0)
	root.push_input(drag)
	release.position = drag.position
	root.push_input(release)
	if dock.selected_order != 52:
		push_error("A wide swipe must skip the completed order between visible cards")
		quit(1)
		return
	var zoom := dock.get_node("ZoomControls") as Control
	var bounds := root.get_visible_rect()
	var safe := Rect2(0, 27, bounds.size.x - 64, bounds.size.y - 27)
	dock._place_inspect_controls(zoom, inspect, bounds, safe)
	if zoom.offset_right != -80 or inspect.offset_top != 163 or not safe.encloses(zoom.get_global_rect()) or not safe.encloses(inspect.get_global_rect()):
		push_error("Zoom and inspection controls must avoid the display cutout")
		quit(1)
		return
	dock._place_inspect_controls(zoom, inspect, bounds, bounds)
	if zoom.offset_right != -16 or inspect.offset_top != 136:
		push_error("The default control placement must return when the cutout disappears")
		quit(1)
		return
	# The 640×320 Android frame expands the 960×540 design viewport to 1080×540.
	root.size = Vector2i(1080, 540)
	for visible_orders in [[1, 2, 3], [49, 50, 52], [98, 99, 100]]:
		var selection: int = visible_orders[0] if visible_orders[0] == 1 else visible_orders[1]
		if visible_orders[2] == 100:
			selection = 100
		dock._buttons[selection].pressed.emit()
		await dock.carousel_positioned
		for order_id: int in visible_orders:
			var label: Control = dock._manifest_panels[order_id]
			if not queue.get_global_rect().encloses(label.get_global_rect()) or label.size.x < 130.0:
				push_error("Compact carousel must show complete labels on first, middle and last orders")
				quit(1)
				return
	print("PASS: three visible large crates, shipping labels, scrolling, and correct item quantities")
	quit(0)
