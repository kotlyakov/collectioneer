extends SceneTree

const Session := preload("res://session/order_session.gd")
const ItemMeshes := preload("res://art/item_meshes.gd")
const Dock := preload("res://ui/order_dock.gd")
const RoomItemRender := preload("res://scenes/room_item_render.gd")
const SHORT_CAPTIONS := {
	"bike_spoked_wheel_model": "Велосипедное колесо",
	"manual_typewriter_model": "Пишущая машинка",
}
const TILE := 256
const ROWS := 3

func _initialize() -> void:
	_render.call_deferred()

func _render() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() > 1 or (not args.is_empty() and DisplayServer.get_name() == "headless"):
		_fail("Pass one PNG path and use a graphics display for a rendered comparison")
		return

	var samples := {}
	var simplified_type := ""
	for index in Session.CATALOG.size():
		var item: Dictionary = Session.CATALOG[index]
		if not item.type in SHORT_CAPTIONS and not simplified_type.is_empty():
			continue
		var color: Color = item.get("color", Dock.realistic_item_color(item.type, index))
		var detail := ItemMeshes.make(item.type, item.size_m, color)
		if item.type in SHORT_CAPTIONS:
			samples[item.type] = item.merged({"detail": detail})
		elif _triangles(detail) > 200 and _palette(detail).size() > 1:
			var reduced := ItemMeshes.make_room_mesh(detail)
			if _triangles(reduced) < _triangles(detail):
				simplified_type = item.type
				samples[item.type] = item.merged({"detail": detail})
	if samples.size() != ROWS:
		_fail("Expected both repaired items and a multicolor item with a reduced room mesh")
		return

	var geometry := {}
	for type: String in samples:
		geometry[type] = [samples[type].detail]
	var renderer := RoomItemRender.new()
	renderer.configure(geometry)
	var viewport := _create_viewport()
	var types := SHORT_CAPTIONS.keys() + [simplified_type]
	for row in types.size():
		var type: String = types[row]
		var item: Dictionary = samples[type]
		var detail: ArrayMesh = item.detail
		var member := RigidBody3D.new()
		member.set_meta("item_type", type)
		var merged: ArrayMesh = renderer._merge_cell({0: member})
		member.free()
		var full_palette := _palette(detail)
		var room_palette := _palette(merged)
		var is_reduced := _triangles(merged) < _triangles(detail)
		if full_palette.size() < 2 or full_palette != room_palette or (type == simplified_type and not is_reduced):
			renderer.free()
			_fail("Unexpected visible warehouse palette or detail level for " + type)
			return
		var size: Vector3 = item.size_m
		if type == "mug" and not _mug_rim_joins_body(merged, size.y):
			renderer.free()
			_fail("The merged mug has an open seam between the body and the rim")
			return
		if type == "manual_typewriter_model" and (not _typewriter_carriage_has_support(detail, size) or not _typewriter_carriage_has_support(merged, size)):
			renderer.free()
			_fail("The typewriter carriage is disconnected from the rear housing")
			return
		var caption: String = SHORT_CAPTIONS.get(type, item.name)
		_add_tile(viewport, detail, row, 0, size, "Подробная", caption)
		_add_tile(viewport, merged, row, 1, size, "Склад", caption)
		print("ROOM_LOD ", type, " triangles=", _triangles(detail), "/", _triangles(merged), " colors=", full_palette.size())
	renderer.free()
	if not args.is_empty():
		await RenderingServer.frame_post_draw
		var image := viewport.get_texture().get_image()
		if image == null or image.is_empty() or not _all_tiles_visible(image) or image.save_png(args[0]) != OK:
			_fail("Could not save six visible room detail samples")
			return
	print("PASS: warehouse batch comparison preserves visible part colors")
	quit(0)

func _create_viewport() -> SubViewport:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(2 * TILE, ROWS * TILE)
	viewport.own_world_3d = true
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(viewport)
	var camera := Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = ROWS
	camera.position = Vector3(1, -ROWS * 0.5, 6)
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color("#343d46")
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
	return viewport

func _add_tile(viewport: SubViewport, mesh: ArrayMesh, row: int, column: int, size: Vector3, detail: String, item_name: String) -> void:
	var model := MeshInstance3D.new()
	model.mesh = mesh
	model.position = Vector3(column + 0.5, -row - 0.43, 0)
	model.rotation_degrees = Vector3(24, -33, 0)
	model.scale = Vector3.ONE * (0.73 / size[size.max_axis_index()])
	viewport.add_child(model)
	var label := Label.new()
	label.text = "%s\n%s · %d треуг." % [item_name, detail, _triangles(mesh)]
	label.position = Vector2(column * TILE + 8, row * TILE + 207)
	label.size.x = TILE - 16
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	viewport.add_child(label)

func _triangles(mesh: ArrayMesh) -> int:
	return mesh.surface_get_array_index_len(0) / 3

func _palette(mesh: ArrayMesh) -> Array:
	var arrays := mesh.surface_get_arrays(0)
	var colors: PackedColorArray = arrays[Mesh.ARRAY_COLOR] if arrays[Mesh.ARRAY_COLOR] != null else PackedColorArray()
	var unique := {}
	if not colors.is_empty():
		for index: int in arrays[Mesh.ARRAY_INDEX]:
			unique[colors[index].to_rgba32()] = true
	var keys := unique.keys()
	keys.sort()
	return keys

func _mug_rim_joins_body(mesh: ArrayMesh, height: float) -> bool:
	var arrays := mesh.surface_get_arrays(0)
	var positions: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	var body_top := -INF
	var rim_bottom := INF
	for index: int in arrays[Mesh.ARRAY_INDEX]:
		# Use the left half, away from the handle, and sample the upward
		# cylinder cap and downward lower surface of the rounded rim.
		var point := positions[index]
		if point.x >= 0.0:
			continue
		var relative_y := point.y / height
		if relative_y > 0.05 and relative_y < 0.145 and normals[index].y > 0.9:
			body_top = maxf(body_top, relative_y)
		if relative_y > 0.085 and relative_y < 0.145 and normals[index].y < -0.5:
			rim_bottom = minf(rim_bottom, relative_y)
	return body_top > rim_bottom

func _typewriter_carriage_has_support(mesh: ArrayMesh, size: Vector3) -> bool:
	var arrays := mesh.surface_get_arrays(0)
	var positions: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	for offset in range(0, indices.size(), 3):
		var a := positions[indices[offset]] / size
		var b := positions[indices[offset + 1]] / size
		var c := positions[indices[offset + 2]] / size
		if maxf(a.z, maxf(b.z, c.z)) >= -0.10:
			continue
		if minf(a.y, minf(b.y, c.y)) < -0.13 and maxf(a.y, maxf(b.y, c.y)) > 0.225:
			return true
	return false

func _all_tiles_visible(image: Image) -> bool:
	var background := image.get_pixel(0, 0)
	for row in ROWS:
		for column in 2:
			var visible_samples := 0
			for y in range(row * TILE + 10, row * TILE + 190, 4):
				for x in range(column * TILE + 10, (column + 1) * TILE - 10, 4):
					if not image.get_pixel(x, y).is_equal_approx(background):
						visible_samples += 1
			if visible_samples < 10:
				return false
	return true

func _fail(message: String) -> void:
	push_error(message)
	quit(1)
