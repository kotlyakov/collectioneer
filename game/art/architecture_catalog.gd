extends RefCounted

const ITEMS := [
	{"type": "model_lighthouse", "name": "Макет маяка", "size_m": Vector3(0.094, 0.19, 0.094), "mass_kg": 0.13},
	{"type": "model_suspension_bridge", "name": "Макет подвесного моста", "size_m": Vector3(0.26, 0.105, 0.071), "mass_kg": 0.12},
	{"type": "model_windmill", "name": "Макет ветряной мельницы", "size_m": Vector3(0.145, 0.17, 0.083), "mass_kg": 0.105},
	{"type": "model_yurt", "name": "Макет юрты", "size_m": Vector3(0.14, 0.085, 0.133), "mass_kg": 0.092},
	{"type": "model_pyramid", "name": "Макет египетской пирамиды", "size_m": Vector3(0.15, 0.10, 0.15), "mass_kg": 0.165},
	{"type": "model_pagoda", "name": "Макет пагоды", "size_m": Vector3(0.12, 0.18, 0.12), "mass_kg": 0.16},
	{"type": "model_skyscraper", "name": "Макет ступенчатого небоскрёба", "size_m": Vector3(0.09, 0.24, 0.075), "mass_kg": 0.15},
	{"type": "model_observatory", "name": "Макет обсерватории", "size_m": Vector3(0.13, 0.12, 0.12), "mass_kg": 0.112},
	{"type": "model_water_tower", "name": "Макет водонапорной башни", "size_m": Vector3(0.105, 0.17, 0.10), "mass_kg": 0.091},
	{"type": "model_railway_station", "name": "Макет железнодорожного вокзала", "size_m": Vector3(0.20, 0.112, 0.081), "mass_kg": 0.135},
	{"type": "model_torii", "name": "Макет ворот тории", "size_m": Vector3(0.147, 0.13, 0.053), "mass_kg": 0.075},
	{"type": "model_pier", "name": "Макет деревянного пирса", "size_m": Vector3(0.19, 0.052, 0.093), "mass_kg": 0.082},
	{"type": "model_stadium", "name": "Макет стадиона", "size_m": Vector3(0.19, 0.081, 0.13), "mass_kg": 0.11},
	{"type": "model_log_cabin", "name": "Макет бревенчатой избы", "size_m": Vector3(0.135, 0.12, 0.12), "mass_kg": 0.121},
	{"type": "model_stilt_house", "name": "Макет домика на сваях", "size_m": Vector3(0.12, 0.14, 0.13), "mass_kg": 0.098},
	{"type": "model_cooling_tower", "name": "Макет градирни", "size_m": Vector3(0.11, 0.14, 0.11), "mass_kg": 0.117},
	{"type": "model_tipi", "name": "Макет типи", "size_m": Vector3(0.12, 0.145, 0.12), "mass_kg": 0.073},
	{"type": "model_amphitheater", "name": "Макет амфитеатра", "size_m": Vector3(0.19, 0.075, 0.15), "mass_kg": 0.165},
	{"type": "model_triumphal_arch", "name": "Макет триумфальной арки", "size_m": Vector3(0.127, 0.15, 0.055), "mass_kg": 0.141},
	{"type": "model_fountain", "name": "Макет чашечного фонтана", "size_m": Vector3(0.12, 0.105, 0.12), "mass_kg": 0.12},
	{"type": "model_obelisk", "name": "Макет обелиска", "size_m": Vector3(0.08, 0.187, 0.08), "mass_kg": 0.119},
	{"type": "model_volcano", "name": "Макет вулкана", "size_m": Vector3(0.16, 0.10, 0.15), "mass_kg": 0.145},
	{"type": "model_waterfall", "name": "Макет водопада", "size_m": Vector3(0.12, 0.13, 0.115), "mass_kg": 0.15},
	{"type": "model_dolmen", "name": "Макет дольмена", "size_m": Vector3(0.115, 0.093, 0.084), "mass_kg": 0.107},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"model_lighthouse":
			shapes._cylinder(surface, size, Vector3(0, -0.44, 0), Vector3(0.96, 0.11, 0.96), 8)
			_taper(surface, shapes, size, Vector3(0, -0.11, 0), Vector3(0.72, 0.58, 0.77), 0.64, 8)
			shapes._cylinder(surface, size, Vector3(0, 0.205, 0), Vector3(0.76, 0.06, 0.76), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.304, 0), Vector3(0.50, 0.15, 0.50), 8)
			_taper(surface, shapes, size, Vector3(0, 0.433, 0), Vector3(0.68, 0.13, 0.68), 0.0, 8)
			shapes._box(surface, size, Vector3(0, -0.32, 0.34), Vector3(0.21, 0.16, 0.07))
		"model_suspension_bridge":
			shapes._box(surface, size, Vector3(0, -0.22, 0), Vector3(0.99, 0.085, 0.95))
			for z in [-0.38, 0.38]:
				for side in [-1, 1]:
					shapes._box(surface, size, Vector3(side * 0.28, 0, z), Vector3(0.065, 0.96, 0.14))
					_beam(surface, shapes, size, Vector3(side * 0.472, -0.15, z), Vector3(side * 0.28, 0.43, z), 0.033)
					_beam(surface, shapes, size, Vector3(side * 0.28, 0.43, z), Vector3(side * 0.13, 0.04, z), 0.033)
					_beam(surface, shapes, size, Vector3(side * 0.13, 0.04, z), Vector3(0, -0.04, z), 0.033)
					shapes._box(surface, size, Vector3(side * 0.13, -0.072, z), Vector3(0.021, 0.22, 0.034))
			for x in [-0.28, 0.28]:
				shapes._box(surface, size, Vector3(x, 0.43, 0), Vector3(0.065, 0.10, 0.82))
		"model_windmill":
			shapes._box(surface, size, Vector3(0.04, -0.44, -0.12), Vector3(0.75, 0.11, 0.76))
			_taper(surface, shapes, size, Vector3(0.04, -0.12, -0.10), Vector3(0.57, 0.54, 0.8), 0.73, 4)
			_taper(surface, shapes, size, Vector3(0.04, 0.24, -0.10), Vector3(0.57, 0.21, 0.78), 0.0, 4)
			var hub := Vector3(0.02, 0.05, 0.32)
			shapes._cylinder(surface, size, hub, Vector3(0.15, 0.13, 0.34), 6, false, true)
			for index in 4:
				var angle := PI / 4 + PI * index / 2.0
				var direction := Vector3(cos(angle), sin(angle), 0)
				var paddle := hub + direction * 0.27
				_turned_box(surface, shapes, size, paddle, Vector3(0.54, 0.14, 0.12), angle)
		"model_yurt":
			shapes._cylinder(surface, size, Vector3(0, -0.223, 0), Vector3(0.95, 0.53, 0.93), 10)
			_taper(surface, shapes, size, Vector3(0, 0.24, 0), Vector3(0.995, 0.41, 0.985), 0.28, 10)
			shapes._cylinder(surface, size, Vector3(0, 0.465, 0), Vector3(0.28, 0.055, 0.28), 8)
			shapes._box(surface, size, Vector3(0, -0.226, 0.418), Vector3(0.24, 0.51, 0.16))
		"model_pyramid":
			shapes._box(surface, size, Vector3(0, -0.45, 0), Vector3(0.98, 0.092, 0.98))
			_taper(surface, shapes, size, Vector3(0, 0.04, 0), Vector3(0.96, 0.883, 0.96), 0.0, 4)
			shapes._box(surface, size, Vector3(0, -0.38, 0.42), Vector3(0.19, 0.08, 0.14))
		"model_pagoda":
			shapes._box(surface, size, Vector3(0, -0.43, 0), Vector3(0.89, 0.13, 0.89))
			for level in 3:
				var y := -0.35 + level * 0.25
				var width := 0.98 - 0.24 * level
				shapes._box(surface, size, Vector3(0, y + 0.066, 0), Vector3(width * 0.63, 0.16, width * 0.63))
				_taper(surface, shapes, size, Vector3(0, y + 0.19, 0), Vector3(width, 0.13, width), 0.38, 4)
			shapes._box(surface, size, Vector3(0, 0.413, 0), Vector3(0.10, 0.15, 0.10))
		"model_skyscraper":
			shapes._box(surface, size, Vector3(0, -0.465, 0), Vector3(0.99, 0.064, 0.99))
			shapes._box(surface, size, Vector3(0, -0.185, 0), Vector3(0.68, 0.51, 0.70))
			shapes._box(surface, size, Vector3(0, 0.135, 0), Vector3(0.49, 0.23, 0.54))
			shapes._box(surface, size, Vector3(0, 0.28, 0), Vector3(0.29, 0.11, 0.35))
			shapes._box(surface, size, Vector3(0, 0.389, 0), Vector3(0.072, 0.21, 0.072))
			for x in [-0.25, 0, 0.25]:
				shapes._box(surface, size, Vector3(x, -0.16, 0.356), Vector3(0.09, 0.45, 0.068))
		"model_observatory":
			shapes._cylinder(surface, size, Vector3(0, -0.27, 0), Vector3(0.96, 0.44, 0.96), 10)
			_radial(surface, shapes, size, Vector3.ZERO, Vector3.ONE, [
				Vector2(0, -0.05), Vector2(0.48, -0.05), Vector2(0.45, 0.14),
				Vector2(0.34, 0.31), Vector2(0, 0.45),
			], 10)
			_beam(surface, shapes, size, Vector3(-0.02, 0.15, 0.24), Vector3(0.21, 0.44, 0.36), 0.13)
		"model_water_tower":
			shapes._box(surface, size, Vector3(0, -0.45, 0), Vector3(0.97, 0.09, 0.95))
			for side in [-1, 1]:
				for z in [-0.34, 0.34]:
					_beam(surface, shapes, size, Vector3(side * 0.39, -0.41, z), Vector3(side * 0.21, 0.16, z * 0.65), 0.076)
				shapes._box(surface, size, Vector3(0, -0.21, side * 0.28), Vector3(0.68, 0.047, 0.065))
			_taper(surface, shapes, size, Vector3(0, 0.09, 0), Vector3(0.89, 0.16, 0.89), 0.54, 8, true)
			shapes._cylinder(surface, size, Vector3(0, 0.265, 0), Vector3(0.89, 0.20, 0.89), 8)
			_taper(surface, shapes, size, Vector3(0, 0.428, 0), Vector3(0.97, 0.135, 0.97), 0.12, 8)
		"model_railway_station":
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.98, 0.11, 0.99))
			shapes._box(surface, size, Vector3(0, -0.20, -0.10), Vector3(0.97, 0.40, 0.68))
			shapes._box(surface, size, Vector3(0, 0.02, 0), Vector3(0.97, 0.075, 0.92))
			shapes._box(surface, size, Vector3(0, 0.20, -0.06), Vector3(0.29, 0.36, 0.62))
			_taper(surface, shapes, size, Vector3(0, 0.42, -0.06), Vector3(0.34, 0.15, 0.74), 0.12, 4)
			shapes._cylinder(surface, size, Vector3(0, 0.24, 0.285), Vector3(0.15, 0.27, 0.15), 8, false, true)
			for x in [-0.38, 0.38]:
				shapes._box(surface, size, Vector3(x, -0.20, 0.37), Vector3(0.045, 0.40, 0.085))
		"model_torii":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.285, -0.42, 0), Vector3(0.21, 0.15, 0.90))
				_beam(surface, shapes, size, Vector3(side * 0.29, -0.37, 0), Vector3(side * 0.25, 0.36, 0), 0.12)
				_turned_box(surface, shapes, size, Vector3(side * 0.351, 0.382, 0), Vector3(0.25, 0.125, 0.78), side * 0.31)
			shapes._box(surface, size, Vector3(0, 0.344, 0), Vector3(0.64, 0.134, 0.79))
			shapes._box(surface, size, Vector3(0, 0.124, 0), Vector3(0.86, 0.092, 0.61))
			shapes._box(surface, size, Vector3(0, 0.239, 0), Vector3(0.13, 0.18, 0.47))
		"model_pier":
			shapes._box(surface, size, Vector3(-0.13, 0.13, 0), Vector3(0.73, 0.18, 0.46))
			shapes._box(surface, size, Vector3(0.36, 0.13, 0), Vector3(0.27, 0.18, 0.99))
			for x in [-0.42, -0.08, 0.38]:
				var spacing := 0.43 if x > 0 else 0.18
				for z in [-spacing, spacing]:
					shapes._box(surface, size, Vector3(x, -0.05, z), Vector3(0.097, 0.89, 0.11))
			for x in [-0.31, -0.19, 0.0, 0.14]:
				shapes._box(surface, size, Vector3(x, 0.239, 0), Vector3(0.045, 0.045, 0.45))
		"model_stadium":
			_radial(surface, shapes, size, Vector3.ZERO, Vector3.ONE, [
				Vector2(0, -0.48), Vector2(0.44, -0.48), Vector2(0.49, 0.12),
				Vector2(0.40, 0.12), Vector2(0.33, -0.09), Vector2(0.25, -0.09),
				Vector2(0.22, -0.28), Vector2(0, -0.28),
			], 12)
			for x in [-0.35, 0.35]:
				shapes._box(surface, size, Vector3(x, 0.19, -0.30), Vector3(0.030, 0.36, 0.084))
				shapes._box(surface, size, Vector3(x, 0.41, -0.30), Vector3(0.16, 0.17, 0.12))
		"model_log_cabin":
			shapes._box(surface, size, Vector3(0, -0.24, 0), Vector3(0.82, 0.49, 0.76))
			for y in [-0.38, -0.25, -0.12, 0.0]:
				shapes._box(surface, size, Vector3(0, y, 0.38), Vector3(0.92, 0.065, 0.11))
			_gable(surface, shapes, size, -0.04, 0.41, 0.46, 0.97)
			shapes._box(surface, size, Vector3(-0.16, -0.24, 0.44), Vector3(0.17, 0.39, 0.09))
		"model_stilt_house":
			for x in [-0.29, 0.29]:
				for z in [-0.27, 0.27]:
					shapes._box(surface, size, Vector3(x, -0.25, z), Vector3(0.086, 0.49, 0.09))
			shapes._box(surface, size, Vector3(0, 0.01, 0), Vector3(0.96, 0.08, 0.84))
			shapes._box(surface, size, Vector3(0, 0.167, -0.11), Vector3(0.65, 0.27, 0.58))
			_taper(surface, shapes, size, Vector3(0, 0.36, -0.10), Vector3(0.98, 0.255, 0.78), 0.0, 4)
			_beam(surface, shapes, size, Vector3(0.16, -0.46, 0.44), Vector3(0.16, 0.0, 0.32), 0.10)
		"model_cooling_tower":
			_radial(surface, shapes, size, Vector3.ZERO, Vector3.ONE, [
				Vector2(0, -0.49), Vector2(0.49, -0.49), Vector2(0.40, -0.35),
				Vector2(0.32, -0.08), Vector2(0.29, 0.20), Vector2(0.33, 0.46),
				Vector2(0.28, 0.46), Vector2(0.245, 0.20), Vector2(0.25, -0.045),
				Vector2(0, -0.045),
			], 12)
		"model_tipi":
			_taper(surface, shapes, size, Vector3(0, -0.09, 0), Vector3(0.99, 0.80, 0.98), 0.13, 8)
			for x in [-0.09, 0.09]:
				_beam(surface, shapes, size, Vector3(0, 0.20, 0), Vector3(x, 0.47, 0.04), 0.033)
			_beam(surface, shapes, size, Vector3(0, -0.47, 0.43), Vector3(0, -0.07, 0.28), 0.13)
		"model_amphitheater":
			_radial(surface, shapes, size, Vector3(0, 0, 0.22), Vector3(1, 1, 1.33), [
				Vector2(0, -0.49), Vector2(0.49, -0.49), Vector2(0.49, 0.39),
				Vector2(0.39, 0.39), Vector2(0.39, 0.173), Vector2(0.29, 0.173),
				Vector2(0.29, -0.055), Vector2(0.18, -0.055), Vector2(0.18, -0.28),
				Vector2(0, -0.28),
			], 9, PI)
			shapes._box(surface, size, Vector3(0, -0.36, 0.32), Vector3(0.9, 0.26, 0.33))
		"model_triumphal_arch":
			for x in [-0.33, 0.33]:
				shapes._box(surface, size, Vector3(x, -0.24, 0), Vector3(0.30, 0.51, 0.84))
				shapes._box(surface, size, Vector3(x, -0.435, 0), Vector3(0.33, 0.12, 0.99))
			_arch(surface, shapes, size)
			shapes._box(surface, size, Vector3(0, 0.35, 0), Vector3(0.99, 0.15, 0.95))
			shapes._box(surface, size, Vector3(0, 0.46, 0), Vector3(0.84, 0.07, 0.77))
		"model_fountain":
			_radial(surface, shapes, size, Vector3(0, -0.225, 0), Vector3(0.995, 0.55, 0.995), [
				Vector2(0, -0.5), Vector2(0.39, -0.5), Vector2(0.5, 0.43),
				Vector2(0.40, 0.43), Vector2(0.33, -0.15), Vector2(0, -0.15),
			], 8)
			shapes._cylinder(surface, size, Vector3(0, 0.01, 0), Vector3(0.23, 0.60, 0.23), 6)
			_taper(surface, shapes, size, Vector3(0, 0.27, 0), Vector3(0.58, 0.25, 0.58), 0.35, 8, true)
			_taper(surface, shapes, size, Vector3(0, 0.414, 0), Vector3(0.17, 0.15, 0.17), 0.0, 6)
		"model_obelisk":
			shapes._box(surface, size, Vector3(0, -0.441, 0), Vector3(0.99, 0.11, 0.99))
			shapes._box(surface, size, Vector3(0, -0.342, 0), Vector3(0.72, 0.095, 0.72))
			_taper(surface, shapes, size, Vector3(0, 0.038, 0), Vector3(0.53, 0.67, 0.53), 0.63, 4)
			_taper(surface, shapes, size, Vector3(0, 0.43, 0), Vector3(0.335, 0.126, 0.335), 0.0, 4)
		"model_volcano":
			_radial(surface, shapes, size, Vector3.ZERO, Vector3.ONE, [
				Vector2(0, -0.48), Vector2(0.49, -0.48), Vector2(0.42, -0.29),
				Vector2(0.31, 0.05), Vector2(0.21, 0.48), Vector2(0.13, 0.43),
				Vector2(0.09, 0.13), Vector2(0, 0.13),
			], 9)
			_beam(surface, shapes, size, Vector3(0, 0.45, 0.19), Vector3(0.027, 0, 0.32), 0.067)
			_beam(surface, shapes, size, Vector3(0.027, 0, 0.32), Vector3(-0.045, -0.34, 0.43), 0.075)
		"model_waterfall":
			_taper(surface, shapes, size, Vector3(0, -0.39, 0), Vector3(0.98, 0.21, 0.97), 0.85, 7)
			_taper(surface, shapes, size, Vector3(-0.21, -0.04, -0.15), Vector3(0.52, 0.90, 0.68), 0.79, 6)
			_taper(surface, shapes, size, Vector3(0.21, -0.04, -0.12), Vector3(0.49, 0.84, 0.63), 0.76, 6)
			shapes._box(surface, size, Vector3(0, 0.07, 0.18), Vector3(0.24, 0.65, 0.14))
			shapes._box(surface, size, Vector3(0, -0.30, 0.29), Vector3(0.33, 0.14, 0.41))
		"model_dolmen":
			for x in [-0.31, 0.28]:
				_taper(surface, shapes, size, Vector3(x, -0.12, 0), Vector3(0.27, 0.74, 0.59), 0.77, 5)
			_taper(surface, shapes, size, Vector3(0, 0.348, 0), Vector3(0.98, 0.28, 0.99), 0.89, 7)
		_:
			return false
	return true

