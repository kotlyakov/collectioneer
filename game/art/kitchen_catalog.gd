extends RefCounted

const ITEMS := [
	{"type": "balloon_whisk", "name": "Венчик", "size_m": Vector3(0.24, 0.062, 0.062), "mass_kg": 0.060},
	{"type": "colander", "name": "Дуршлаг", "size_m": Vector3(0.24, 0.105, 0.18), "mass_kg": 0.19},
	{"type": "box_grater", "name": "Тёрка", "size_m": Vector3(0.09, 0.18, 0.063), "mass_kg": 0.13},
	{"type": "garlic_press", "name": "Чеснокодавка", "size_m": Vector3(0.16, 0.058, 0.042), "mass_kg": 0.15},
	{"type": "citrus_juicer", "name": "Соковыжималка для цитрусов", "size_m": Vector3(0.15, 0.083, 0.13), "mass_kg": 0.093},
	{"type": "corkscrew", "name": "Штопор", "size_m": Vector3(0.089, 0.096, 0.019), "mass_kg": 0.045},
	{"type": "bottle_opener", "name": "Открывалка для бутылок", "size_m": Vector3(0.113, 0.011, 0.041), "mass_kg": 0.035},
	{"type": "can_opener", "name": "Консервный нож", "size_m": Vector3(0.146, 0.042, 0.057), "mass_kg": 0.11},
	{"type": "nutcracker", "name": "Щипцы для орехов", "size_m": Vector3(0.145, 0.025, 0.063), "mass_kg": 0.13},
	{"type": "potato_masher", "name": "Толкушка", "size_m": Vector3(0.088, 0.19, 0.061), "mass_kg": 0.082},
	{"type": "slotted_turner", "name": "Кухонная лопатка", "size_m": Vector3(0.24, 0.026, 0.074), "mass_kg": 0.051},
	{"type": "soup_ladle", "name": "Половник", "size_m": Vector3(0.23, 0.054, 0.075), "mass_kg": 0.085},
	{"type": "pizza_wheel", "name": "Нож-колесо для пиццы", "size_m": Vector3(0.164, 0.056, 0.027), "mass_kg": 0.075},
	{"type": "bench_scraper", "name": "Скребок для теста", "size_m": Vector3(0.126, 0.10, 0.025), "mass_kg": 0.087},
	{"type": "cutting_board", "name": "Разделочная доска", "size_m": Vector3(0.25, 0.019, 0.15), "mass_kg": 0.26},
	{"type": "kitchen_scale", "name": "Кухонные весы", "size_m": Vector3(0.15, 0.041, 0.19), "mass_kg": 0.22},
	{"type": "egg_slicer", "name": "Яйцерезка", "size_m": Vector3(0.11, 0.057, 0.081), "mass_kg": 0.047},
	{"type": "french_press", "name": "Френч-пресс", "size_m": Vector3(0.122, 0.162, 0.081), "mass_kg": 0.26},
	{"type": "moka_pot", "name": "Гейзерная кофеварка", "size_m": Vector3(0.138, 0.146, 0.092), "mass_kg": 0.29},
	{"type": "gravy_boat", "name": "Соусник", "size_m": Vector3(0.166, 0.074, 0.066), "mass_kg": 0.12},
	{"type": "butter_dish", "name": "Маслёнка", "size_m": Vector3(0.159, 0.064, 0.097), "mass_kg": 0.18},
	{"type": "wine_glass", "name": "Бокал на ножке", "size_m": Vector3(0.071, 0.166, 0.071), "mass_kg": 0.12},
	{"type": "ice_cube_tray", "name": "Форма для льда", "size_m": Vector3(0.192, 0.029, 0.092), "mass_kg": 0.063},
	{"type": "bundt_pan", "name": "Кольцевая форма для кекса", "size_m": Vector3(0.173, 0.064, 0.173), "mass_kg": 0.15},
	{"type": "napkin_holder", "name": "Салфетница", "size_m": Vector3(0.132, 0.089, 0.048), "mass_kg": 0.12},
	{"type": "pot_trivet", "name": "Подставка под горячее", "size_m": Vector3(0.146, 0.019, 0.146), "mass_kg": 0.098},
	{"type": "toaster", "name": "Тостер", "size_m": Vector3(0.19, 0.118, 0.111), "mass_kg": 0.65},
	{"type": "waffle_iron", "name": "Вафельница", "size_m": Vector3(0.18, 0.074, 0.142), "mass_kg": 0.62},
	{"type": "saucepan", "name": "Ковшик", "size_m": Vector3(0.226, 0.078, 0.12), "mass_kg": 0.32},
	{"type": "baking_dish", "name": "Форма для запекания", "size_m": Vector3(0.223, 0.052, 0.134), "mass_kg": 0.34},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"balloon_whisk":
			shapes._cylinder(surface, size, Vector3(-0.31, 0, 0), Vector3(0.38, 0.34, 0.34), 8, true)
			shapes._cylinder(surface, size, Vector3(-0.098, 0, 0), Vector3(0.055, 0.26, 0.26), 6, true)
			for angle in [0.0, PI / 3.0, 2.0 * PI / 3.0]:
				var across := Vector3(0, cos(angle), sin(angle))
				var path := PackedVector3Array([Vector3(-0.08, 0, 0)])
				path.append(Vector3(0.20, 0, 0) + across * 0.42)
				path.append(Vector3(0.40, 0, 0) + across * 0.33)
				path.append(Vector3(0.48, 0, 0))
				path.append(Vector3(0.40, 0, 0) - across * 0.33)
				path.append(Vector3(0.20, 0, 0) - across * 0.42)
				path.append(path[0])
				_wire(surface, size, shapes, path, 0.032)
		"colander":
			shapes._cylinder(surface, size, Vector3(0, -0.435, 0), Vector3(0.45, 0.13, 0.58), 10)
			_profile(surface, size, shapes, Vector3.ZERO, Vector3(0.76, 1, 0.99),
				[Vector2(0, -0.40), Vector2(0.29, -0.40), Vector2(0.36, -0.29),
				Vector2(0.30, -0.30), Vector2(0, -0.29)], 12)
			for rib in 12:
				var angle := TAU * rib / 12.0
				var across := Vector3(0.76 * cos(angle), 0, 0.99 * sin(angle))
				_rod(surface, size, shapes, across * 0.34 + Vector3.DOWN * 0.32, across * 0.48 + Vector3.UP * 0.34, 0.052)
			shapes._ring(surface, size, Vector3(0, 0.37, 0), Vector3(0.77, 0.26, 1.0))
			for side in [-1, 1]:
				shapes._ring(surface, size, Vector3(side * 0.397, 0.35, 0), Vector3(0.205, 0.21, 0.48))
		"box_grater":
			_profile(surface, size, shapes, Vector3.ZERO, Vector3(1.38, 1, 1.38),
				[Vector2(0.34, -0.50), Vector2(0.26, 0.24), Vector2(0.23, 0.25),
				Vector2(0.32, -0.50), Vector2(0.34, -0.50)], 4, PI / 4.0)
			shapes._box(surface, size, Vector3(0, 0.21, 0), Vector3(0.51, 0.08, 0.51))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.20, 0.34, 0), Vector3(0.08, 0.23, 0.20))
			shapes._box(surface, size, Vector3(0, 0.455, 0), Vector3(0.47, 0.09, 0.22))
			for row in 5:
				var y := -0.37 + row * 0.12
				var depth := 0.324 - row * 0.013
				for x in [-0.15, 0.0, 0.15]:
					shapes._cylinder(surface, size, Vector3(x, y, depth), Vector3(0.10, 0.049, 0.036), 5, false, true)
		"garlic_press":
			for side in [-1, 1]:
				_rod(surface, size, shapes, Vector3(0.28, side * 0.13, 0), Vector3(-0.47, side * 0.39, 0), 0.17)
			_profile(surface, size, shapes, Vector3(0.31, 0, 0), Vector3(0.37, 1, 0.98),
				[Vector2(0, -0.48), Vector2(0.40, -0.48), Vector2(0.50, -0.37),
				Vector2(0.50, 0.10), Vector2(0.36, 0.10), Vector2(0.36, -0.30),
				Vector2(0, -0.30)], 10)
			shapes._cylinder(surface, size, Vector3(0.23, 0.22, 0), Vector3(0.17, 0.31, 1), 8, false, true)
		"citrus_juicer":
			_profile(surface, size, shapes, Vector3(-0.08, 0, 0), Vector3(0.81, 1, 0.96),
				[Vector2(0, -0.50), Vector2(0.29, -0.50), Vector2(0.50, -0.12),
				Vector2(0.47, -0.07), Vector2(0.28, -0.34), Vector2(0, -0.34)], 12)
			_profile(surface, size, shapes, Vector3(-0.08, 0, 0), Vector3(1, 1, 1),
				[Vector2(0.22, -0.36), Vector2(0.18, 0.04), Vector2(0.10, 0.37),
				Vector2(0, 0.50)], 10, 0, 0.031)
			shapes._box(surface, size, Vector3(0.39, -0.12, 0), Vector3(0.22, 0.10, 0.23))
		"corkscrew":
			shapes._cylinder(surface, size, Vector3(0, 0.39, 0), Vector3(0.99, 0.22, 0.95), 8, true)
			shapes._cylinder(surface, size, Vector3(0, 0.22, 0), Vector3(0.09, 0.24, 0.39), 6)
			var helix := PackedVector3Array([Vector3(0, 0.13, 0)])
			for segment in 16:
				var angle := TAU * segment / 5.0
				helix.append(Vector3(0.084 * cos(angle), 0.09 - 0.035 * segment, 0.37 * sin(angle)))
			_wire(surface, size, shapes, helix, 0.046)
		"bottle_opener":
			shapes._box(surface, size, Vector3(-0.20, 0, 0), Vector3(0.58, 0.85, 0.39))
			_profile(surface, size, shapes, Vector3(0.26, 0, 0), Vector3(0.47, 1, 0.99),
				[Vector2(0.30, -0.43), Vector2(0.48, -0.43), Vector2(0.50, -0.29),
				Vector2(0.50, 0.36), Vector2(0.30, 0.43), Vector2(0.30, -0.43)], 10)
			shapes._box(surface, size, Vector3(0.36, 0.13, 0), Vector3(0.13, 0.65, 0.44))
		"can_opener":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.15, -0.19, side * 0.25), Vector3(0.66, 0.45, 0.20), side * 0.20)
			shapes._box(surface, size, Vector3(0.26, -0.14, 0), Vector3(0.42, 0.39, 0.58))
			shapes._cylinder(surface, size, Vector3(0.33, -0.36, 0.11), Vector3(0.29, 0.28, 0.35), 8)
			shapes._cylinder(surface, size, Vector3(0.24, 0.03, 0.24), Vector3(0.13, 0.25, 0.12), 6)
			shapes._cylinder(surface, size, Vector3(0.24, 0.27, 0.25), Vector3(0.37, 0.44, 0.47), 8, false, true)
		"nutcracker":
			shapes._cylinder(surface, size, Vector3(0.405, 0, 0), Vector3(0.19, 0.95, 0.31), 10)
			for side in [-1, 1]:
				_wire(surface, size, shapes, PackedVector3Array([Vector3(0.40, 0, side * 0.07),
					Vector3(0.23, 0, side * 0.28), Vector3(0.02, 0, side * 0.27),
					Vector3(-0.12, 0, side * 0.22), Vector3(-0.46, 0, side * 0.45)]), 0.10)
				for x in [0.02, 0.12, 0.22]:
					shapes._box(surface, size, Vector3(x, 0, side * 0.17), Vector3(0.045, 0.72, 0.19))
		"potato_masher":
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.28, 0.42, 0.38), 8)
			for side in [-1, 1]:
				_rod(surface, size, shapes, Vector3(0, 0.10, 0), Vector3(side * 0.44, -0.43, 0), 0.067)
			var zigzag := PackedVector3Array([Vector3(-0.44, -0.44, 0)])
			for index in 6:
				zigzag.append(Vector3(-0.40 + index * 0.16, -0.44, 0.45 if index % 2 == 0 else -0.45))
			zigzag.append(Vector3(0.44, -0.44, 0))
			_wire(surface, size, shapes, zigzag, 0.084)
		"slotted_turner":
			shapes._cylinder(surface, size, Vector3(-0.26, 0.08, 0), Vector3(0.47, 0.76, 0.28), 8, true)
			shapes._box(surface, size, Vector3(0.07, -0.09, 0), Vector3(0.23, 0.35, 0.20))
			for x in [0.20, 0.45]:
				shapes._box(surface, size, Vector3(x, -0.32, 0), Vector3(0.09, 0.32, 0.96))
			for z in [-0.44, -0.15, 0.15, 0.44]:
				shapes._box(surface, size, Vector3(0.325, -0.32, z), Vector3(0.25, 0.32, 0.11))
		"soup_ladle":
			shapes._box(surface, size, Vector3(-0.27, 0.25, 0), Vector3(0.44, 0.23, 0.31))
			_rod(surface, size, shapes, Vector3(-0.07, 0.22, 0), Vector3(0.13, 0.03, 0), 0.12)
			_profile(surface, size, shapes, Vector3(0.29, 0, 0), Vector3(0.42, 1, 0.99),
				[Vector2(0, -0.49), Vector2(0.24, -0.44), Vector2(0.41, -0.25),
				Vector2(0.50, 0.08), Vector2(0.45, 0.08), Vector2(0.32, -0.19),
				Vector2(0.18, -0.31), Vector2(0, -0.34)], 12)
		"pizza_wheel":
			shapes._cylinder(surface, size, Vector3(-0.23, 0.12, 0), Vector3(0.53, 0.54, 0.90), 8, true)
			shapes._box(surface, size, Vector3(0.078, 0.07, 0), Vector3(0.055, 0.85, 0.93))
			shapes._box(surface, size, Vector3(0.20, 0.13, 0), Vector3(0.23, 0.23, 0.47))
			shapes._cylinder(surface, size, Vector3(0.326, 0, 0), Vector3(0.348, 1, 0.12), 16, false, true)
			shapes._cylinder(surface, size, Vector3(0.326, 0, 0), Vector3(0.105, 0.28, 0.55), 8, false, true)
		"bench_scraper":
			shapes._box(surface, size, Vector3(0, -0.10, 0), Vector3(0.99, 0.79, 0.13))
			shapes._cylinder(surface, size, Vector3(0, 0.32, 0), Vector3(0.99, 0.36, 0.96), 10, true)
			for x in [-0.4, -0.31, -0.22, -0.13]:
				shapes._box(surface, size, Vector3(x, -0.37, 0.067), Vector3(0.021, 0.18, 0.037))
		"cutting_board":
			shapes._box(surface, size, Vector3(0.12, 0, 0), Vector3(0.76, 0.98, 0.96))
			shapes._cylinder(surface, size, Vector3(-0.21, 0, 0), Vector3(0.21, 0.98, 0.96), 12)
			shapes._box(surface, size, Vector3(-0.33, 0, 0), Vector3(0.17, 0.98, 0.28))
			shapes._ring(surface, size, Vector3(-0.42, 0, 0), Vector3(0.16, 0.98, 0.36))
		"kitchen_scale":
			shapes._box(surface, size, Vector3(0, -0.19, 0), Vector3(0.99, 0.61, 0.99))
			shapes._cylinder(surface, size, Vector3(0, 0.29, -0.11), Vector3(0.88, 0.42, 0.74), 12)
			shapes._box(surface, size, Vector3(0.05, 0.16, 0.365), Vector3(0.42, 0.09, 0.16))
			shapes._cylinder(surface, size, Vector3(-0.30, 0.167, 0.365), Vector3(0.13, 0.11, 0.11), 8)
		"egg_slicer":
			_profile(surface, size, shapes, Vector3(-0.06, 0, 0), Vector3(0.86, 1, 0.99),
				[Vector2(0, -0.47), Vector2(0.46, -0.47), Vector2(0.50, -0.29),
				Vector2(0.43, -0.19), Vector2(0.32, -0.19), Vector2(0.21, -0.34),
				Vector2(0, -0.34)], 10)
			shapes._cylinder(surface, size, Vector3(-0.405, -0.13, 0), Vector3(0.18, 0.21, 0.72), 6, false, true)
			for z in [-0.35, 0.35]:
				_rod(surface, size, shapes, Vector3(-0.40, -0.14, z), Vector3(0.35, 0.44, z), 0.087)
			_rod(surface, size, shapes, Vector3(0.35, 0.44, -0.35), Vector3(0.35, 0.44, 0.35), 0.087)
			for x in [-0.25, -0.11, 0.03, 0.17, 0.30]:
				var y: float = -0.14 + (x + 0.40) * 0.58 / 0.75
				_rod(surface, size, shapes, Vector3(x, y, -0.35), Vector3(x, y, 0.35), 0.029)
		"french_press":
			shapes._cylinder(surface, size, Vector3(-0.13, -0.14, 0), Vector3(0.70, 0.64, 0.90), 12)
			shapes._cylinder(surface, size, Vector3(-0.13, -0.45, 0), Vector3(0.74, 0.10, 0.98), 12)
			shapes._cylinder(surface, size, Vector3(-0.13, 0.22, 0), Vector3(0.72, 0.10, 0.95), 12)
			shapes._cylinder(surface, size, Vector3(-0.13, 0.34, 0), Vector3(0.07, 0.17, 0.10), 6)
			shapes._cylinder(surface, size, Vector3(-0.13, 0.46, 0), Vector3(0.24, 0.08, 0.32), 8)
			_wire(surface, size, shapes, PackedVector3Array([Vector3(0.19, 0.20, 0),
				Vector3(0.45, 0.17, 0), Vector3(0.45, -0.25, 0), Vector3(0.19, -0.32, 0)]), 0.084)
		"moka_pot":
			_profile(surface, size, shapes, Vector3(-0.12, 0, 0), Vector3(0.74, 1, 0.98),
				[Vector2(0, -0.50), Vector2(0.48, -0.50), Vector2(0.50, -0.38),
				Vector2(0.38, -0.07), Vector2(0.32, -0.025), Vector2(0.43, 0.25),
				Vector2(0.44, 0.32), Vector2(0.23, 0.39), Vector2(0, 0.40)], 8)
			shapes._box(surface, size, Vector3(-0.12, 0.44, 0), Vector3(0.14, 0.12, 0.24))
			shapes._cone(surface, size, Vector3(-0.41, 0.23, 0), Vector3(0.17, 0.22, 0.36), true, true)
			_wire(surface, size, shapes, PackedVector3Array([Vector3(0.17, 0.24, 0),
				Vector3(0.44, 0.24, 0), Vector3(0.45, 0.02, 0), Vector3(0.34, -0.14, 0)]), 0.09)
		"gravy_boat":
			shapes._cylinder(surface, size, Vector3(-0.04, -0.43, 0), Vector3(0.58, 0.14, 0.83), 10)
			_profile(surface, size, shapes, Vector3(-0.09, 0, 0), Vector3(0.81, 1, 0.96),
				[Vector2(0, -0.38), Vector2(0.28, -0.38), Vector2(0.44, -0.16),
				Vector2(0.50, 0.27), Vector2(0.46, 0.30), Vector2(0.36, -0.10),
				Vector2(0.24, -0.27), Vector2(0, -0.27)], 12)
			shapes._cone(surface, size, Vector3(-0.42, 0.29, 0), Vector3(0.16, 0.29, 0.62), true, true)
			_wire(surface, size, shapes, PackedVector3Array([Vector3(0.26, 0.19, 0),
				Vector3(0.46, 0.38, 0), Vector3(0.42, -0.05, 0), Vector3(0.24, -0.19, 0)]), 0.075)
		"butter_dish":
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(1, 0.18, 0.98))
			shapes._box(surface, size, Vector3(0, -0.015, 0), Vector3(0.79, 0.61, 0.81))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.12, 0.34, 0), Vector3(0.065, 0.18, 0.20))
			shapes._box(surface, size, Vector3(0, 0.437, 0), Vector3(0.29, 0.12, 0.20))
		"wine_glass":
			_profile(surface, size, shapes, Vector3.ZERO, Vector3.ONE,
				[Vector2(0, -0.50), Vector2(0.42, -0.50), Vector2(0.42, -0.46),
				Vector2(0.075, -0.41), Vector2(0.06, -0.04), Vector2(0.25, 0.02),
				Vector2(0.43, 0.13), Vector2(0.50, 0.28), Vector2(0.43, 0.50),
				Vector2(0.40, 0.50), Vector2(0.47, 0.28), Vector2(0.39, 0.15),
				Vector2(0.24, 0.06), Vector2(0, 0.04)], 12)
		"ice_cube_tray":
			shapes._box(surface, size, Vector3(0, -0.43, 0), Vector3(0.99, 0.14, 0.99))
			for z in [-0.46, 0.0, 0.46]:
				shapes._box(surface, size, Vector3(0, 0.055, z), Vector3(0.99, 0.89, 0.077))
			for x in [-0.46, -0.23, 0.0, 0.23, 0.46]:
				shapes._box(surface, size, Vector3(x, 0.055, 0), Vector3(0.065, 0.89, 0.99))
		"bundt_pan":
			_profile(surface, size, shapes, Vector3.ZERO, Vector3.ONE,
				[Vector2(0.12, 0.40), Vector2(0.18, -0.49), Vector2(0.34, -0.49),
				Vector2(0.46, 0.31), Vector2(0.47, 0.44), Vector2(0.43, 0.44),
				Vector2(0.31, -0.32), Vector2(0.23, -0.32), Vector2(0.15, 0.40),
				Vector2(0.12, 0.40)], 16, 0, 0.028)
		"napkin_holder":
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.99, 0.18, 0.98))
			for z in [-0.41, 0.41]:
				_wire(surface, size, shapes, PackedVector3Array([Vector3(-0.46, -0.32, z),
					Vector3(-0.35, 0.02, z), Vector3(-0.19, 0.31, z), Vector3(0, 0.45, z),
					Vector3(0.19, 0.31, z), Vector3(0.35, 0.02, z), Vector3(0.46, -0.32, z)]), 0.072)
				for x in [-0.21, 0.0, 0.21]:
					_rod(surface, size, shapes, Vector3(x, -0.32, z), Vector3(x, 0.30 if x == 0 else 0.19, z), 0.053)
		"pot_trivet":
			_profile(surface, size, shapes, Vector3.ZERO, Vector3.ONE,
				[Vector2(0.41, -0.22), Vector2(0.50, -0.22), Vector2(0.50, 0.50),
				Vector2(0.41, 0.50), Vector2(0.41, -0.22)], 12)
			for offset in [-0.25, 0.0, 0.25]:
				var length: float = 0.88 - abs(offset) * 0.66
				shapes._box(surface, size, Vector3(0, 0.13, offset), Vector3(length, 0.73, 0.069))
				shapes._box(surface, size, Vector3(offset, 0.13, 0), Vector3(0.069, 0.73, length))
			for x in [-0.25, 0.25]:
				for z in [-0.25, 0.25]:
					shapes._box(surface, size, Vector3(x, -0.35, z), Vector3(0.11, 0.29, 0.11))
		"toaster":
			shapes._box(surface, size, Vector3(-0.045, -0.16, 0), Vector3(0.91, 0.57, 0.97))
			for z in [-0.42, 0.0, 0.42]:
				shapes._box(surface, size, Vector3(-0.045, 0.30, z), Vector3(0.91, 0.40, 0.13))
			for x in [-0.433, 0.343]:
				shapes._box(surface, size, Vector3(x, 0.30, 0), Vector3(0.133, 0.40, 0.74))
			shapes._box(surface, size, Vector3(0.447, 0.20, 0), Vector3(0.10, 0.11, 0.32))
			shapes._cylinder(surface, size, Vector3(0.433, -0.18, 0), Vector3(0.09, 0.16, 0.19), 8, true)
		"waffle_iron":
			shapes._cylinder(surface, size, Vector3(-0.08, -0.32, 0), Vector3(0.81, 0.36, 0.98), 12)
			shapes._box(surface, size, Vector3(-0.42, -0.045, 0), Vector3(0.15, 0.29, 0.48))
			var lid := CylinderMesh.new()
			lid.height = 1.0
			lid.radial_segments = 12
			lid.rings = 0
			shapes._append(surface, lid, size, Vector3(-0.11, 0.21, 0),
				Vector3(0.77, 0.19, 0.98), Basis(Vector3.BACK, -0.46))
			_wire(surface, size, shapes, PackedVector3Array([Vector3(0.23, 0.06, -0.25),
				Vector3(0.46, 0.03, -0.24), Vector3(0.46, 0.03, 0.24), Vector3(0.23, 0.06, 0.25)]), 0.074)
			for x in [-0.28, -0.12, 0.04]:
				shapes._box(surface, size, Vector3(x, -0.12, 0), Vector3(0.036, 0.12, 0.66))
			for z in [-0.23, 0.0, 0.23]:
				shapes._box(surface, size, Vector3(-0.12, -0.12, z), Vector3(0.57, 0.12, 0.043))
		"saucepan":
			_profile(surface, size, shapes, Vector3(-0.235, 0, 0), Vector3(0.53, 1, 0.99),
				[Vector2(0, -0.50), Vector2(0.39, -0.50), Vector2(0.47, -0.38),
				Vector2(0.48, 0.31), Vector2(0.50, 0.38), Vector2(0.45, 0.42),
				Vector2(0.42, -0.34), Vector2(0.35, -0.42), Vector2(0, -0.42)], 12)
			_rod(surface, size, shapes, Vector3(0, 0.14, 0), Vector3(0.43, 0.35, 0), 0.17)
			shapes._ring(surface, size, Vector3(0.43, 0.37, 0), Vector3(0.14, 0.24, 0.23))
		"baking_dish":
			_profile(surface, size, shapes, Vector3.ZERO, Vector3(0.76, 1, 0.99),
				[Vector2(0, -0.50), Vector2(0.39, -0.50), Vector2(0.50, 0.35),
				Vector2(0.50, 0.50), Vector2(0.46, 0.50), Vector2(0.35, -0.31),
				Vector2(0, -0.31)], 8)
			for side in [-1, 1]:
				_wire(surface, size, shapes, PackedVector3Array([Vector3(side * 0.34, 0.26, -0.27),
					Vector3(side * 0.46, 0.29, -0.21), Vector3(side * 0.46, 0.29, 0.21),
					Vector3(side * 0.34, 0.26, 0.27)]), 0.076)
		_:
			return false
	return true

