extends RefCounted

const ITEMS := [
	{"type": "agate_geode_half", "name": "Половина агатовой жеоды с полостью", "size_m": Vector3(0.125, 0.073, 0.112), "mass_kg": 0.25},
	{"type": "cubic_pyrite_matrix", "name": "Кубы пирита на породе", "size_m": Vector3(0.097, 0.086, 0.083), "mass_kg": 0.24},
	{"type": "octahedral_fluorite_specimen", "name": "Сросток октаэдров флюорита", "size_m": Vector3(0.089, 0.073, 0.087), "mass_kg": 0.17},
	{"type": "gypsum_desert_rose", "name": "Гипсовая роза пустыни", "size_m": Vector3(0.12, 0.09, 0.10), "mass_kg": 0.16},
	{"type": "columnar_basalt_model", "name": "Модель шестигранных столбов базальта", "size_m": Vector3(0.143, 0.13, 0.106), "mass_kg": 0.23},
	{"type": "cleaved_slate_stack", "name": "Пачка расщеплённых пластин сланца", "size_m": Vector3(0.12, 0.038, 0.081), "mass_kg": 0.14},
	{"type": "banded_gneiss_slab", "name": "Срез складчатого гнейса", "size_m": Vector3(0.128, 0.068, 0.025), "mass_kg": 0.13},
	{"type": "conchoidal_obsidian_flake", "name": "Скол обсидиана с раковистыми уступами", "size_m": Vector3(0.092, 0.025, 0.078), "mass_kg": 0.06},
	{"type": "vesicular_pumice_chunk", "name": "Кусок пористой пемзы", "size_m": Vector3(0.097, 0.065, 0.081), "mass_kg": 0.037},
	{"type": "cross_bedded_sandstone_block", "name": "Косослоистый блок песчаника", "size_m": Vector3(0.137, 0.079, 0.073), "mass_kg": 0.19},
	{"type": "cave_speleothem_section", "name": "Модель пещеры со сталактитами и сталагмитами", "size_m": Vector3(0.16, 0.15, 0.096), "mass_kg": 0.18},
	{"type": "fault_displacement_teaching_block", "name": "Учебный блок с наклонным разломом", "size_m": Vector3(0.151, 0.098, 0.094), "mass_kg": 0.15},
	{"type": "subduction_trench_model", "name": "Макет океанического жёлоба и погружающейся плиты", "size_m": Vector3(0.18, 0.084, 0.098), "mass_kg": 0.17},
	{"type": "manganese_dendrite_tile", "name": "Плитка с ветвистыми дендритами марганца", "size_m": Vector3(0.11, 0.019, 0.114), "mass_kg": 0.088},
	{"type": "porcelain_streak_plate", "name": "Фарфоровая пластинка для определения цвета черты", "size_m": Vector3(0.092, 0.014, 0.054), "mass_kg": 0.054},
	{"type": "mohs_hardness_pick_case", "name": "Футляр с наконечниками шкалы Мооса", "size_m": Vector3(0.132, 0.028, 0.097), "mass_kg": 0.10},
	{"type": "riffled_gold_pan", "name": "Лоток для промывки золота с рифлями", "size_m": Vector3(0.19, 0.063, 0.181), "mass_kg": 0.11},
	{"type": "stone_split_wedge_set", "name": "Клин и две щеки для раскола камня", "size_m": Vector3(0.078, 0.119, 0.045), "mass_kg": 0.15},
	{"type": "drill_core_sample_tray", "name": "Поддон с рядами бурового керна", "size_m": Vector3(0.18, 0.052, 0.123), "mass_kg": 0.27},
	{"type": "mechanical_seismograph_model", "name": "Миниатюра барабанного сейсмографа", "size_m": Vector3(0.146, 0.123, 0.093), "mass_kg": 0.16},
	{"type": "spring_rock_sample_grabber", "name": "Пружинный захват для каменных образцов", "size_m": Vector3(0.113, 0.091, 0.065), "mass_kg": 0.10},
	{"type": "karst_sinkhole_cross_section", "name": "Разрез карстовой воронки", "size_m": Vector3(0.142, 0.088, 0.13), "mass_kg": 0.18},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"agate_geode_half":
			_basin(surface, size, shapes, [Vector2(0, -0.46), Vector2(0.32, -0.36),
				Vector2(0.47, 0.02), Vector2(0.43, 0.37), Vector2(0.36, 0.26),
				Vector2(0.29, -0.02), Vector2(0, -0.14)], 9)
			for angle in [0.20, 1.33, 2.67, 4.20, 5.32]:
				shapes._cone(surface, size, Vector3(0.28 * cos(angle), 0.14, 0.28 * sin(angle)), Vector3(0.10, 0.28, 0.11))
		"cubic_pyrite_matrix":
			_chunk(surface, size, shapes, Vector3(0, -0.24, 0), Vector3(0.93, 0.48, 0.93))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.15, 0.18, 0.02), Vector3(0.44, 0.44, 0.43), Basis(Vector3.UP, 0.35))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.25, 0.11, -0.16), Vector3(0.29, 0.29, 0.29), Basis(Vector3.UP, -0.24))
			shapes._box(surface, size, Vector3(0.19, 0.02, 0.25), Vector3(0.21, 0.20, 0.21))
		"octahedral_fluorite_specimen":
			_octahedron(surface, size, shapes, Vector3(-0.08, 0.03, -0.05), Vector3(0.79, 0.87, 0.75), Basis(Vector3.UP, 0.22))
			_octahedron(surface, size, shapes, Vector3(0.24, -0.15, 0.16), Vector3(0.42, 0.58, 0.43), Basis(Vector3.BACK, 0.35))
			_octahedron(surface, size, shapes, Vector3(-0.24, -0.12, 0.24), Vector3(0.40, 0.48, 0.36), Basis(Vector3.RIGHT, -0.4))
		"gypsum_desert_rose":
			_chunk(surface, size, shapes, Vector3(0, -0.09, 0), Vector3(0.54, 0.57, 0.54))
			for petal in 6:
				var angle := TAU * petal / 6.0
				var tilt := Basis(Vector3.UP, angle) * Basis(Vector3.BACK, 0.78)
				shapes._append(surface, _chunk_mesh, size, Vector3(0.24 * cos(angle), 0.02, -0.24 * sin(angle)), Vector3(0.44, 0.10, 0.29), tilt)
			for petal in 3:
				var angle := TAU * (petal + 0.5) / 3.0
				shapes._append(surface, _chunk_mesh, size, Vector3(0.12 * cos(angle), 0.22, -0.12 * sin(angle)), Vector3(0.29, 0.08, 0.24), Basis(Vector3.UP, angle) * Basis(Vector3.BACK, 1.03))
		"columnar_basalt_model":
			for column: Vector3 in [Vector3(-0.30, 0.49, -0.16), Vector3(-0.02, 0.82, -0.19), Vector3(0.29, 0.66, -0.14), Vector3(-0.18, 0.74, 0.14), Vector3(0.13, 0.55, 0.17), Vector3(0.34, 0.36, 0.18)]:
				shapes._cylinder(surface, size, Vector3(column.x, -0.47 + column.y * 0.5, column.z), Vector3(0.29, column.y, 0.36), 6)
		"cleaved_slate_stack":
			for i in 4:
				shapes._append(surface, _prism_mesh, size, Vector3((i - 1) * 0.07, -0.32 + i * 0.23, -i * 0.025), Vector3(0.84 - i * 0.11, 0.15, 0.78 - i * 0.10), Basis(Vector3.UP, 0.11 * i - 0.06))
		"banded_gneiss_slab":
			shapes._append(surface, _prism_mesh, size, Vector3.ZERO, Vector3(0.99, 0.86, 0.76))
			for y in [-0.24, -0.07, 0.10, 0.27]:
				var stripe := [Vector3(-0.38, y, 0.32), Vector3(-0.16, y + 0.09, 0.40), Vector3(0.08, y - 0.06, 0.39), Vector3(0.39, y + 0.01, 0.28)]
				for i in range(1, stripe.size()):
					_bar(surface, size, shapes, stripe[i - 1], stripe[i], 0.054)
		"conchoidal_obsidian_flake":
			_chunk(surface, size, shapes, Vector3(0, -0.08, 0), Vector3(0.96, 0.64, 0.91))
			for i in 3:
				var w := 0.64 - i * 0.16
				shapes._append(surface, _prism_mesh, size, Vector3(0.13 - i * 0.08, 0.12 + i * 0.075, -0.13 + i * 0.071), Vector3(w, 0.24, w * 0.74), Basis(Vector3.UP, -0.24 + i * 0.13))
		"vesicular_pumice_chunk":
			_chunk(surface, size, shapes, Vector3(0, -0.20, 0), Vector3(0.89, 0.58, 0.88))
			for hole: Vector3 in [Vector3(-0.21, 0.14, -0.18), Vector3(0.16, 0.15, -0.22), Vector3(-0.10, 0.23, 0.14), Vector3(0.27, 0.07, 0.15)]:
				shapes._ring(surface, size, hole, Vector3(0.37, 0.42, 0.34))
			_chunk(surface, size, shapes, Vector3(-0.32, 0.01, 0.12), Vector3(0.32, 0.50, 0.52))
		"cross_bedded_sandstone_block":
			shapes._box(surface, size, Vector3(0, -0.08, -0.035), Vector3(0.96, 0.78, 0.83))
			for i in 5:
				_bar(surface, size, shapes, Vector3(-0.43, -0.40 + i * 0.12, 0.397), Vector3(0.44, -0.17 + i * 0.12, 0.397), 0.028)
			shapes._append(surface, _prism_mesh, size, Vector3(0, 0.29, -0.025), Vector3(0.93, 0.35, 0.82))
		"cave_speleothem_section":
			for y in [-0.40, 0.40]:
				shapes._append(surface, _prism_mesh, size, Vector3(0, y, 0), Vector3(0.96, 0.18, 0.92))
			shapes._box(surface, size, Vector3(0, 0, -0.39), Vector3(0.74, 0.81, 0.17))
			shapes._cone(surface, size, Vector3(-0.25, 0.15, 0.13), Vector3(0.26, 0.37, 0.27), false, true)
			shapes._cone(surface, size, Vector3(0.19, 0.24, 0.10), Vector3(0.22, 0.26, 0.23), false, true)
			shapes._cone(surface, size, Vector3(0.16, -0.13, 0.19), Vector3(0.34, 0.42, 0.33))
			shapes._cone(surface, size, Vector3(-0.29, -0.255, 0.09), Vector3(0.19, 0.19, 0.20))
		"fault_displacement_teaching_block":
			var left: Array[Vector2] = [Vector2(-0.49, -0.47), Vector2(0.09, -0.47), Vector2(-0.055, 0.20), Vector2(-0.49, 0.20)]
			var right: Array[Vector2] = [Vector2(0.14, -0.39), Vector2(0.48, -0.39), Vector2(0.48, 0.46), Vector2(-0.04, 0.46)]
			_extrusion(surface, size, shapes, left, 0.85)
			_extrusion(surface, size, shapes, right, 0.88)
			for y in [-0.23, -0.03, 0.14]:
				_bar(surface, size, shapes, Vector3(-0.47, y, 0.435), Vector3(0.018 - y * 0.22, y, 0.435), 0.039)
				_bar(surface, size, shapes, Vector3(0.14 - y * 0.22, y + 0.20, 0.45), Vector3(0.47, y + 0.20, 0.45), 0.039)
		"subduction_trench_model":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.96, 0.20, 0.95))
			var ocean: Array[Vector2] = [Vector2(-0.46, 0.10), Vector2(-0.06, 0.10), Vector2(0.31, -0.29), Vector2(-0.40, -0.14)]
			var continent: Array[Vector2] = [Vector2(-0.015, 0.02), Vector2(0.14, 0.29), Vector2(0.47, 0.42), Vector2(0.47, -0.28)]
			_extrusion(surface, size, shapes, ocean, 0.85)
			_extrusion(surface, size, shapes, continent, 0.87)
			_bar(surface, size, shapes, Vector3(-0.42, 0.14, 0.12), Vector3(-0.10, 0.14, 0.12), 0.064)
		"manganese_dendrite_tile":
			shapes._append(surface, _prism_mesh, size, Vector3(0, -0.10, 0), Vector3(0.97, 0.70, 0.93))
			var root := Vector3(-0.25, 0.29, 0.28)
			for endpoint: Vector3 in [Vector3(-0.25, 0.29, -0.25), Vector3(0.12, 0.29, -0.30), Vector3(0.30, 0.29, 0.13)]:
				var bifurcation := root.lerp(endpoint, 0.62)
				_bar(surface, size, shapes, root, endpoint, 0.043)
				_bar(surface, size, shapes, bifurcation, bifurcation.lerp(endpoint, 0.73) + Vector3(0.09, 0, 0.12), 0.027)
				_bar(surface, size, shapes, bifurcation, bifurcation.lerp(endpoint, 0.73) - Vector3(0.09, 0, 0.12), 0.026)
		"porcelain_streak_plate":
			shapes._box(surface, size, Vector3(0, -0.13, 0), Vector3(0.97, 0.67, 0.89))
			shapes._box(surface, size, Vector3(0, 0.23, 0), Vector3(0.87, 0.15, 0.82))
			_bar(surface, size, shapes, Vector3(-0.26, 0.32, 0.23), Vector3(0.21, 0.33, -0.12), 0.042)
			_chunk(surface, size, shapes, Vector3(-0.27, 0.35, -0.14), Vector3(0.20, 0.28, 0.26))
		"mohs_hardness_pick_case":
			shapes._box(surface, size, Vector3(0, -0.23, 0), Vector3(0.96, 0.43, 0.95))
			for x in [-0.35, -0.11, 0.12, 0.35]:
				shapes._cylinder(surface, size, Vector3(x, 0.20, -0.05), Vector3(0.13, 0.35, 0.58), 6, false, true)
				shapes._append(surface, BoxMesh.new(), size, Vector3(x, 0.20, 0.31), Vector3(0.075, 0.16, 0.19), Basis(Vector3.UP, 0.25))
			shapes._box(surface, size, Vector3(0, 0, 0.42), Vector3(0.87, 0.41, 0.11))
		"riffled_gold_pan":
			_basin(surface, size, shapes, [Vector2(0, -0.43), Vector2(0.25, -0.43),
				Vector2(0.48, 0.33), Vector2(0.43, 0.34), Vector2(0.23, -0.20), Vector2(0, -0.20)], 10)
			for i in 3:
				var radius := 0.29 + i * 0.055
				_bar(surface, size, shapes, Vector3(-0.15, -0.05 + i * 0.14, -radius), Vector3(0.15, -0.05 + i * 0.14, -radius), 0.055)
		"stone_split_wedge_set":
			shapes._box(surface, size, Vector3(0, 0.21, -0.04), Vector3(0.26, 0.50, 0.61))
			shapes._cone(surface, size, Vector3(0, -0.20, -0.04), Vector3(0.24, 0.56, 0.56), false, true)
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.12, -0.44, 0.12), Vector3(side * 0.22, 0.16, 0.12), 0.11)
				_bar(surface, size, shapes, Vector3(side * 0.22, 0.16, 0.12), Vector3(side * 0.43, 0.23, 0.15), 0.11)
		"drill_core_sample_tray":
			shapes._box(surface, size, Vector3(0, -0.33, 0), Vector3(0.97, 0.29, 0.96))
			for z in [-0.35, 0, 0.35]:
				shapes._cylinder(surface, size, Vector3(-0.19, -0.03, z), Vector3(0.43, 0.46, 0.25), 7, true)
				shapes._cylinder(surface, size, Vector3(0.24, 0.03, z), Vector3(0.32, 0.44, 0.25), 7, true)
		"mechanical_seismograph_model":
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.96, 0.16, 0.93))
			shapes._cylinder(surface, size, Vector3(0.14, -0.18, 0.09), Vector3(0.58, 0.37, 0.48), 9, true)
			for x in [-0.20, 0.43]:
				shapes._box(surface, size, Vector3(x, -0.27, 0.09), Vector3(0.09, 0.21, 0.42))
			shapes._box(surface, size, Vector3(-0.36, 0.04, -0.24), Vector3(0.16, 0.79, 0.19))
			_bar(surface, size, shapes, Vector3(-0.36, 0.41, -0.24), Vector3(0.24, 0.41, -0.24), 0.063)
			_bar(surface, size, shapes, Vector3(0.24, 0.40, -0.23), Vector3(0.23, 0.04, -0.17), 0.047)
			shapes._box(surface, size, Vector3(0.23, 0.06, -0.17), Vector3(0.25, 0.22, 0.32))
		"spring_rock_sample_grabber":
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.36, 0.42, 0), Vector3(0, 0.01, 0), 0.135, 0.42)
				_bar(surface, size, shapes, Vector3(0, 0.01, 0), Vector3(-side * 0.36, -0.28, 0), 0.11, 0.51)
				_bar(surface, size, shapes, Vector3(-side * 0.36, -0.28, 0), Vector3(-side * 0.25, -0.45, 0), 0.095, 0.55)
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(0.21, 0.21, 0.78), 7, false, true)
		"karst_sinkhole_cross_section":
			_basin(surface, size, shapes, [Vector2(0, -0.45), Vector2(0.46, -0.45), Vector2(0.48, 0.36),
				Vector2(0.32, 0.44), Vector2(0.25, 0.22), Vector2(0.10, -0.13), Vector2(0, -0.30)], 7)
			for angle in [0.30, 2.38, 4.37]:
				_chunk(surface, size, shapes, Vector3(0.34 * cos(angle), 0.36, 0.34 * sin(angle)), Vector3(0.13, 0.16, 0.14))
		_:
			return false
	return true

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector3, to: Vector3, width: float, depth := -1.0) -> void:
	var direction := to - from
	var basis := Basis(Quaternion(Vector3.UP, direction.normalized()))
	shapes._append(surface, BoxMesh.new(), size, (from + to) * 0.5, Vector3(width, direction.length(), width if depth < 0 else depth), basis)