static func _taper(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, top_ratio: float, sides: int, invert := false) -> void:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = top_ratio * 0.5
	mesh.bottom_radius = 0.5
	mesh.radial_segments = sides
	mesh.rings = 0
	var rotation := Basis(Vector3.RIGHT, PI) if invert else Basis.IDENTITY
	if sides == 4:
		scale.x *= sqrt(2.0)
		scale.z *= sqrt(2.0)
		# Align the diamond-shaped cross section before sizing a rectangular roof.
		rotation = rotation * Basis.from_scale(scale) * Basis(Vector3.UP, PI / 4)
		scale = Vector3.ONE
	shapes._append(surface, mesh, size, center, scale, rotation)

static func _turned_box(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, angle: float) -> void:
	shapes._append(surface, BoxMesh.new(), size, center, scale, Basis(Vector3.BACK, angle))

static func _beam(surface: SurfaceTool, shapes: Script, size: Vector3, start: Vector3, finish: Vector3, width: float) -> void:
	var direction := finish - start
	var rotation := Basis(Quaternion(Vector3.UP, direction.normalized())) * Basis(Vector3.RIGHT, -PI / 2)
	shapes._append(surface, PrismMesh.new(), size, (start + finish) * 0.5, Vector3(width, width, direction.length()), rotation)

