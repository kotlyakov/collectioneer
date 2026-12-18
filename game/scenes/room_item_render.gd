extends Node3D

const CELL_SIZE := 0.75
const Models = preload("res://art/item_meshes.gd")

var _meshes: Dictionary[String, ArrayMesh] = {}
var _cells: Dictionary[Vector2i, Dictionary] = {}
var _body_cells: Dictionary[int, Vector2i] = {}
var _rest_poses: Dictionary[int, Transform3D] = {}
var _cell_meshes: Dictionary[Vector2i, MeshInstance3D] = {}
var _moving_meshes: Dictionary[int, MeshInstance3D] = {}
var _dirty: Dictionary[Vector2i, bool] = {}
var _settling: Dictionary[int, RigidBody3D] = {}
var _settle_pending := false
var _flush_pending := false
var _material := StandardMaterial3D.new()

var _profile_batches := false
var _rebuilt_cells := 0
var _batch_cpu_usec := 0
var _peak_batch_usec := 0
var _geometry_usec := 0
var _mesh_commit_usec := 0

func start_batch_profile() -> void:
	_rebuilt_cells = 0
	_batch_cpu_usec = 0
	_peak_batch_usec = 0
	_geometry_usec = 0
	_mesh_commit_usec = 0
	_profile_batches = true

func finish_batch_profile() -> String:
	_profile_batches = false
	return "cells=%d total_ms=%.2f peak_flush_ms=%.2f geometry_ms=%.2f commit_ms=%.2f" % [
		_rebuilt_cells, _batch_cpu_usec / 1000.0, _peak_batch_usec / 1000.0,
		_geometry_usec / 1000.0, _mesh_commit_usec / 1000.0
	]

func configure(geometry: Dictionary, cache_owner: Node = null) -> bool:
	_material.vertex_color_use_as_albedo = true
	_material.vertex_color_is_srgb = true
	if cache_owner != null and cache_owner.has_meta(&"warehouse_lod_meshes"):
		_meshes = cache_owner.get_meta(&"warehouse_lod_meshes")
		return true
	_meshes = {}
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
	if cache_owner != null:
		_meshes.make_read_only()
		cache_owner.set_meta(&"warehouse_lod_meshes", _meshes)
	return false

func mesh_inventory() -> Vector4i:
	var counts := Vector4i(_meshes.size(), 0, 0, 0)
	for mesh: ArrayMesh in _meshes.values():
		var vertices := mesh.surface_get_array_len(0)
		var indices := mesh.surface_get_array_index_len(0)
		var format := mesh.surface_get_format(0)
		var stride := RenderingServer.mesh_surface_get_format_vertex_stride(format, vertices) \
				+ RenderingServer.mesh_surface_get_format_normal_tangent_stride(format, vertices) \
				+ RenderingServer.mesh_surface_get_format_attribute_stride(format, vertices) \
				+ RenderingServer.mesh_surface_get_format_skin_stride(format, vertices)
		counts.y += vertices
		counts.z += indices
		counts.w += vertices * stride + indices * RenderingServer.mesh_surface_get_format_index_stride(format, vertices)
	return counts

# Keep the existing moving mesh visible until nearby settled items can
# be returned to their batches together.
func settle_resting(body: RigidBody3D) -> void:
	_settling[body.get_instance_id()] = body
	if not _settle_pending:
		_settle_pending = true
		get_tree().create_timer(0.08, false, true).timeout.connect(_flush_settling)

func _flush_settling() -> void:
	_settle_pending = false
	var pending := _settling.values()
	_settling.clear()
	for body: RigidBody3D in pending:
		if is_instance_valid(body) and not body.is_queued_for_deletion() and body.freeze:
			show_resting(body)

func show_resting(body: RigidBody3D) -> void:
	var id := body.get_instance_id()
	if _rest_poses.has(id) and _rest_poses[id] == body.transform:
		return
	hide_item(body)
	var cell := Vector2i(floori(body.position.x / CELL_SIZE), floori(body.position.z / CELL_SIZE))
	if not _cells.has(cell):
		_cells[cell] = {}
	_cells[cell][id] = body
	_body_cells[id] = cell
	_rest_poses[id] = body.transform
	_mark_dirty(cell)

func show_moving(body: RigidBody3D) -> void:
	var id := body.get_instance_id()
	_settling.erase(id)
	if _moving_meshes.has(id):
		return
	hide_item(body)
	var visual := MeshInstance3D.new()
	visual.mesh = _meshes[body.get_meta("item_type")]
	body.add_child(visual)
	_moving_meshes[id] = visual

func hide_item(body: RigidBody3D) -> void:
	var id := body.get_instance_id()
	_settling.erase(id)
	if _moving_meshes.has(id):
		var visual := _moving_meshes[id]
		_moving_meshes.erase(id)
		visual.hide()
		visual.queue_free()
	if not _body_cells.has(id):
		return
	var cell := _body_cells[id]
	_body_cells.erase(id)
	_rest_poses.erase(id)
	_cells[cell].erase(id)
	_mark_dirty(cell)

func _mark_dirty(cell: Vector2i) -> void:
	_dirty[cell] = true
	if not _flush_pending:
		_flush_pending = true
		_rebuild_dirty_cells.call_deferred()

func _rebuild_dirty_cells() -> void:
	_flush_pending = false
	var started := Time.get_ticks_usec() if _profile_batches else 0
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
	if _profile_batches:
		var elapsed := Time.get_ticks_usec() - started
		_rebuilt_cells += _dirty.size()
		_batch_cpu_usec += elapsed
		_peak_batch_usec = maxi(_peak_batch_usec, elapsed)
	_dirty.clear()

func _merge_cell(members: Dictionary) -> ArrayMesh:
	var started := Time.get_ticks_usec() if _profile_batches else 0
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	for body: RigidBody3D in members.values():
		surface.append_from(_meshes[body.get_meta("item_type")], 0, body.transform)
	surface.set_material(_material)
	if not _profile_batches:
		return surface.commit()
	var commit_started := Time.get_ticks_usec()
	var mesh := surface.commit()
	_geometry_usec += commit_started - started
	_mesh_commit_usec += Time.get_ticks_usec() - commit_started
	return mesh