static func _chunk(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	shapes._append(surface, _chunk_mesh, size, center, scale, Basis(Vector3(0.64, 0.47, 0.61).normalized(), 0.19))

static var _chunk_mesh := _make_sphere()
static var _prism_mesh := _make_prism()

static func _make_sphere() -> SphereMesh:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 6
	mesh.rings = 2
	return mesh

static func _make_prism() -> CylinderMesh:
	var mesh := CylinderMesh.new()
	mesh.top_radius = 0.45
	mesh.bottom_radius = 0.50
	mesh.height = 1.0
	mesh.radial_segments = 6
	mesh.rings = 0
	return mesh

static func _octahedron(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, rotation: Basis) -> void:
	var points := [Vector3(0.5, 0, 0), Vector3(0, 0, 0.5), Vector3(-0.5, 0, 0), Vector3(0, 0, -0.5)]
	var geometry := SurfaceTool.new()
	geometry.begin(Mesh.PRIMITIVE_TRIANGLES)
	geometry.set_smooth_group(-1)
	for i in points.size():
		var a: Vector3 = points[i]
		var b: Vector3 = points[(i + 1) % points.size()]
		_triangle(geometry, a, b, Vector3(0, 0.5, 0))
		_triangle(geometry, b, a, Vector3(0, -0.5, 0))
	geometry.generate_normals()
	geometry.index()
	shapes._append(surface, geometry.commit(), size, center, scale, rotation)

static func _basin(surface: SurfaceTool, size: Vector3, shapes: Script, profile: Array[Vector2], sides: int) -> void:
	var geometry := SurfaceTool.new()
	geometry.begin(Mesh.PRIMITIVE_TRIANGLES)
	geometry.set_smooth_group(-1)
	for i in sides:
		var angle := TAU * i / sides
		var next := TAU * (i + 1) / sides
		for j in range(1, profile.size()):
			var low := profile[j - 1]
			var high := profile[j]
			var a := Vector3(low.x * cos(angle), low.y, low.x * sin(angle))
			var b := Vector3(low.x * cos(next), low.y, low.x * sin(next))
			var c := Vector3(high.x * cos(angle), high.y, high.x * sin(angle))
			var d := Vector3(high.x * cos(next), high.y, high.x * sin(next))
			if low.x > 0.0:
				_triangle(geometry, a, b, c)
			if high.x > 0.0:
				_triangle(geometry, b, d, c)
	geometry.generate_normals()
	geometry.index()
	shapes._append(surface, geometry.commit(), size, Vector3.ZERO, Vector3.ONE)

static func _extrusion(surface: SurfaceTool, size: Vector3, shapes: Script, outline: Array[Vector2], depth: float) -> void:
	var geometry := SurfaceTool.new()
	geometry.begin(Mesh.PRIMITIVE_TRIANGLES)
	geometry.set_smooth_group(-1)
	var half := depth * 0.5
	for i in range(1, outline.size() - 1):
		_triangle(geometry, _point(outline[0], half), _point(outline[i + 1], half), _point(outline[i], half))
		_triangle(geometry, _point(outline[0], -half), _point(outline[i], -half), _point(outline[i + 1], -half))
	for i in outline.size():
		var a := outline[i]
		var b := outline[(i + 1) % outline.size()]
		_triangle(geometry, _point(a, half), _point(b, -half), _point(a, -half))
		_triangle(geometry, _point(a, half), _point(b, half), _point(b, -half))
	geometry.generate_normals()
	geometry.index()
	shapes._append(surface, geometry.commit(), size, Vector3.ZERO, Vector3.ONE)

static func _point(point: Vector2, z: float) -> Vector3:
	return Vector3(point.x, point.y, z)

static func _triangle(geometry: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	geometry.add_vertex(a)
	geometry.add_vertex(b)
	geometry.add_vertex(c)
