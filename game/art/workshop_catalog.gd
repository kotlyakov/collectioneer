extends RefCounted

const ITEMS := [
	{"type": "rubber_mallet", "name": "Резиновая киянка", "size_m": Vector3(0.23, 0.051, 0.102), "mass_kg": 0.29},
	{"type": "adjustable_wrench", "name": "Разводной ключ", "size_m": Vector3(0.175, 0.018, 0.054), "mass_kg": 0.19},
	{"type": "combination_pliers", "name": "Пассатижи", "size_m": Vector3(0.163, 0.020, 0.063), "mass_kg": 0.16},
	{"type": "hex_key", "name": "Шестигранный ключ", "size_m": Vector3(0.084, 0.006, 0.029), "mass_kg": 0.022},
	{"type": "hand_saw", "name": "Ножовка по дереву", "size_m": Vector3(0.29, 0.021, 0.092), "mass_kg": 0.22},
	{"type": "block_plane", "name": "Ручной рубанок", "size_m": Vector3(0.161, 0.073, 0.056), "mass_kg": 0.47},
	{"type": "c_clamp", "name": "Винтовая струбцина", "size_m": Vector3(0.106, 0.025, 0.088), "mass_kg": 0.24},
	{"type": "bench_vise", "name": "Настольные тиски", "size_m": Vector3(0.119, 0.098, 0.097), "mass_kg": 0.66},
	{"type": "spirit_level", "name": "Пузырьковый уровень", "size_m": Vector3(0.234, 0.019, 0.049), "mass_kg": 0.14},
	{"type": "tape_measure", "name": "Рулетка", "size_m": Vector3(0.115, 0.034, 0.059), "mass_kg": 0.12},
	{"type": "vernier_caliper", "name": "Штангенциркуль", "size_m": Vector3(0.178, 0.012, 0.069), "mass_kg": 0.12},
	{"type": "outside_micrometer", "name": "Микрометр", "size_m": Vector3(0.126, 0.023, 0.064), "mass_kg": 0.13},
	{"type": "try_square", "name": "Столярный угольник", "size_m": Vector3(0.184, 0.017, 0.108), "mass_kg": 0.096},
	{"type": "wheel_marking_gauge", "name": "Разметочный рейсмус", "size_m": Vector3(0.158, 0.049, 0.049), "mass_kg": 0.118},
	{"type": "plumb_bob", "name": "Строительный отвес", "size_m": Vector3(0.035, 0.079, 0.035), "mass_kg": 0.13},
	{"type": "long_spout_oiler", "name": "Ручная маслёнка", "size_m": Vector3(0.151, 0.076, 0.054), "mass_kg": 0.106},
	{"type": "hand_brace", "name": "Коловорот", "size_m": Vector3(0.226, 0.045, 0.115), "mass_kg": 0.37},
	{"type": "caulk_applicator", "name": "Дозатор герметика", "size_m": Vector3(0.26, 0.126, 0.057), "mass_kg": 0.31},
	{"type": "chalk_line_reel", "name": "Отбивочный шнур", "size_m": Vector3(0.102, 0.034, 0.065), "mass_kg": 0.10},
	{"type": "wire_brush", "name": "Металлическая щётка", "size_m": Vector3(0.16, 0.030, 0.036), "mass_kg": 0.063},
	{"type": "sanding_block", "name": "Шлифовальный брусок", "size_m": Vector3(0.12, 0.045, 0.064), "mass_kg": 0.082},
	{"type": "suction_lifter", "name": "Присоска для стекла", "size_m": Vector3(0.092, 0.060, 0.092), "mass_kg": 0.101},
	{"type": "soldering_iron", "name": "Паяльник", "size_m": Vector3(0.203, 0.024, 0.043), "mass_kg": 0.105},
	{"type": "contour_gauge", "name": "Профильный шаблон", "size_m": Vector3(0.136, 0.018, 0.069), "mass_kg": 0.081},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"rubber_mallet":
			shapes._box(surface, size, Vector3(-0.15, 0, 0), Vector3(0.69, 0.60, 0.25))
			shapes._cylinder(surface, size, Vector3(0.30, 0, 0), Vector3(0.38, 0.83, 0.77), 8, false, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(0.30, 0, side * 0.419), Vector3(0.398, 0.99, 0.155), 8, false, true)
		"adjustable_wrench":
			_profile(surface, size, shapes, [
				Vector2(-0.49, -0.10), Vector2(0.09, -0.16), Vector2(0.20, -0.47),
				Vector2(0.48, -0.38), Vector2(0.495, -0.22), Vector2(0.32, -0.13),
				Vector2(0.31, 0.18), Vector2(0.49, 0.24), Vector2(0.45, 0.48),
				Vector2(0.23, 0.49), Vector2(0.09, 0.19), Vector2(-0.49, 0.10),
			], 0, 0.70)
			shapes._cylinder(surface, size, Vector3(0.235, 0, 0.20), Vector3(0.11, 0.98, 0.21), 8, false, true)
			for z in [0.163, 0.233]:
				shapes._box(surface, size, Vector3(0.23, 0.46, z), Vector3(0.092, 0.07, 0.018))
		"combination_pliers":
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector2(-0.455, side * 0.39), Vector2(0.07, side * 0.049), 0.14, 0.70)
				_profile(surface, size, shapes, [
					Vector2(0.06, side * 0.02), Vector2(0.24, side * 0.025),
					Vector2(0.47, side * 0.064), Vector2(0.495, side * 0.19),
					Vector2(0.32, side * 0.25), Vector2(0.06, side * 0.15),
				], 0, 0.54)
			shapes._cylinder(surface, size, Vector3(0.09, 0, 0), Vector3(0.18, 0.98, 0.35), 8)
		"hex_key":
			shapes._cylinder(surface, size, Vector3(-0.04, 0, 0.35), Vector3(0.90, 0.97, 0.28), 6, true)
			shapes._cylinder(surface, size, Vector3(-0.45, 0, -0.004), Vector3(0.095, 0.97, 0.98), 6, false, true)
		"hand_saw":
			var blade := PackedVector2Array([Vector2(-0.22, -0.36), Vector2(0.495, -0.21), Vector2(0.48, 0.21)])
			for tooth in range(7, -1, -1):
				var x := -0.20 + tooth * 0.085
				var z := 0.47 - tooth * 0.030
				blade.append(Vector2(x + 0.044, z))
				blade.append(Vector2(x, z - 0.105))
			blade.append(Vector2(-0.23, 0.38))
			_profile(surface, size, shapes, blade, 0, 0.19)
			shapes._box(surface, size, Vector3(-0.445, 0, 0.015), Vector3(0.10, 0.98, 0.70))
			shapes._box(surface, size, Vector3(-0.23, 0, 0.01), Vector3(0.10, 0.80, 0.86))
			for z in [-0.39, 0.40]:
				shapes._box(surface, size, Vector3(-0.33, 0, z), Vector3(0.223, 0.84, 0.14))
		"block_plane":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.99, 0.21, 0.99))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.05, -0.17, side * 0.42), Vector3(0.86, 0.25, 0.14))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.076, -0.05, 0), Vector3(0.33, 0.11, 0.75), Basis(Vector3.BACK, 0.65))
			shapes._cylinder(surface, size, Vector3(0.34, -0.04, 0), Vector3(0.14, 0.50, 0.42), 8)
			shapes._cylinder(surface, size, Vector3(0.34, 0.28, 0), Vector3(0.21, 0.18, 0.53), 8)
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.28, 0.10, 0), Vector3(0.15, 0.74, 0.37), Basis(Vector3.BACK, 0.24))
		"c_clamp":
			_profile(surface, size, shapes, [
				Vector2(0.40, -0.48), Vector2(0.46, -0.23), Vector2(-0.27, -0.24),
				Vector2(-0.32, 0.20), Vector2(-0.22, 0.28), Vector2(0.29, 0.29),
				Vector2(0.29, 0.49), Vector2(-0.31, 0.49), Vector2(-0.49, 0.32),
				Vector2(-0.49, -0.30), Vector2(-0.32, -0.48),
			], 0, 0.90)
			shapes._cylinder(surface, size, Vector3(0.28, 0, -0.15), Vector3(0.084, 0.47, 0.55), 6, false, true)
			shapes._cylinder(surface, size, Vector3(0.28, 0, 0.091), Vector3(0.21, 0.58, 0.065), 6, false, true)
			shapes._box(surface, size, Vector3(0.28, 0, -0.43), Vector3(0.43, 0.34, 0.051))
		"bench_vise":
			shapes._box(surface, size, Vector3(-0.045, -0.405, 0), Vector3(0.86, 0.18, 0.99))
			shapes._cylinder(surface, size, Vector3(-0.085, -0.21, 0), Vector3(0.61, 0.24, 0.87), 8)
			shapes._box(surface, size, Vector3(-0.04, 0.01, 0), Vector3(0.76, 0.27, 0.58))
			for x in [-0.36, 0.19]:
				shapes._box(surface, size, Vector3(x, 0.24, 0), Vector3(0.22, 0.45, 0.83))
				shapes._box(surface, size, Vector3(x, 0.45, 0), Vector3(0.27, 0.085, 0.86))
			shapes._cylinder(surface, size, Vector3(0.401, -0.008, 0), Vector3(0.177, 0.17, 0.22), 6, true)
			shapes._box(surface, size, Vector3(0.44, -0.016, 0), Vector3(0.055, 0.055, 0.79), 0.06)
		"spirit_level":
			for z in [-0.381, 0.381]:
				shapes._box(surface, size, Vector3(0, 0, z), Vector3(0.99, 0.94, 0.228))
			for x in [-0.404, 0.404]:
				shapes._box(surface, size, Vector3(x, 0, 0), Vector3(0.18, 0.94, 0.58))
			shapes._box(surface, size, Vector3(-0.20, 0, 0), Vector3(0.15, 0.94, 0.60))
			shapes._box(surface, size, Vector3(0.22, 0, 0), Vector3(0.12, 0.94, 0.60))
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.257, 0.74, 0.22), 6, true)
			shapes._cylinder(surface, size, Vector3(0.305, 0, 0), Vector3(0.064, 0.74, 0.58), 6, false, true)
		"tape_measure":
			shapes._cylinder(surface, size, Vector3(-0.176, -0.020, 0), Vector3(0.638, 0.91, 0.99), 10)
			shapes._box(surface, size, Vector3(-0.086, 0, 0.15), Vector3(0.49, 0.96, 0.69))
			shapes._box(surface, size, Vector3(0.24, -0.23, 0.30), Vector3(0.50, 0.14, 0.23))
			shapes._box(surface, size, Vector3(0.472, -0.085, 0.30), Vector3(0.047, 0.37, 0.29))
			shapes._box(surface, size, Vector3(0.057, 0.43, 0.26), Vector3(0.14, 0.12, 0.27))
		"vernier_caliper":
			shapes._box(surface, size, Vector3(0, -0.12, -0.09), Vector3(0.99, 0.55, 0.18))
			shapes._box(surface, size, Vector3(-0.425, -0.12, 0.15), Vector3(0.14, 0.40, 0.68))
			shapes._box(surface, size, Vector3(-0.42, -0.12, -0.32), Vector3(0.09, 0.38, 0.34))
			shapes._box(surface, size, Vector3(-0.16, 0.03, -0.09), Vector3(0.25, 0.92, 0.25))
			shapes._box(surface, size, Vector3(-0.10, -0.12, 0.14), Vector3(0.089, 0.40, 0.66))
			shapes._box(surface, size, Vector3(-0.14, -0.12, -0.31), Vector3(0.073, 0.38, 0.31))
			for x in [0.07, 0.26, 0.45]:
				shapes._box(surface, size, Vector3(x, 0.17, -0.12), Vector3(0.019, 0.13, 0.11))
		"outside_micrometer":
			_profile(surface, size, shapes, [
				Vector2(-0.35, -0.08), Vector2(-0.31, 0.13), Vector2(-0.23, 0.26),
				Vector2(-0.085, 0.26), Vector2(0.03, 0.10), Vector2(0.04, -0.12),
				Vector2(0.17, -0.13), Vector2(0.16, 0.19), Vector2(0.04, 0.43),
				Vector2(-0.17, 0.49), Vector2(-0.36, 0.44), Vector2(-0.49, 0.22),
				Vector2(-0.49, -0.08),
			], 0, 0.76)
			shapes._cylinder(surface, size, Vector3(-0.34, 0, -0.13), Vector3(0.22, 0.44, 0.15), 6, true)
			shapes._cylinder(surface, size, Vector3(0.08, 0, -0.13), Vector3(0.32, 0.42, 0.15), 6, true)
			shapes._cylinder(surface, size, Vector3(0.33, 0, -0.13), Vector3(0.33, 0.99, 0.68), 8, true)
		"try_square":
			shapes._box(surface, size, Vector3(-0.397, -0.005, 0), Vector3(0.198, 0.98, 0.99))
			shapes._box(surface, size, Vector3(0.088, 0.035, -0.36), Vector3(0.814, 0.31, 0.26))
			for x in [-0.24, -0.07, 0.10, 0.27, 0.44]:
				shapes._box(surface, size, Vector3(x, 0.211, -0.38), Vector3(0.014, 0.055, 0.15))
		"wheel_marking_gauge":
			shapes._cylinder(surface, size, Vector3(-0.06, 0, 0), Vector3(0.79, 0.28, 0.28), 6, true)
			shapes._cylinder(surface, size, Vector3(-0.17, 0, 0), Vector3(0.205, 0.99, 0.99), 10, true)
			shapes._cylinder(surface, size, Vector3(0.368, 0, 0), Vector3(0.24, 0.42, 0.42), 8, true)
			shapes._cylinder(surface, size, Vector3(-0.47, 0, 0), Vector3(0.05, 0.33, 0.33), 8, true)
		"plumb_bob":
			shapes._cone(surface, size, Vector3(0, -0.207, 0), Vector3(0.99, 0.575, 0.99), false, true)
			shapes._cylinder(surface, size, Vector3(0, 0.13, 0), Vector3(0.99, 0.14, 0.99), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.25, 0), Vector3(0.49, 0.11, 0.49), 8)
			for x in [-0.12, 0.12]:
				shapes._box(surface, size, Vector3(x, 0.365, 0), Vector3(0.058, 0.19, 0.085))
			shapes._box(surface, size, Vector3(0, 0.466, 0), Vector3(0.29, 0.055, 0.085))
		"long_spout_oiler":
			shapes._cylinder(surface, size, Vector3(-0.225, -0.257, 0), Vector3(0.54, 0.47, 0.99), 10)
			shapes._cylinder(surface, size, Vector3(-0.22, 0.025, 0), Vector3(0.37, 0.13, 0.69), 8)
			shapes._box(surface, size, Vector3(-0.31, 0.17, 0), Vector3(0.078, 0.29, 0.28))
			shapes._box(surface, size, Vector3(-0.345, 0.31, 0), Vector3(0.19, 0.076, 0.42))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.141, 0.20, 0), Vector3(0.71, 0.080, 0.14), Basis(Vector3.BACK, 0.72))
		"hand_brace":
			_bar(surface, size, shapes, Vector2(-0.38, -0.32), Vector2(-0.29, 0.42), 0.090, 0.29)
			_bar(surface, size, shapes, Vector2(0.24, 0.42), Vector2(0.33, -0.32), 0.090, 0.29)
			shapes._cylinder(surface, size, Vector3(-0.025, 0, 0.408), Vector3(0.53, 0.84, 0.175), 8, true)
			shapes._cylinder(surface, size, Vector3(-0.45, 0, -0.32), Vector3(0.088, 0.99, 0.34), 8, true)
			shapes._cylinder(surface, size, Vector3(0.36, 0, -0.32), Vector3(0.14, 0.55, 0.18), 6, true)
			shapes._cylinder(surface, size, Vector3(0.45, 0, -0.32), Vector3(0.093, 0.18, 0.074), 6, true)
		"caulk_applicator":
			shapes._cylinder(surface, size, Vector3(-0.07, 0.18, 0), Vector3(0.56, 0.59, 0.81), 8, true)
			shapes._cone(surface, size, Vector3(0.35, 0.18, 0), Vector3(0.28, 0.26, 0.36), true)
			shapes._box(surface, size, Vector3(-0.35, 0.16, 0), Vector3(0.10, 0.64, 0.99))
			shapes._box(surface, size, Vector3(-0.384, -0.13, 0), Vector3(0.222, 0.082, 0.17))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.343, -0.24, 0), Vector3(0.096, 0.49, 0.47), Basis(Vector3.BACK, -0.21))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.203, -0.22, 0), Vector3(0.061, 0.31, 0.38), Basis(Vector3.BACK, 0.29))
			shapes._box(surface, size, Vector3(-0.069, -0.115, 0), Vector3(0.52, 0.050, 0.88))
		"chalk_line_reel":
			_profile(surface, size, shapes, [
				Vector2(-0.49, -0.21), Vector2(-0.29, -0.48), Vector2(0, -0.44),
				Vector2(0.36, -0.16), Vector2(0.39, 0.18), Vector2(0.035, 0.475),
				Vector2(-0.27, 0.49), Vector2(-0.49, 0.25),
			], -0.065, 0.85)
			shapes._box(surface, size, Vector3(-0.16, 0.37, 0), Vector3(0.29, 0.12, 0.14), -0.25)
			shapes._cylinder(surface, size, Vector3(-0.245, 0.44, -0.024), Vector3(0.13, 0.11, 0.17), 6)
			shapes._box(surface, size, Vector3(0.433, -0.083, 0.03), Vector3(0.119, 0.24, 0.18))
		"wire_brush":
			shapes._box(surface, size, Vector3(0.13, 0.09, 0), Vector3(0.73, 0.42, 0.62))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.255, 0.25, 0), Vector3(0.41, 0.37, 0.50), Basis(Vector3.BACK, -0.22))
			for x in [0.05, 0.23, 0.44]:
				for z in [-0.32, 0, 0.32]:
					shapes._box(surface, size, Vector3(x, -0.274, z), Vector3(0.078, 0.43, 0.32))
		"sanding_block":
			shapes._box(surface, size, Vector3(0, -0.394, 0), Vector3(0.99, 0.20, 0.99))
			shapes._box(surface, size, Vector3(0, -0.215, 0), Vector3(0.97, 0.23, 0.95))
			for x in [-0.30, 0.30]:
				shapes._box(surface, size, Vector3(x, 0.081, 0), Vector3(0.24, 0.45, 0.81))
			shapes._cylinder(surface, size, Vector3(0, 0.30, 0), Vector3(0.83, 0.39, 0.79), 8, true)
		"suction_lifter":
			shapes._cylinder(surface, size, Vector3(0, -0.39, 0), Vector3(0.99, 0.21, 0.99), 12)
			shapes._cylinder(surface, size, Vector3(0, -0.235, 0), Vector3(0.75, 0.16, 0.75), 8)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.27, 0.051, 0), Vector3(0.16, 0.48, 0.31))
			shapes._box(surface, size, Vector3(0, 0.30, 0), Vector3(0.71, 0.18, 0.32))
			shapes._box(surface, size, Vector3(0.10, 0.43, 0.12), Vector3(0.46, 0.12, 0.18), 0.16)
		"soldering_iron":
			shapes._cylinder(surface, size, Vector3(-0.14, 0, 0.10), Vector3(0.46, 0.98, 0.63), 8, true)
			shapes._cylinder(surface, size, Vector3(0.185, 0, 0.10), Vector3(0.23, 0.52, 0.26), 6, true)
			shapes._cone(surface, size, Vector3(0.391, 0, 0.10), Vector3(0.205, 0.34, 0.17), true)
			_bar(surface, size, shapes, Vector2(-0.37, 0.10), Vector2(-0.423, 0.092), 0.09, 0.26)
			_bar(surface, size, shapes, Vector2(-0.423, 0.092), Vector2(-0.444, -0.25), 0.071, 0.23)
			_bar(surface, size, shapes, Vector2(-0.444, -0.25), Vector2(-0.37, -0.444), 0.071, 0.23)
		"contour_gauge":
			shapes._box(surface, size, Vector3(0, 0.08, 0), Vector3(0.99, 0.82, 0.25))
			var profile := [-0.158, -0.158, -0.158, -0.082, 0.068, 0.159, 0.159, 0.068, -0.085]
			for column in profile.size():
				shapes._box(surface, size, Vector3(-0.43 + column * 0.1075, -0.15, profile[column]), Vector3(0.084, 0.69, 0.66))
		_:
			return false
	return true

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector2, to: Vector2, width: float, thickness: float) -> void:
	var direction := to - from
	var center := (to + from) * 0.5
	shapes._box(surface, size, Vector3(center.x, 0, center.y), Vector3(direction.length(), thickness, width), -direction.angle())

