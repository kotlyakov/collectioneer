extends Node3D

var _walls: Array[MeshInstance3D] = []
const WOOD := Color("#916b4a")
const PALE_WOOD := Color("#c59b72")

func _ready() -> void:
	var wall := Color("#b3aa96")
	_walls.append(_piece(self, Vector3(12, 2.8, 0.13), Vector3(0, 1.4, -4.5), wall))
	_walls.append(_piece(self, Vector3(0.13, 2.8, 9), Vector3(-6, 1.4, 0), wall))
	_walls.append(_piece(self, Vector3(0.13, 2.8, 9), Vector3(6, 1.4, 0), wall))
	_walls.append(_piece(self, Vector3(12, 2.8, 0.13), Vector3(0, 1.4, 4.5), wall))
	var wallpaper := _wallpaper()
	for index in _walls.size():
		var paper := StandardMaterial3D.new()
		paper.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		paper.albedo_texture = wallpaper
		paper.uv1_scale = Vector3(12 if index == 0 or index == 3 else 9, 3, 1)
		_walls[index].material_override = paper
	var shelves := _furniture("WallShelves", Vector3(-1.65, 0, -3.78))
	for y in [0.85, 1.50]:
		_piece(shelves, Vector3(1.70, 0.08, 0.52), Vector3(0, y, 0), PALE_WOOD)
	var cabinet := _furniture("OpenCabinet", Vector3(-3.9, 0, -3.65))
	for x in [-0.74, 0.74]:
		_piece(cabinet, Vector3(0.08, 2.15, 0.55), Vector3(x, 1.08, 0), WOOD)
	for y in [0.09, 0.66, 2.12]:
		_piece(cabinet, Vector3(1.50, 0.08, 0.55), Vector3(0, y, 0), PALE_WOOD)
	_piece(cabinet, Vector3(1.48, 2.11, 0.05), Vector3(0, 1.08, -0.26), WOOD)
	_piece(cabinet, Vector3(1.39, 0.035, 0.04), Vector3(0, 1.81, 0.07), Color("#615a57"))
	var table := _furniture("Table", Vector3(3.75, 0, -3.25))
	_piece(table, Vector3(1.55, 0.09, 0.82), Vector3(0, 0.78, 0), PALE_WOOD)
	_legs(table, 0.67, 0.34, 0.74)
	var chair := _furniture("Chair", Vector3(4.0, 0, -1.8))
	chair.rotation.y = -0.24
	_piece(chair, Vector3(0.48, 0.07, 0.47), Vector3(0, 0.46, 0), PALE_WOOD)
	_piece(chair, Vector3(0.48, 0.46, 0.08), Vector3(0, 0.70, 0.19), WOOD)
	_legs(chair, 0.18, 0.18, 0.43)

func _wallpaper() -> Texture2D:
	var image := Image.create_empty(48, 48, false, Image.FORMAT_RGBA8)
	image.fill(Color("#ded7ea"))
	for x in image.get_width():
		for y in image.get_height():
			var center := Vector2(12, 12) if x < 24 else Vector2(36, 36)
			var point := Vector2(x, y)
			if absf(fmod(float(x), 24) - 12) < 1:
				image.set_pixel(x, y, Color("#cdc4de"))
			if point.distance_to(center) < 5:
				image.set_pixel(x, y, Color("#b5aacd"))
			if point.distance_to(center + Vector2(12, 0)) < 3:
				image.set_pixel(x, y, Color("#f3dfaa"))
	image.generate_mipmaps()
	return ImageTexture.create_from_image(image)

func item_anchors() -> Array[Dictionary]:
	var anchors: Array[Dictionary] = []
	_add_surface(anchors, "Table", Vector3(3.75, 0.825, -3.25), 6, 3, 0.24, false)
	_add_surface(anchors, "Chair", Vector3(4.0, 0.495, -1.85), 2, 1, 0.22, true)
	_add_surface(anchors, "OpenCabinet", Vector3(-3.9, 0.13, -3.60), 5, 2, 0.22, true)
	for y in [0.89, 1.54]:
		_add_surface(anchors, "WallShelves", Vector3(-1.65, y, -3.76), 6, 2, 0.23, true)
	for index in 5:
		anchors.append({"point": Vector3(-4.42 + index * 0.26, 1.64, -3.57), "zone": "Hanging", "small": false})
	return anchors

func _add_surface(anchors: Array[Dictionary], zone: String, center: Vector3, columns: int, rows: int, step: float, small: bool) -> void:
	for row in rows:
		for column in columns:
			var offset := Vector3((column - (columns - 1) * 0.5) * step, 0, (row - (rows - 1) * 0.5) * step)
			anchors.append({"point": center + offset, "zone": zone, "small": small})

func update_view(eye: Vector3) -> void:
	_walls[0].visible = eye.z > -1.6
	_walls[1].visible = eye.x > -2.1
	_walls[2].visible = eye.x < 2.1
	_walls[3].visible = eye.z < 1.6

func _furniture(label: String, point: Vector3) -> StaticBody3D:
	var furniture := StaticBody3D.new()
	furniture.name = label
	furniture.position = point
	add_child(furniture)
	return furniture

func _legs(body: StaticBody3D, x: float, z: float, height: float) -> void:
	for side_x in [-1, 1]:
		for side_z in [-1, 1]:
			_piece(body, Vector3(0.08, height, 0.08), Vector3(side_x * x, height * 0.5, side_z * z), WOOD)

func _piece(parent: Node3D, size: Vector3, point: Vector3, color: Color) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	mesh.material = material
	var model := MeshInstance3D.new()
	model.mesh = mesh
	model.position = point
	parent.add_child(model)
	if parent is StaticBody3D:
		var collider := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		collider.shape = shape
		collider.position = point
		parent.add_child(collider)
	return model
