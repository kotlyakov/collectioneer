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
	var cabinet := _furniture("OpenCabinet", Vector3(-3.9, 0, -3.65))
	for x in [-0.74, 0.74]:
		_piece(cabinet, Vector3(0.08, 2.15, 0.55), Vector3(x, 1.08, 0), WOOD)
	for y in [0.09, 0.78, 1.43, 2.12]:
		_piece(cabinet, Vector3(1.50, 0.08, 0.55), Vector3(0, y, 0), PALE_WOOD)
	_piece(cabinet, Vector3(1.48, 2.11, 0.05), Vector3(0, 1.08, -0.26), WOOD)
	var table := _furniture("Table", Vector3(3.75, 0, -3.25))
	_piece(table, Vector3(1.55, 0.09, 0.82), Vector3(0, 0.78, 0), PALE_WOOD)
	_legs(table, 0.67, 0.34, 0.74)
	var chair := _furniture("Chair", Vector3(4.0, 0, -1.8))
	chair.rotation.y = -0.24
	_piece(chair, Vector3(0.48, 0.07, 0.47), Vector3(0, 0.46, 0), PALE_WOOD)
	_piece(chair, Vector3(0.48, 0.46, 0.08), Vector3(0, 0.70, 0.19), WOOD)
	_legs(chair, 0.18, 0.18, 0.43)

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
