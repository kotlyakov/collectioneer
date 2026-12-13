extends Node3D

const CELL_SIZE := 0.9
const Models = preload("res://art/item_meshes.gd")

var _meshes: Dictionary[String, ArrayMesh] = {}
var _cells: Dictionary[Vector2i, Dictionary] = {}
var _body_cells: Dictionary[int, Vector2i] = {}
var _cell_meshes: Dictionary[Vector2i, MeshInstance3D] = {}
var _moving_meshes: Dictionary[int, MeshInstance3D] = {}
var _dirty: Dictionary[Vector2i, bool] = {}
var _flush_pending := false
var _material := StandardMaterial3D.new()

func configure(geometry: Dictionary) -> void:
	_material.vertex_color_use_as_albedo = true
	_material.vertex_color_is_srgb = true
	for type: String in geometry:
		var mesh := Models.make_room_mesh(geometry[type][0])
		var arrays := mesh.surface_get_arrays(0)
		var material := mesh.surface_get_material(0) as StandardMaterial3D
		if not material.vertex_color_use_as_albedo or arrays[Mesh.ARRAY_COLOR] == null:
			var colors := PackedColorArray()
			colors.resize(arrays[Mesh.ARRAY_VERTEX].size())
			colors.fill(material.albedo_color)
			arrays[Mesh.ARRAY_COLOR] = colors
		var colored := ArrayMesh.new()
		colored.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
		colored.surface_set_material(0, _material)
		_meshes[type] = colored

func show_resting(body: RigidBody3D) -> void:
	var id := body.get_instance_id()
	hide_item(body)
	var cell := Vector2i(floori(body.position.x / CELL_SIZE), floori(body.position.z / CELL_SIZE))
	if not _cells.has(cell):
		_cells[cell] = {}
	_cells[cell][id] = body
	_body_cells[id] = cell
	_mark_dirty(cell)

func show_moving(body: RigidBody3D) -> void:
	var id := body.get_instance_id()
	if _moving_meshes.has(id):
		return
	hide_item(body)
	var visual := MeshInstance3D.new()
	visual.mesh = _meshes[body.get_meta("item_type")]
	body.add_child(visual)
	_moving_meshes[id] = visual

func hide_item(body: RigidBody3D) -> void:
	var id := body.get_instance_id()
	if _moving_meshes.has(id):
		var visual := _moving_meshes[id]
		_moving_meshes.erase(id)
		visual.hide()
		visual.queue_free()
	if not _body_cells.has(id):
		return
	var cell := _body_cells[id]
	_body_cells.erase(id)
	_cells[cell].erase(id)
	_mark_dirty(cell)

func _mark_dirty(cell: Vector2i) -> void:
	_dirty[cell] = true
	if not _flush_pending:
		_flush_pending = true
		_rebuild_dirty_cells.call_deferred()

func _rebuild_dirty_cells() -> void:
	_flush_pending = false
	for cell: Vector2i in _dirty:
		if _cells[cell].is_empty():
			if _cell_meshes.has(cell):
				_cell_meshes[cell].hide()
				_cell_meshes[cell].queue_free()
				_cell_meshes.erase(cell)
			_cells.erase(cell)
			continue
		var visual := _cell_meshes.get(cell) as MeshInstance3D
		if visual == null:
			visual = MeshInstance3D.new()
			add_child(visual)
			_cell_meshes[cell] = visual
		visual.mesh = _merge_cell(_cells[cell])
	_dirty.clear()

func _merge_cell(members: Dictionary) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for body: RigidBody3D in members.values():
		surface.append_from(_meshes[body.get_meta("item_type")], 0, body.transform)
	surface.set_material(_material)
	return surface.commit()
