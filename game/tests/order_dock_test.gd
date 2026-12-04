extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := load("res://scenes/warehouse.tscn") as PackedScene
	var warehouse := scene.instantiate()
	root.add_child(warehouse)
	await process_frame
	await process_frame
	var dock := warehouse.get_node("OrderDock")
	var queue := dock.find_child("OrderQueue", true, false) as ScrollContainer
	var cards := queue.get_child(0)
	if cards.get_child_count() != 100 or dock._title.text != "Ящик 1 из 100":
		push_error("Expected 100 boxes with the first selected")
		quit(1)
		return
	var first_thumb := cards.get_child(0).get_child(0) as TextureRect
	var last_thumb := cards.get_child(99).get_child(0) as TextureRect
	if first_thumb == null or last_thumb == null or first_thumb.texture != last_thumb.texture or not first_thumb.texture is ViewportTexture:
		push_error("All order cards must reuse the 3D box thumbnail")
		quit(1)
		return
	var initial_position: Vector2 = dock._title.global_position
	queue.scroll_horizontal = int(queue.get_h_scroll_bar().max_value)
	await process_frame
	if queue.scroll_horizontal <= 0 or dock._title.global_position != initial_position:
		push_error("Order manifest must stay fixed when the queue scrolls")
		quit(1)
		return
	var expected: Dictionary = dock._orders[99].required
	var last := cards.get_child(99) as Button
	last.button_pressed = true
	last.pressed.emit()
	await process_frame
	await process_frame
	if dock._title.text != "Ящик 100 из 100" or dock._manifest.get_child_count() != expected.size():
		push_error("Last order must show its complete generated manifest")
		quit(1)
		return
	var visible_rows := {}
	for row in dock._manifest.get_children():
		var label := row.get_child(1) as Label
		visible_rows[label.text] = true
	var catalog: Array = dock.Session.CATALOG
	for item: Dictionary in catalog:
		if expected.has(item.type) and not visible_rows.has("%s × %d" % [item.name, expected[item.type]]):
			push_error("Manifest row must match the generated item type and quantity")
			quit(1)
			return
	print("PASS: 100 order cards, fixed manifest, and correct generated item quantities")
	quit(0)