static func _gable(surface: SurfaceTool, shapes: Script, size: Vector3, eave: float, ridge: float, half_width: float, depth: float) -> void:
	var height := ridge - eave
	var length := Vector2(half_width, height).length()
	var angle := atan2(height, half_width)
	for side in [-1, 1]:
		var center := Vector3(side * half_width * 0.5, eave + height * 0.5, 0)
		_turned_box(surface, shapes, size, center, Vector3(length, 0.065, depth), -side * angle)

static func _arch(surface: SurfaceTool, shapes: Script, size: Vector3) -> void:
	var builder := _builder()
	for segment in 8:
		var angle := PI * segment / 8.0
		var next := PI * (segment + 1) / 8.0
		var a := Vector3(0.18 * cos(angle), 0.025 + 0.22 * sin(angle), 0.42)
		var b := Vector3(0.18 * cos(next), 0.025 + 0.22 * sin(next), 0.42)
		var c := Vector3(0.48 * cos(next), 0.025 + 0.29 * sin(next), 0.42)
		var d := Vector3(0.48 * cos(angle), 0.025 + 0.29 * sin(angle), 0.42)
		var depth := Vector3(0, 0, -0.84)
		_quad(builder, a, b, c, d)
		_quad(builder, d + depth, c + depth, b + depth, a + depth)
		_quad(builder, a + depth, b + depth, b, a)
		_quad(builder, d, c, c + depth, d + depth)
	_commit(surface, shapes, size, builder, Vector3.ZERO, Vector3.ONE)

