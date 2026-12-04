extends RefCounted

# Primitive parts use normalized dimensions, scaled to the catalog envelope.
static func make(type: String, size: Vector3, color: Color) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	match type:
		"bolt":
			_cylinder(surface, size, Vector3(0.13, 0, 0), Vector3(0.74, 0.48, 0.48), 10, true)
			_cylinder(surface, size, Vector3(-0.37, 0, 0), Vector3(0.26, 1, 1), 6, true)
			for index in range(5):
				_cylinder(surface, size, Vector3(-0.17 + index * 0.13, 0, 0), Vector3(0.055, 0.67, 0.67), 10, true)
		"driver":
			_cylinder(surface, size, Vector3(-0.29, 0, 0), Vector3(0.42, 0.95, 0.95), 12, true)
			_cylinder(surface, size, Vector3(0.18, 0, 0), Vector3(0.54, 0.24, 0.24), 8, true)
			_box(surface, size, Vector3(0.46, 0, 0), Vector3(0.08, 0.12, 0.30))
		"banknote":
			_box(surface, size, Vector3.ZERO, Vector3(1, 0.7, 1))
			_box(surface, size, Vector3(0, 0.39, 0), Vector3(0.89, 0.12, 0.80))
		"jacket":
			_box(surface, size, Vector3(0, -0.02, 0.04), Vector3(0.57, 0.84, 0.88))
			for side in [-1, 1]:
				_box(surface, size, Vector3(side * 0.32, -0.08, 0.04), Vector3(0.20, 0.63, 0.84), side * 0.14)
				_box(surface, size, Vector3(side * 0.125, 0.38, -0.21), Vector3(0.15, 0.22, 0.34), side * 0.31)
		"toy_car":
			_box(surface, size, Vector3(0, -0.08, 0), Vector3(1, 0.40, 0.81))
			_box(surface, size, Vector3(-0.12, 0.24, 0), Vector3(0.52, 0.48, 0.65))
			for x in [-0.31, 0.31]:
				for z in [-0.40, 0.40]:
					_cylinder(surface, size, Vector3(x, -0.25, z), Vector3(0.25, 0.50, 0.18), 10, false, true)
		"book":
			_box(surface, size, Vector3.ZERO, Vector3(0.95, 0.73, 0.94))
			for y in [-0.44, 0.44]:
				_box(surface, size, Vector3(0, y, 0), Vector3(1, 0.12, 1))
			_box(surface, size, Vector3(-0.45, 0, 0), Vector3(0.09, 0.99, 1))
		"mug":
			var cup := TorusMesh.new()
			cup.inner_radius = 0.31
			cup.outer_radius = 0.49
			cup.rings = 12
			cup.ring_segments = 8
			_append(surface, cup, size, Vector3(-0.13, 0.15, 0), Vector3(0.74, 0.6, 1))
			_cylinder(surface, size, Vector3(-0.13, -0.21, 0), Vector3(0.72, 0.55, 0.95), 16)
			_append(surface, cup, size, Vector3(0.28, 0.02, 0), Vector3(0.43, 0.66, 0.31), Basis(Vector3.RIGHT, PI / 2))
		"ball":
			var ball := SphereMesh.new()
			ball.radial_segments = 12
			ball.rings = 6
			_append(surface, ball, size, Vector3.ZERO, Vector3.ONE)
		_:
			_box(surface, size, Vector3.ZERO, Vector3.ONE)
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	surface.set_material(material)
	return surface.commit()

static func _box(surface: SurfaceTool, envelope: Vector3, center: Vector3, scale: Vector3, yaw := 0.0) -> void:
	_append(surface, BoxMesh.new(), envelope, center, scale, Basis(Vector3.UP, yaw))

static func _cylinder(surface: SurfaceTool, envelope: Vector3, center: Vector3, scale: Vector3, sides: int, along_x := false, along_z := false) -> void:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = 0.5
	mesh.bottom_radius = 0.5
	mesh.radial_segments = sides
	mesh.rings = 0
	var rotation := Basis.IDENTITY
	var local_scale := scale
	if along_x:
		rotation = Basis(Vector3.BACK, PI / 2)
		local_scale = Vector3(scale.y, scale.x, scale.z)
	elif along_z:
		rotation = Basis(Vector3.RIGHT, PI / 2)
		local_scale = Vector3(scale.x, scale.z, scale.y)
	_append(surface, mesh, envelope, center, local_scale, rotation)

static func _append(surface: SurfaceTool, mesh: Mesh, envelope: Vector3, center: Vector3, scale: Vector3, rotation := Basis.IDENTITY) -> void:
	var basis := Basis.from_scale(envelope) * rotation * Basis.from_scale(scale)
	surface.append_from(mesh, 0, Transform3D(basis, center * envelope))
