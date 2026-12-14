extends RefCounted

const ITEMS := [
	{"type": "optical_rail_bench_model", "name": "Миниатюра оптической скамьи с каретками", "size_m": Vector3(0.255, 0.102, 0.073), "mass_kg": 0.19},
	{"type": "pinhole_camera_obscura", "name": "Камера-обскура с гармошкой и экраном", "size_m": Vector3(0.125, 0.095, 0.169), "mass_kg": 0.11},
	{"type": "newton_rings_apparatus_model", "name": "Миниатюра оправы для наблюдения колец Ньютона", "size_m": Vector3(0.097, 0.046, 0.10), "mass_kg": 0.087},
	{"type": "crossed_polarizer_stand", "name": "Стенд с квадратным и круглым поляризаторами", "size_m": Vector3(0.109, 0.121, 0.103), "mass_kg": 0.108},
	{"type": "semicircle_refraction_stage", "name": "Учебный полукруглый блок для преломления на шкале", "size_m": Vector3(0.128, 0.036, 0.107), "mass_kg": 0.135},
	{"type": "concave_mirror_yoke_model", "name": "Миниатюра вогнутого зеркала в поворотной вилке", "size_m": Vector3(0.124, 0.151, 0.084), "mass_kg": 0.13},
	{"type": "gridded_light_projection_screen", "name": "Клетчатый проекционный экран на стойке", "size_m": Vector3(0.119, 0.165, 0.074), "mass_kg": 0.093},
	{"type": "leaf_electroscope_model", "name": "Миниатюра листкового электроскопа", "size_m": Vector3(0.092, 0.146, 0.079), "mass_kg": 0.101},
	{"type": "tangent_galvanometer_model", "name": "Миниатюра тангенс-гальванометра с вертикальной катушкой", "size_m": Vector3(0.126, 0.147, 0.083), "mass_kg": 0.14},
	{"type": "graduated_lever_tower", "name": "Учебный рычаг со шкалой и двумя подвесами", "size_m": Vector3(0.181, 0.121, 0.059), "mass_kg": 0.102},
	{"type": "fixed_moving_pulley_tower", "name": "Учебная стойка с подвижным и неподвижным шкивами", "size_m": Vector3(0.095, 0.188, 0.076), "mass_kg": 0.119},
	{"type": "inclined_cart_track_model", "name": "Миниатюра наклонного рельса с тележкой", "size_m": Vector3(0.218, 0.083, 0.082), "mass_kg": 0.152},
	{"type": "three_direction_force_table", "name": "Круглый учебный стол для сложения сил", "size_m": Vector3(0.135, 0.086, 0.135), "mass_kg": 0.148},
	{"type": "ripple_tank_cutaway_model", "name": "Миниатюра волновой ванны с рядами гребней", "size_m": Vector3(0.163, 0.099, 0.126), "mass_kg": 0.134},
	{"type": "slotted_stroboscope_disk_model", "name": "Модель стробоскопического диска с прорезями", "size_m": Vector3(0.142, 0.151, 0.071), "mass_kg": 0.102},
	{"type": "floating_ball_column_model", "name": "Макет прозрачной трубы с парящим шариком", "size_m": Vector3(0.092, 0.156, 0.091), "mass_kg": 0.091},
	{"type": "magdeburg_hemispheres_model", "name": "Модель магдебургских полушарий с кольцами", "size_m": Vector3(0.16, 0.092, 0.095), "mass_kg": 0.101},
	{"type": "maxwell_axle_wheel_frame", "name": "Миниатюра колеса Максвелла на подвесах", "size_m": Vector3(0.11, 0.171, 0.089), "mass_kg": 0.112},
	{"type": "heat_conduction_bar_comparator", "name": "Стенд сравнения теплопроводности с четырьмя стержнями", "size_m": Vector3(0.158, 0.084, 0.117), "mass_kg": 0.153},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"optical_rail_bench_model":
			for z in [-0.29, 0.29]:
				shapes._box(surface, size, Vector3(0, -0.398, z), Vector3(0.98, 0.12, 0.10))
			for x in [-0.42, 0.42]:
				shapes._box(surface, size, Vector3(x, -0.45, 0), Vector3(0.095, 0.09, 0.92))
			for x in [-0.31, 0.17, 0.39]:
				shapes._box(surface, size, Vector3(x, -0.294, 0), Vector3(0.095, 0.11, 0.81))
				shapes._cylinder(surface, size, Vector3(x, -0.098, 0), Vector3(0.03, 0.34, 0.105), 6)
			_hoop(surface, size, shapes, Vector3(-0.31, 0.216, 0), Vector3(0.075, 0.52, 0.83), Basis(Vector3.BACK, PI / 2))
			shapes._box(surface, size, Vector3(0.17, 0.232, 0), Vector3(0.033, 0.47, 0.82))
			shapes._box(surface, size, Vector3(0.39, 0.208, 0), Vector3(0.055, 0.39, 0.50))
		"pinhole_camera_obscura":
			shapes._box(surface, size, Vector3(0, -0.035, -0.417), Vector3(0.66, 0.69, 0.14))
			for index in range(6):
				var scale := 0.63 + 0.064 * index
				var z := -0.335 + index * 0.13
				shapes._box(surface, size, Vector3(0, -0.035, z), Vector3(scale, scale * 0.866, 0.075))
			shapes._box(surface, size, Vector3(0, 0.052, 0.417), Vector3(0.97, 0.86, 0.14))
			shapes._box(surface, size, Vector3(0, 0.053, 0.496), Vector3(0.74, 0.65, 0.008))
			shapes._cylinder(surface, size, Vector3(0, -0.035, -0.477), Vector3(0.13, 0.16, 0.041), 6, false, true)
		"newton_rings_apparatus_model":
			shapes._cylinder(surface, size, Vector3(0, -0.357, 0), Vector3(0.89, 0.27, 0.89), 10)
			_hoop(surface, size, shapes, Vector3(0, -0.022, 0), Vector3(0.84, 0.94, 0.84))
			for index in range(3):
				var angle := TAU * index / 3.0
				var x := cos(angle) * 0.38
				var z := sin(angle) * 0.38
				shapes._cylinder(surface, size, Vector3(x, 0.013, z), Vector3(0.081, 0.64, 0.081), 6)
				shapes._cylinder(surface, size, Vector3(x, 0.328, z), Vector3(0.20, 0.23, 0.20), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.145, 0), Vector3(0.68, 0.079, 0.68), 10)
		"crossed_polarizer_stand":
			shapes._box(surface, size, Vector3(0, -0.431, 0), Vector3(0.93, 0.133, 0.94))
			for z in [-0.255, 0.29]:
				shapes._box(surface, size, Vector3(0, -0.208, z), Vector3(0.106, 0.37, 0.095))
			_hoop(surface, size, shapes, Vector3(0, 0.19, 0.29), Vector3(0.66, 0.59, 0.15), Basis(Vector3.RIGHT, PI / 2))
			shapes._box(surface, size, Vector3(0.37, 0.209, 0.29), Vector3(0.193, 0.115, 0.17))
			_tilt(surface, size, shapes, Vector3(0, 0.165, -0.245), Vector3(0.53, 0.52, 0.087), Vector3.BACK, 0.31)
		"semicircle_refraction_stage":
			shapes._cylinder(surface, size, Vector3(0, -0.323, 0), Vector3(0.98, 0.33, 0.98), 12)
			shapes._append(surface, _half_disk(), size, Vector3(0.017, 0.10, 0), Vector3(0.72, 0.46, 0.66))
			for index in range(5):
				var angle := (index - 2) * 0.54
				var direction := Basis(Vector3.UP, angle)
				shapes._append(surface, BoxMesh.new(), size, direction * Vector3(0.398, -0.108, 0), Vector3(0.091, 0.095, 0.035), direction)
		"concave_mirror_yoke_model":
			shapes._cylinder(surface, size, Vector3(0, -0.426, 0), Vector3(0.82, 0.14, 0.95), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.243, 0), Vector3(0.13, 0.30, 0.19), 6)
			shapes._box(surface, size, Vector3(0, -0.134, 0), Vector3(0.86, 0.075, 0.17))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.41, 0.049, 0), Vector3(0.082, 0.37, 0.17))
			shapes._cylinder(surface, size, Vector3(0, 0.166, -0.056), Vector3(0.75, 0.61, 0.16), 10, false, true)
			_hoop(surface, size, shapes, Vector3(0, 0.166, 0.046), Vector3(0.74, 0.61, 0.54), Basis(Vector3.RIGHT, PI / 2))
		"gridded_light_projection_screen":
			shapes._box(surface, size, Vector3(0, -0.42, 0), Vector3(0.84, 0.15, 0.93))
			shapes._cylinder(surface, size, Vector3(0, -0.232, -0.084), Vector3(0.133, 0.35, 0.21), 6)
			shapes._box(surface, size, Vector3(0, 0.19, -0.084), Vector3(0.99, 0.60, 0.11))
			for index in range(3):
				var offset := index - 1
				shapes._box(surface, size, Vector3(offset * 0.24, 0.19, -0.023), Vector3(0.017, 0.49, 0.027))
				shapes._box(surface, size, Vector3(0, 0.19 + offset * 0.135, -0.016), Vector3(0.84, 0.015, 0.027))
		"leaf_electroscope_model":
			shapes._cylinder(surface, size, Vector3(0, -0.432, 0), Vector3(0.96, 0.13, 0.96), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.294, 0), Vector3(0.87, 0.09, 0.89), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.383, 0), Vector3(0.10, 0.19, 0.10), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.452, 0), Vector3(0.43, 0.093, 0.43), 9)
			for index in range(3):
				var angle := TAU * index / 3.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.40, -0.056, sin(angle) * 0.40), Vector3(0.057, 0.70, 0.057))
			shapes._cylinder(surface, size, Vector3(0, 0.181, 0), Vector3(0.045, 0.22, 0.043), 6)
			for side in [-1, 1]:
				_tilt(surface, size, shapes, Vector3(side * 0.097, -0.096, 0), Vector3(0.10, 0.33, 0.08), Vector3.BACK, side * 0.36)
		"tangent_galvanometer_model":
			shapes._box(surface, size, Vector3(0, -0.435, 0), Vector3(0.95, 0.123, 0.96))
			shapes._box(surface, size, Vector3(0, -0.346, -0.064), Vector3(0.25, 0.16, 0.20))
			_hoop(surface, size, shapes, Vector3(0, 0.069, -0.069), Vector3(0.90, 0.84, 0.46), Basis(Vector3.RIGHT, PI / 2))
			shapes._box(surface, size, Vector3(0, 0.134, 0.098), Vector3(0.62, 0.052, 0.22))
			shapes._cylinder(surface, size, Vector3(0, 0.177, 0.12), Vector3(0.29, 0.09, 0.64), 8)
			shapes._box(surface, size, Vector3(0, 0.23, 0.12), Vector3(0.21, 0.025, 0.041), -0.55)
		"graduated_lever_tower":
			shapes._box(surface, size, Vector3(0, -0.434, 0), Vector3(0.89, 0.116, 0.91))
			shapes._box(surface, size, Vector3(0, -0.17, -0.06), Vector3(0.072, 0.49, 0.24))
			shapes._box(surface, size, Vector3(0, 0.14, 0), Vector3(0.94, 0.102, 0.26))
			for index in range(5):
				shapes._box(surface, size, Vector3(-0.32 + index * 0.16, 0.14, 0.147), Vector3(0.018, 0.073, 0.09))
			for x in [-0.31, 0.41]:
				shapes._box(surface, size, Vector3(x, -0.043, 0), Vector3(0.025, 0.32, 0.067))
				shapes._cylinder(surface, size, Vector3(x, -0.248, 0), Vector3(0.12, 0.15, 0.48), 8)
		"fixed_moving_pulley_tower":
			shapes._box(surface, size, Vector3(0, -0.431, 0), Vector3(0.96, 0.121, 0.85))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.43, -0.005, -0.14), Vector3(0.086, 0.88, 0.13))
			shapes._box(surface, size, Vector3(0, 0.448, -0.14), Vector3(0.94, 0.078, 0.16))
			for index in range(2):
				var offset := index - 0.5
				shapes._cylinder(surface, size, Vector3(offset * 0.28, 0.03 + offset * 0.55, -0.12), Vector3(0.30, 0.171, 0.24), 10, false, true)
			shapes._box(surface, size, Vector3(-0.29, 0.106, -0.12), Vector3(0.027, 0.56, 0.031))
			shapes._box(surface, size, Vector3(0.015, 0.06, -0.12), Vector3(0.031, 0.47, 0.034))
			shapes._box(surface, size, Vector3(0.294, 0.019, -0.12), Vector3(0.026, 0.61, 0.032))
		"inclined_cart_track_model":
			shapes._box(surface, size, Vector3(0, -0.445, 0), Vector3(0.96, 0.091, 0.83))
			shapes._box(surface, size, Vector3(-0.36, -0.183, 0), Vector3(0.102, 0.45, 0.71))
			for z in [-0.30, 0.30]:
				_tilt(surface, size, shapes, Vector3(0, -0.06, z), Vector3(0.94, 0.078, 0.108), Vector3.BACK, -0.59)
			shapes._box(surface, size, Vector3(-0.161, 0.28, 0), Vector3(0.281, 0.122, 0.69))
			for side in [-1, 1]:
				for x in [-0.24, -0.09]:
					shapes._cylinder(surface, size, Vector3(x, 0.193 - x * 0.26, side * 0.319), Vector3(0.073, 0.162, 0.12), 7, false, true)
		"three_direction_force_table":
			shapes._cylinder(surface, size, Vector3(0, -0.421, 0), Vector3(0.69, 0.15, 0.69), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.127, 0), Vector3(0.18, 0.51, 0.18), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.143, 0), Vector3(0.94, 0.17, 0.94), 12)
			for index in range(3):
				var angle := TAU * index / 3.0
				var rotation := Basis(Vector3.UP, angle)
				shapes._append(surface, BoxMesh.new(), size, rotation * Vector3(0.257, 0.242, 0), Vector3(0.427, 0.029, 0.037), rotation)
				shapes._cylinder(surface, size, rotation * Vector3(0.41, 0.293, 0), Vector3(0.129, 0.103, 0.129), 7)
				shapes._cylinder(surface, size, rotation * Vector3(0.421, -0.042, 0), Vector3(0.110, 0.283, 0.110), 6)
		"ripple_tank_cutaway_model":
			shapes._box(surface, size, Vector3(0, -0.208, 0), Vector3(0.98, 0.10, 0.94))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.443, 0.03, 0), Vector3(0.09, 0.42, 0.93))
				shapes._box(surface, size, Vector3(0, 0.03, side * 0.43), Vector3(0.80, 0.42, 0.08))
			for index in range(5):
				var x := -0.309 + index * 0.151
				shapes._box(surface, size, Vector3(x, -0.13 + 0.01 * index, 0), Vector3(0.043, 0.099, 0.66))
			shapes._box(surface, size, Vector3(-0.268, 0.343, -0.065), Vector3(0.12, 0.095, 0.72))
			shapes._box(surface, size, Vector3(-0.342, 0.096, -0.297), Vector3(0.06, 0.42, 0.059))
		"slotted_stroboscope_disk_model":
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.78, 0.10, 0.91))
			shapes._box(surface, size, Vector3(0, -0.197, -0.09), Vector3(0.10, 0.43, 0.16))
			shapes._cylinder(surface, size, Vector3(0, 0.075, -0.03), Vector3(0.53, 0.49, 0.15), 10, false, true)
			for index in range(10):
				var angle := TAU * index / 10.0
				var rotation := Basis(Vector3.BACK, angle)
				shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.075, -0.03) + rotation * Vector3(0.304, 0, 0), Vector3(0.17, 0.115, 0.15), rotation)
		"floating_ball_column_model":
			shapes._cylinder(surface, size, Vector3(0, -0.406, 0), Vector3(0.93, 0.18, 0.93), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.284, 0), Vector3(0.58, 0.14, 0.58), 8)
			_hoop(surface, size, shapes, Vector3(0, 0.427, 0), Vector3(0.77, 0.31, 0.77))
			for index in range(3):
				var angle := TAU * index / 3.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.344, 0.085, sin(angle) * 0.344), Vector3(0.048, 0.68, 0.048))
			_oval(surface, size, shapes, Vector3(0.012, 0.17, -0.015), Vector3(0.50, 0.31, 0.51))
		"magdeburg_hemispheres_model":
			_oval(surface, size, shapes, Vector3(-0.07, 0, 0), Vector3(0.61, 0.86, 0.88))
			_oval(surface, size, shapes, Vector3(0.07, 0, 0), Vector3(0.61, 0.86, 0.88))
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.072, 0.94, 0.94), 10, true)
			for side in [-1, 1]:
				_hoop(surface, size, shapes, Vector3(side * 0.402, 0, 0), Vector3(0.19, 0.38, 0.27), Basis(Vector3.RIGHT, PI / 2))
		"maxwell_axle_wheel_frame":
			shapes._box(surface, size, Vector3(0, -0.435, 0), Vector3(0.95, 0.124, 0.89))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.409, -0.001, -0.159), Vector3(0.086, 0.902, 0.12))
				shapes._box(surface, size, Vector3(side * 0.29, 0.145, 0), Vector3(0.028, 0.55, 0.044))
			shapes._box(surface, size, Vector3(0, 0.436, -0.049), Vector3(0.94, 0.10, 0.30))
			shapes._cylinder(surface, size, Vector3(0, -0.137, 0), Vector3(0.74, 0.092, 0.12), 8, true)
			shapes._cylinder(surface, size, Vector3(0, -0.137, 0), Vector3(0.15, 0.41, 0.62), 10, true)
		"heat_conduction_bar_comparator":
			shapes._box(surface, size, Vector3(0, -0.425, 0), Vector3(0.96, 0.138, 0.90))
			shapes._box(surface, size, Vector3(-0.313, -0.11, 0), Vector3(0.14, 0.61, 0.89))
			for index in range(4):
				var z := -0.315 + index * 0.21
				var y := 0.13 - index * 0.11
				shapes._cylinder(surface, size, Vector3(0.034, y, z), Vector3(0.76, 0.093, 0.103), 6, true)
				shapes._cylinder(surface, size, Vector3(0.371, y, z), Vector3(0.23, 0.145, 0.151), 7, true)
		_:
			return false
	return true