static func _radial(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, profile: Array[Vector2], sides: int, arc := TAU) -> void:
	var builder := _builder()
	for segment in sides:
		var direction := _direction(arc * float(segment) / sides)
		var next := _direction(arc * float(segment + 1) / sides)
		for index in profile.size() - 1:
			var start := profile[index]
			var finish := profile[index + 1]
			var a := direction * start.x + Vector3.UP * start.y
			var b := next * start.x + Vector3.UP * start.y
			var c := next * finish.x + Vector3.UP * finish.y
			var d := direction * finish.x + Vector3.UP * finish.y
			if start.x > 0:
				_face(builder, a, c, b)
			if finish.x > 0:
				_face(builder, a, d, c)
	if arc < TAU:
		var triangles := Geometry2D.triangulate_polygon(PackedVector2Array(profile))
		for index in range(0, triangles.size(), 3):
			var a := profile[triangles[index]]
			var b := profile[triangles[index + 1]]
			var c := profile[triangles[index + 2]]
			_face(builder, Vector3(c.x, c.y, 0), Vector3(b.x, b.y, 0), Vector3(a.x, a.y, 0))
			var direction := _direction(arc)
			_face(builder, direction * a.x + Vector3.UP * a.y, direction * b.x + Vector3.UP * b.y, direction * c.x + Vector3.UP * c.y)
	_commit(surface, shapes, size, builder, center, scale)

static func _direction(angle: float) -> Vector3:
	return Vector3(cos(angle), 0, -sin(angle))

static func _builder() -> SurfaceTool:
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_smooth_group(-1)
	return builder

static func _commit(surface: SurfaceTool, shapes: Script, size: Vector3, builder: SurfaceTool, center: Vector3, scale: Vector3) -> void:
	builder.generate_normals()
	builder.index()
	shapes._append(surface, builder.commit(), size, center, scale)

static func _quad(builder: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, d: Vector3) -> void:
	_face(builder, a, b, c)
	_face(builder, a, c, d)

static func _face(builder: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	builder.add_vertex(a)
	builder.add_vertex(b)
	builder.add_vertex(c)