static func _profile(surface: SurfaceTool, size: Vector3, shapes: Script, outline: PackedVector2Array, y: float, thickness: float) -> void:
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	var lower := y - thickness * 0.5
	var upper := y + thickness * 0.5
	var triangles := Geometry2D.triangulate_polygon(outline)
	for index in range(0, triangles.size(), 3):
		var a := outline[triangles[index]]
		var b := outline[triangles[index + 1]]
		var c := outline[triangles[index + 2]]
		_face(part, Vector3(a.x, upper, a.y), Vector3(b.x, upper, b.y), Vector3(c.x, upper, c.y), Vector3.UP)
		_face(part, Vector3(a.x, lower, a.y), Vector3(c.x, lower, c.y), Vector3(b.x, lower, b.y), Vector3.DOWN)
	var orientation := -1.0 if Geometry2D.is_polygon_clockwise(outline) else 1.0
	for index in outline.size():
		var a := outline[index]
		var b := outline[(index + 1) % outline.size()]
		var edge := (b - a).normalized()
		var outward := Vector3(edge.y, 0, -edge.x) * orientation
		var bottom_a := Vector3(a.x, lower, a.y)
		var bottom_b := Vector3(b.x, lower, b.y)
		var top_a := Vector3(a.x, upper, a.y)
		var top_b := Vector3(b.x, upper, b.y)
		_face(part, bottom_a, bottom_b, top_b, outward)
		_face(part, bottom_a, top_b, top_a, outward)
	part.index()
	shapes._append(surface, part.commit(), size, Vector3.ZERO, Vector3.ONE)

static func _face(part: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, normal: Vector3) -> void:
	part.set_normal(normal)
	part.add_vertex(a)
	if (b - a).cross(c - a).dot(normal) > 0.0:
		part.add_vertex(c)
		part.add_vertex(b)
	else:
		part.add_vertex(b)
		part.add_vertex(c)