static func _tilt(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, axis: Vector3, angle: float) -> void:
	shapes._append(surface, BoxMesh.new(), size, center, scale, Basis(axis, angle))

static func _hoop(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, rotation := Basis.IDENTITY) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.37
	mesh.outer_radius = 0.50
	mesh.rings = 8
	mesh.ring_segments = 4
	shapes._append(surface, mesh, size, center, (rotation.inverse() * scale).abs(), rotation)

static func _oval(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 2
	shapes._append(surface, mesh, size, center, scale)

static func _half_disk() -> ArrayMesh:
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_smooth_group(-1)
	var rim: Array[Vector3] = []
	for index in range(7):
		var angle := PI / 2.0 + PI * index / 6.0
		rim.append(Vector3(cos(angle) * 0.5, 0, sin(angle) * 0.5))
	var top := Vector3(0, 0.5, 0)
	var bottom := -top
	for index in range(rim.size()):
		var a := rim[index]
		var b := rim[(index + 1) % rim.size()]
		for vertex in [a + top, b + bottom, b + top, a + top, a + bottom, b + bottom]:
			builder.add_vertex(vertex)
		if index < rim.size() - 1:
			for vertex in [top, a + top, b + top, bottom, b + bottom, a + bottom]:
				builder.add_vertex(vertex)
	builder.generate_normals()
	builder.index()
	return builder.commit()