static func _wire(surface: SurfaceTool, size: Vector3, shapes: Script, points: PackedVector3Array, thickness: float) -> void:
	for index in range(1, points.size()):
		_rod(surface, size, shapes, points[index - 1], points[index], thickness)

static func _rod(surface: SurfaceTool, size: Vector3, shapes: Script, start: Vector3, end: Vector3, thickness: float) -> void:
	var direction := end - start
	var rotation := Basis(Quaternion(Vector3.UP, direction.normalized()))
	var rod := CylinderMesh.new()
	rod.height = 1.0
	rod.radial_segments = 5
	rod.rings = 0
	shapes._append(surface, rod, size, (start + end) * 0.5, Vector3(thickness, direction.length(), thickness), rotation)

# Radius/height pairs follow the outside and then the inside of a hollow vessel.
static func _profile(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, rings: Array[Vector2], sides: int, rotation := 0.0, fluting := 0.0) -> void:
	var mesh := SurfaceTool.new()
	mesh.begin(Mesh.PRIMITIVE_TRIANGLES)
	for row in range(1, rings.size()):
		for side in sides:
			var a := _profile_point(rings[row - 1], side, sides, rotation, fluting)
			var b := _profile_point(rings[row - 1], side + 1, sides, rotation, fluting)
			var c := _profile_point(rings[row], side + 1, sides, rotation, fluting)
			var d := _profile_point(rings[row], side, sides, rotation, fluting)
			if a != b:
				for point in [a, b, d]:
					mesh.add_vertex(point)
			if c != d:
				for point in [b, c, d]:
					mesh.add_vertex(point)
	mesh.generate_normals()
	mesh.index()
	shapes._append(surface, mesh.commit(), size, center, scale)

static func _profile_point(ring: Vector2, side: int, sides: int, rotation: float, fluting: float) -> Vector3:
	var angle := rotation + TAU * (side % sides) / sides
	var radius := ring.x + fluting if ring.x > 0.0 and side % 2 == 0 else ring.x
	return Vector3(radius * cos(angle), ring.y, radius * sin(angle))
