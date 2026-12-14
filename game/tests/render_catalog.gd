extends SceneTree

const Session = preload("res://session/order_session.gd")
const ItemMeshes = preload("res://art/item_meshes.gd")
const Dock = preload("res://ui/order_dock.gd")
const COLUMNS := 6
const TILE := 160
const BACKGROUND := Color("#343d46")

func _initialize() -> void:
	call_deferred("_render")

func _render() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() != 1 or DisplayServer.get_name() == "headless":
		push_error("Give an output directory and run with a display server")
		quit(1)
		return
	var output := args[0]
	if DirAccess.make_dir_recursive_absolute(output) != OK:
		push_error("Cannot create catalog output directory")
		quit(1)
		return
	var index := FileAccess.open(output.path_join("index.tsv"), FileAccess.WRITE)
	if index == null:
		push_error("Cannot write catalog index")
		quit(1)
		return
	index.store_line("sheet\trow\tcolumn\tid\tname")
	var groups: Array[Array] = [Session.BASE_CATALOG]
	for catalog: Script in Session.MODEL_CATALOGS:
		groups.append(catalog.ITEMS)
	var number := 0
	for group_index in groups.size():
		var group := groups[group_index]
		var sheet := "%02d-%s.png" % [group_index, "base" if group_index == 0 else Session.MODEL_CATALOGS[group_index - 1].resource_path.get_file().get_basename()]
		var viewport := SubViewport.new()
		var rows := ceili(float(group.size()) / COLUMNS)
		viewport.size = Vector2i(COLUMNS * TILE, rows * TILE)
		viewport.own_world_3d = true
		viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
		root.add_child(viewport)
		var camera := Camera3D.new()
		camera.projection = Camera3D.PROJECTION_ORTHOGONAL
		camera.size = rows
		camera.position = Vector3(COLUMNS * 0.5, -rows * 0.5, 6)
		var environment := Environment.new()
		environment.background_mode = Environment.BG_COLOR
		environment.background_color = BACKGROUND
		environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
		environment.ambient_light_color = Color.WHITE
		environment.ambient_light_energy = 0.65
		camera.environment = environment
		viewport.add_child(camera)
		camera.current = true
		var light := DirectionalLight3D.new()
		light.rotation_degrees = Vector3(-35, -30, 0)
		light.light_energy = 0.7
		viewport.add_child(light)
		for tile in group.size():
			var item: Dictionary = group[tile]
			var row := floori(float(tile) / COLUMNS)
			var column := tile % COLUMNS
			var size: Vector3 = item.size_m
			var model := MeshInstance3D.new()
			model.mesh = ItemMeshes.make(item.type, size, item.get("color", Dock.realistic_item_color(item.type, number)))
			model.position = Vector3(column + 0.5, -row - 0.42, 0)
			model.rotation_degrees = Vector3(24, -33, 0)
			model.scale = Vector3.ONE * (0.63 / size[size.max_axis_index()])
			viewport.add_child(model)
			var label := Label.new()
			label.text = str(number + 1)
			label.position = Vector2(column * TILE + 8, (row + 1) * TILE - 29)
			viewport.add_child(label)
			index.store_line("%s\t%d\t%d\t%s\t%s" % [sheet, row + 1, column + 1, item.type, item.name])
			number += 1
		await RenderingServer.frame_post_draw
		var image := viewport.get_texture().get_image()
		if image == null or image.is_empty() or image.save_png(output.path_join(sheet)) != OK:
			push_error("Cannot render catalog sheet " + sheet)
			quit(1)
			return
		var background := image.get_pixel(0, 0)
		for tile in group.size():
			var left := tile % COLUMNS * TILE
			var top := floori(float(tile) / COLUMNS) * TILE
			var visible_samples := 0
			for y in range(top + 12, top + 120, 4):
				for x in range(left + 8, left + TILE - 8, 4):
					if !image.get_pixel(x, y).is_equal_approx(background):
						visible_samples += 1
			if visible_samples == 0:
				push_error("Missing rendered model: " + group[tile].type)
				quit(1)
				return
		viewport.queue_free()
	index.close()
	if number != Session.ITEM_COUNT:
		push_error("Catalog sheet coverage differs from the gameplay catalog")
		quit(1)
		return
	print("PASS: %d item views in %d catalog sheets" % [number, groups.size()])
	quit()
