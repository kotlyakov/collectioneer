extends RefCounted

const ITEMS := [
	{"type": "watering_can", "name": "Лейка", "size_m": Vector3(0.24, 0.17, 0.10), "mass_kg": 0.16},
	{"type": "garden_trowel", "name": "Садовый совок", "size_m": Vector3(0.22, 0.047, 0.072), "mass_kg": 0.18},
	{"type": "hand_rake", "name": "Ручные грабли", "size_m": Vector3(0.23, 0.044, 0.095), "mass_kg": 0.16},
	{"type": "mini_hose_reel", "name": "Миниатюра катушки со шлангом", "size_m": Vector3(0.105, 0.110, 0.077), "mass_kg": 0.095},
	{"type": "plant_marker", "name": "Табличка для рассады", "size_m": Vector3(0.068, 0.11, 0.014), "mass_kg": 0.011},
	{"type": "seed_packet", "name": "Пакетик семян", "size_m": Vector3(0.080, 0.008, 0.117), "mass_kg": 0.006},
	{"type": "seedling_tray", "name": "Кассета для рассады", "size_m": Vector3(0.18, 0.048, 0.12), "mass_kg": 0.048},
	{"type": "flowerpot", "name": "Цветочный горшок", "size_m": Vector3(0.105, 0.086, 0.105), "mass_kg": 0.23},
	{"type": "mini_greenhouse", "name": "Мини-теплица", "size_m": Vector3(0.19, 0.15, 0.13), "mass_kg": 0.18},
	{"type": "birdhouse", "name": "Скворечник", "size_m": Vector3(0.12, 0.21, 0.13), "mass_kg": 0.32},
	{"type": "mini_birdbath", "name": "Миниатюра купальни для птиц", "size_m": Vector3(0.10, 0.13, 0.10), "mass_kg": 0.095},
	{"type": "wind_chime", "name": "Музыка ветра", "size_m": Vector3(0.095, 0.23, 0.075), "mass_kg": 0.078},
	{"type": "garden_gnome", "name": "Садовый гном", "size_m": Vector3(0.093, 0.17, 0.071), "mass_kg": 0.22},
	{"type": "potted_fern", "name": "Папоротник в горшке", "size_m": Vector3(0.23, 0.21, 0.20), "mass_kg": 0.31},
	{"type": "potted_cactus", "name": "Кактус в горшке", "size_m": Vector3(0.15, 0.20, 0.097), "mass_kg": 0.29},
	{"type": "bonsai", "name": "Бонсай", "size_m": Vector3(0.20, 0.21, 0.14), "mass_kg": 0.48},
	{"type": "sunflower_stem", "name": "Подсолнух", "size_m": Vector3(0.135, 0.28, 0.078), "mass_kg": 0.045},
	{"type": "tulip_stem", "name": "Тюльпан", "size_m": Vector3(0.084, 0.27, 0.052), "mass_kg": 0.024},
	{"type": "pine_cone", "name": "Сосновая шишка", "size_m": Vector3(0.056, 0.085, 0.055), "mass_kg": 0.017},
	{"type": "acorn", "name": "Жёлудь", "size_m": Vector3(0.027, 0.044, 0.027), "mass_kg": 0.006},
	{"type": "maple_leaf", "name": "Кленовый лист", "size_m": Vector3(0.13, 0.012, 0.13), "mass_kg": 0.002},
	{"type": "scallop_shell", "name": "Раковина морского гребешка", "size_m": Vector3(0.093, 0.028, 0.085), "mass_kg": 0.044},
	{"type": "sea_star_model", "name": "Модель морской звезды", "size_m": Vector3(0.115, 0.026, 0.12), "mass_kg": 0.053},
	{"type": "spiral_tomato_support_model", "name": "Миниатюра спиральной опоры для томатов", "size_m": Vector3(0.071, 0.23, 0.071), "mass_kg": 0.034},
	{"type": "quartz_cluster", "name": "Сросток кварца", "size_m": Vector3(0.092, 0.088, 0.066), "mass_kg": 0.19},
	{"type": "insect_hotel", "name": "Домик для насекомых", "size_m": Vector3(0.13, 0.155, 0.069), "mass_kg": 0.23},
	{"type": "rain_gauge", "name": "Дождемер", "size_m": Vector3(0.065, 0.22, 0.067), "mass_kg": 0.061},
	{"type": "gutter_rain_chain", "name": "Водосточная цепь с чашечками", "size_m": Vector3(0.073, 0.24, 0.073), "mass_kg": 0.21},
	{"type": "mini_wheelbarrow", "name": "Игрушечная садовая тачка", "size_m": Vector3(0.225, 0.091, 0.107), "mass_kg": 0.1},
	{"type": "oscillating_sprinkler", "name": "Качающийся разбрызгиватель", "size_m": Vector3(0.195, 0.061, 0.087), "mass_kg": 0.14},
	{"type": "hanging_bird_feeder", "name": "Подвесная кормушка для птиц", "size_m": Vector3(0.116, 0.166, 0.105), "mass_kg": 0.13},
	{"type": "garden_scarecrow", "name": "Фигурка огородного пугала", "size_m": Vector3(0.155, 0.217, 0.059), "mass_kg": 0.067},
	{"type": "soil_sieve", "name": "Сито для грунта", "size_m": Vector3(0.169, 0.059, 0.162), "mass_kg": 0.086},
	{"type": "draw_garden_hoe", "name": "Садовая тяпка", "size_m": Vector3(0.245, 0.077, 0.081), "mass_kg": 0.13},
	{"type": "vented_plant_cloche", "name": "Колпак для рассады с ручкой", "size_m": Vector3(0.112, 0.128, 0.107), "mass_kg": 0.069},
	{"type": "potted_bamboo", "name": "Бамбук в кашпо", "size_m": Vector3(0.124, 0.233, 0.104), "mass_kg": 0.18},
	{"type": "lavender_bundle", "name": "Пучок лаванды", "size_m": Vector3(0.097, 0.186, 0.064), "mass_kg": 0.036},
	{"type": "cattail_reeds", "name": "Связка рогоза", "size_m": Vector3(0.109, 0.225, 0.062), "mass_kg": 0.051},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"watering_can":
			shapes._cylinder(surface, size, Vector3(-0.06, -0.17, 0), Vector3(0.48, 0.64, 0.97), 10)
			_bowl(surface, shapes, size, Vector3(-0.06, 0.19, 0), Vector3(0.30, 0.19, 0.65), 0.8)
			var handle := TorusMesh.new()
			handle.inner_radius = 0.35
			handle.outer_radius = 0.50
			handle.rings = 10
			handle.ring_segments = 5
			shapes._append(surface, handle, size, Vector3(-0.29, 0.14, 0), Vector3(0.41, 0.28, 0.71), Basis(Vector3.RIGHT, PI / 2))
			_rod(surface, shapes, size, Vector3(0.12, -0.28, 0), Vector3(0.44, 0.34, 0), 0.055)
			shapes._cylinder(surface, size, Vector3(0.43, 0.36, 0), Vector3(0.14, 0.21, 0.36), 8)
		"garden_trowel":
			shapes._cylinder(surface, size, Vector3(-0.30, 0.03, 0), Vector3(0.39, 0.77, 0.49), 8, true)
			_rod(surface, shapes, size, Vector3(-0.17, 0.12, 0), Vector3(0.10, -0.14, 0), 0.075)
			_scoop(surface, shapes, size)
		"hand_rake":
			shapes._cylinder(surface, size, Vector3(-0.29, 0.11, 0), Vector3(0.41, 0.65, 0.28), 8, true)
			_rod(surface, shapes, size, Vector3(-0.16, 0.14, 0), Vector3(0.23, 0.22, 0), 0.055)
			shapes._box(surface, size, Vector3(0.23, 0.20, 0), Vector3(0.095, 0.25, 0.96))
			for z in [-0.42, -0.21, 0, 0.21, 0.42]:
				_rod(surface, shapes, size, Vector3(0.24, 0.20, z), Vector3(0.45, 0.12, z), 0.051)
				_rod(surface, shapes, size, Vector3(0.45, 0.12, z), Vector3(0.45, -0.43, z), 0.05)
		"mini_hose_reel":
			for z in [-0.36, 0.36]:
				shapes._cylinder(surface, size, Vector3(0, 0.08, z), Vector3(0.88, 0.77, 0.14), 10, false, true)
			shapes._cylinder(surface, size, Vector3(0, 0.08, 0), Vector3(0.55, 0.52, 0.74), 8, false, true)
			for z in [-0.22, -0.05, 0.12, 0.29]:
				var coil := TorusMesh.new()
				coil.inner_radius = 0.38
				coil.outer_radius = 0.5
				coil.rings = 10
				coil.ring_segments = 5
				shapes._append(surface, coil, size, Vector3(0, 0.08, z), Vector3(0.72, 0.65, 0.64), Basis(Vector3.RIGHT, PI / 2))
			shapes._box(surface, size, Vector3(0, -0.42, 0), Vector3(0.97, 0.14, 0.97))
			_rod(surface, shapes, size, Vector3(0, 0.08, 0.41), Vector3(0.30, 0.08, 0.45), 0.031)
			shapes._box(surface, size, Vector3(0.30, 0.08, 0.46), Vector3(0.10, 0.13, 0.08))
		"plant_marker":
			shapes._box(surface, size, Vector3(0, 0.20, 0), Vector3(0.97, 0.59, 0.49))
			shapes._box(surface, size, Vector3(0, -0.19, 0), Vector3(0.19, 0.39, 0.40))
			shapes._cone(surface, size, Vector3(0, -0.40, 0), Vector3(0.19, 0.17, 0.40), false, true)
			for y in [0.14, 0.28]:
				shapes._box(surface, size, Vector3(0, y, 0.30), Vector3(0.68, 0.035, 0.12))
		"seed_packet":
			shapes._box(surface, size, Vector3(0, -0.08, 0), Vector3(0.99, 0.73, 0.99))
			for z in [-0.43, 0.43]:
				shapes._box(surface, size, Vector3(0, 0.27, z), Vector3(0.96, 0.28, 0.13))
			shapes._box(surface, size, Vector3(0, 0.28, 0.02), Vector3(0.06, 0.13, 0.42))
			for side in [-1, 1]:
				_oval(surface, shapes, size, Vector3(side * 0.15, 0.31, -0.03 - side * 0.09), Vector3(0.32, 0.34, 0.12), Basis(Vector3.UP, side * 0.47))
			shapes._cylinder(surface, size, Vector3(0, 0.34, -0.29), Vector3(0.25, 0.23, 0.17), 8)
		"seedling_tray":
			for x in [-0.32, 0, 0.32]:
				for z in [-0.24, 0.24]:
					_bowl(surface, shapes, size, Vector3(x, -0.06, z), Vector3(0.32, 0.82, 0.48), 0.55)
			for z in [-0.45, 0, 0.45]:
				shapes._box(surface, size, Vector3(0, 0.38, z), Vector3(0.99, 0.15, 0.09))
		"flowerpot":
			_bowl(surface, shapes, size, Vector3.ZERO, Vector3(0.94, 0.94, 0.94), 0.57)
			shapes._ring(surface, size, Vector3(0, 0.40, 0), Vector3(0.99, 0.34, 0.99))
		"mini_greenhouse":
			shapes._box(surface, size, Vector3(0, -0.42, 0), Vector3(0.98, 0.14, 0.98))
			for z in [-0.44, 0, 0.44]:
				for x in [-0.44, 0.44]:
					_rod(surface, shapes, size, Vector3(x, -0.37, z), Vector3(x, 0.10, z), 0.03)
					_rod(surface, shapes, size, Vector3(x, 0.10, z), Vector3(0, 0.45, z), 0.03)
			for x in [-0.44, 0, 0.44]:
				var y := 0.45 if x == 0 else 0.10
				_rod(surface, shapes, size, Vector3(x, y, -0.44), Vector3(x, y, 0.44), 0.03)
			shapes._box(surface, size, Vector3(0.19, -0.14, 0.44), Vector3(0.05, 0.45, 0.045))
		"birdhouse":
			shapes._box(surface, size, Vector3(0, -0.17, -0.14), Vector3(0.68, 0.56, 0.60))
			var entrance := TorusMesh.new()
			entrance.inner_radius = 0.22
			entrance.outer_radius = 0.5
			entrance.rings = 12
			entrance.ring_segments = 6
			shapes._append(surface, entrance, size, Vector3(0, 0.015, 0.17), Vector3(0.66, 0.36, 0.23), Basis(Vector3.RIGHT, PI / 2))
			_roof(surface, shapes, size, 0.46, 0.44, 0.09)
			shapes._cylinder(surface, size, Vector3(0, -0.22, 0.31), Vector3(0.13, 0.08, 0.35), 6, false, true)
		"mini_birdbath":
			shapes._cylinder(surface, size, Vector3(0, -0.41, 0), Vector3(0.72, 0.16, 0.73), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.11, 0), Vector3(0.25, 0.57, 0.25), 6)
			_bowl(surface, shapes, size, Vector3(0, 0.29, 0), Vector3(0.98, 0.34, 0.98), 0.55)
		"wind_chime":
			shapes._cone(surface, size, Vector3(0, 0.40, 0), Vector3(0.98, 0.18, 0.93))
			for index in 4:
				var angle := TAU * index / 4
				var x := 0.36 * cos(angle)
				var z := 0.36 * sin(angle)
				var end := -0.16 - 0.065 * index
				_rod(surface, shapes, size, Vector3(x, 0.32, z), Vector3(x, end, z), 0.014)
				shapes._cylinder(surface, size, Vector3(x, end + 0.14, z), Vector3(0.13, 0.28, 0.16), 6)
			_rod(surface, shapes, size, Vector3(0, 0.33, 0), Vector3(0, -0.44, 0), 0.016)
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.24, 0.16, 0.075), PI / 4)
		"garden_gnome":
			for side in [-1, 1]:
				_oval(surface, shapes, size, Vector3(side * 0.22, -0.40, 0.14), Vector3(0.44, 0.18, 0.65))
				_oval(surface, shapes, size, Vector3(side * 0.35, -0.15, 0.02), Vector3(0.27, 0.36, 0.46))
			_oval(surface, shapes, size, Vector3(0, -0.16, 0), Vector3(0.77, 0.47, 0.83))
			_oval(surface, shapes, size, Vector3(0, 0.09, 0.01), Vector3(0.62, 0.34, 0.70))
			shapes._cone(surface, size, Vector3(0, 0.30, 0), Vector3(0.84, 0.40, 0.82))
			shapes._cone(surface, size, Vector3(0, -0.04, 0.29), Vector3(0.64, 0.32, 0.37), false, true)
			_oval(surface, shapes, size, Vector3(0, 0.10, 0.39), Vector3(0.20, 0.14, 0.20))
		"potted_fern":
			_bowl(surface, shapes, size, Vector3(0, -0.30, 0), Vector3(0.44, 0.36, 0.48), 0.7)
			for branch in 5:
				var angle := TAU * branch / 5
				var outward := Vector3(cos(angle), 0, sin(angle))
				var sideways := Vector3(-outward.z, 0, outward.x)
				var stem_base := Vector3(0, -0.31, 0)
				var bend := outward * 0.18 + Vector3.UP * 0.28
				var tip := outward * 0.46 + Vector3.UP * (0.27 + 0.043 * branch)
				_rod(surface, shapes, size, stem_base, bend, 0.014)
				_rod(surface, shapes, size, bend, tip, 0.011)
				for fraction in [0.23, 0.49, 0.76]:
					var center := bend.lerp(tip, fraction)
					for side in [-1, 1]:
						var leaf_tip: Vector3 = center + outward * 0.077 + sideways * side * (0.12 - 0.07 * fraction)
						_leaf(surface, shapes, size, center, leaf_tip, 0.032)
		"potted_cactus":
			_bowl(surface, shapes, size, Vector3(0, -0.31, 0), Vector3(0.58, 0.36, 0.98), 0.67)
			_oval(surface, shapes, size, Vector3(0, 0.10, 0), Vector3(0.37, 0.79, 0.46))
			_rod(surface, shapes, size, Vector3(0.09, 0.03, 0), Vector3(0.35, 0.04, 0), 0.07)
			_oval(surface, shapes, size, Vector3(0.36, 0.18, 0), Vector3(0.25, 0.45, 0.31))
			_rod(surface, shapes, size, Vector3(-0.09, -0.06, 0), Vector3(-0.34, -0.05, 0), 0.065)
			_oval(surface, shapes, size, Vector3(-0.35, 0.05, 0), Vector3(0.24, 0.34, 0.34))
		"bonsai":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.95, 0.19, 0.94))
			shapes._box(surface, size, Vector3(0, -0.28, 0), Vector3(0.97, 0.075, 0.97))
			var fork := Vector3(-0.15, 0.02, 0.02)
			_rod(surface, shapes, size, Vector3(0.08, -0.26, 0), fork, 0.065)
			_rod(surface, shapes, size, fork, Vector3(0.06, 0.36, -0.12), 0.043)
			_rod(surface, shapes, size, fork, Vector3(-0.34, 0.21, 0.06), 0.038)
			_rod(surface, shapes, size, fork, Vector3(0.28, 0.13, 0.24), 0.034)
			_oval(surface, shapes, size, Vector3(-0.29, 0.21, 0.03), Vector3(0.42, 0.17, 0.67))
			_oval(surface, shapes, size, Vector3(0.28, 0.15, 0.17), Vector3(0.43, 0.18, 0.62))
			_oval(surface, shapes, size, Vector3(0.05, 0.38, -0.13), Vector3(0.58, 0.20, 0.73))
		"sunflower_stem":
			_rod(surface, shapes, size, Vector3(0, -0.48, 0), Vector3(0, 0.26, 0), 0.035)
			_leaf(surface, shapes, size, Vector3(0, -0.23, 0), Vector3(0.36, -0.10, 0.41), 0.11)
			_leaf(surface, shapes, size, Vector3(0, -0.06, 0), Vector3(-0.33, 0.04, -0.38), 0.10)
			shapes._cylinder(surface, size, Vector3(0, 0.214, 0), Vector3(0.57, 0.26, 0.42), 12, false, true)
			for petal in 10:
				var angle := TAU * petal / 10
				var center := Vector3(cos(angle) * 0.36, 0.214 + sin(angle) * 0.17, 0.04)
				_oval(surface, shapes, size, center, Vector3(0.25, 0.088, 0.15), Basis(Vector3.BACK, angle))
		"tulip_stem":
			_rod(surface, shapes, size, Vector3(0, -0.47, 0), Vector3(0, 0.25, 0), 0.031)
			_leaf(surface, shapes, size, Vector3(0, -0.30, 0), Vector3(-0.45, 0.17, -0.28), 0.075)
			_leaf(surface, shapes, size, Vector3(0, -0.16, 0), Vector3(0.45, 0.18, 0.35), 0.074)
			_oval(surface, shapes, size, Vector3(0, 0.32, 0), Vector3(0.75, 0.29, 0.75))
			for index in 3:
				var angle := TAU * index / 3
				_oval(surface, shapes, size, Vector3(cos(angle) * 0.18, 0.38, sin(angle) * 0.18), Vector3(0.58, 0.24, 0.37), Basis(Vector3.UP, -angle))
		"pine_cone":
			_oval(surface, shapes, size, Vector3(0, -0.04, 0), Vector3(0.68, 0.84, 0.68))
			for row in 4:
				var radius := [0.31, 0.35, 0.31, 0.22][row] as float
				for scale_index in 6:
					var angle := TAU * (scale_index + row * 0.5) / 6
					var turn := Basis(Vector3.UP, -angle) * Basis(Vector3.BACK, 0.45)
					var center := Vector3(cos(angle) * radius, -0.30 + row * 0.19, sin(angle) * radius)
					_oval(surface, shapes, size, center, Vector3(0.28, 0.21, 0.27), turn, true)
			_oval(surface, shapes, size, Vector3(0, 0.39, 0), Vector3(0.30, 0.20, 0.31))
		"acorn":
			_oval(surface, shapes, size, Vector3(0, -0.12, 0), Vector3(0.78, 0.75, 0.78))
			shapes._cylinder(surface, size, Vector3(0, 0.14, 0), Vector3(0.96, 0.13, 0.97), 10)
			_oval(surface, shapes, size, Vector3(0, 0.21, 0), Vector3(0.96, 0.30, 0.97))
			_rod(surface, shapes, size, Vector3(0, 0.30, 0), Vector3(0.16, 0.46, -0.05), 0.06)
		"maple_leaf":
			var outline := PackedVector2Array([
				Vector2(0, -0.48), Vector2(0.14, -0.27), Vector2(0.24, -0.29),
				Vector2(0.20, -0.06), Vector2(0.46, -0.18), Vector2(0.41, 0.01),
				Vector2(0.49, 0.06), Vector2(0.28, 0.24), Vector2(0.35, 0.30),
				Vector2(0, 0.23), Vector2(-0.35, 0.30), Vector2(-0.28, 0.24),
				Vector2(-0.49, 0.06), Vector2(-0.41, 0.01), Vector2(-0.46, -0.18),
				Vector2(-0.20, -0.06), Vector2(-0.24, -0.29), Vector2(-0.14, -0.27),
			])
			_relief(surface, shapes, size, outline, 0.35, -0.36)
			_rod(surface, shapes, size, Vector3(0, 0.03, -0.32), Vector3(0.015, 0, 0.47), 0.025)
			for side in [-1, 1]:
				_rod(surface, shapes, size, Vector3(0, 0.21, 0.12), Vector3(side * 0.30, 0.09, -0.05), 0.014)
		"scallop_shell":
			var fan := PackedVector2Array([Vector2(-0.18, 0.43), Vector2(0, 0.48), Vector2(0.18, 0.43)])
			for segment in 11:
				var angle := PI * segment / 10
				fan.append(Vector2(0.49 * cos(angle), 0.03 - 0.52 * sin(angle)))
			fan.reverse()
			_relief(surface, shapes, size, fan, 0.47, -0.46)
			for angle in [0.3, 0.72, 1.15, 1.57, 1.99, 2.42, 2.84]:
				var crest := Vector3(0.14 * cos(angle), 0.40, 0.19 - 0.25 * sin(angle))
				var edge := Vector3(0.45 * cos(angle), 0.02, 0.04 - 0.49 * sin(angle))
				_rod(surface, shapes, size, Vector3(0, 0.06, 0.38), crest, 0.026)
				_rod(surface, shapes, size, crest, edge, 0.026)
		"sea_star_model":
			var outline := PackedVector2Array()
			for index in 10:
				var angle := TAU * index / 10 - PI / 2
				var radius := 0.49 if index % 2 == 0 else 0.18
				outline.append(Vector2(cos(angle), sin(angle)) * radius)
			_relief(surface, shapes, size, outline, 0.37, -0.49)
			for index in 5:
				var angle := TAU * index / 5 - PI / 2
				_oval(surface, shapes, size, Vector3(0.16 * cos(angle), 0.25, 0.16 * sin(angle)), Vector3(0.065, 0.18, 0.065))
		"spiral_tomato_support_model":
			_rod(surface, shapes, size, Vector3(0, -0.46, 0), Vector3(0, -0.30, 0), 0.048)
			_rod(surface, shapes, size, Vector3(0, -0.30, 0), Vector3(0.35, -0.30, 0), 0.048)
			var start := Vector3(0.35, -0.30, 0)
			for index in range(1, 11):
				var angle := TAU * index / 5.0
				var finish := Vector3(0.35 * cos(angle), -0.30 + index * 0.071, 0.35 * sin(angle))
				_rod(surface, shapes, size, start, finish, 0.048)
				start = finish
		"quartz_cluster":
			shapes._cylinder(surface, size, Vector3(0, -0.36, 0), Vector3(0.99, 0.25, 0.95), 7)
			_crystal(surface, shapes, size, Vector3(-0.13, -0.29, 0.02), Vector3(-0.16, 0.32, 0.04), 0.16)
			_crystal(surface, shapes, size, Vector3(0.03, -0.29, -0.06), Vector3(0.30, 0.22, -0.18), 0.125)
			_crystal(surface, shapes, size, Vector3(0.08, -0.31, 0.14), Vector3(0.16, 0.03, 0.34), 0.11)
		"insect_hotel":
			shapes._box(surface, size, Vector3(0, -0.15, -0.32), Vector3(0.86, 0.67, 0.26))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.40, -0.15, 0), Vector3(0.09, 0.66, 0.88))
			for y in [-0.45, -0.12]:
				shapes._box(surface, size, Vector3(0, y, 0), Vector3(0.89, 0.09, 0.96))
			_roof(surface, shapes, size, 0.42, 0.44, 0.16)
			for x in [-0.24, 0, 0.24]:
				for y in [-0.32, -0.24, 0.02, 0.10]:
					shapes._cylinder(surface, size, Vector3(x, y, 0.04), Vector3(0.18, 0.063, 0.67), 6, false, true)
		"rain_gauge":
			shapes._cone(surface, size, Vector3(-0.20, -0.35, 0), Vector3(0.14, 0.28, 0.29), false, true)
			shapes._box(surface, size, Vector3(-0.20, -0.10, 0.02), Vector3(0.14, 0.61, 0.30))
			_bowl(surface, shapes, size, Vector3(0.07, 0.14, 0), Vector3(0.83, 0.70, 0.96), 0.52)
			for y in [-0.08, 0.02, 0.12, 0.22, 0.32]:
				shapes._box(surface, size, Vector3(0.08, y, 0.315 + 0.34 * y), Vector3(0.27, 0.025, 0.08))
		"gutter_rain_chain":
			shapes._cylinder(surface, size, Vector3(0, -0.07, 0), Vector3(0.10, 0.82, 0.10), 6)
			for y in [-0.38, -0.14, 0.10]:
				_bowl(surface, shapes, size, Vector3(0, y, 0), Vector3(0.96, 0.19, 0.96), 0.42)
			shapes._box(surface, size, Vector3(0, 0.40, 0), Vector3(0.09, 0.17, 0.09))
			shapes._box(surface, size, Vector3(0.14, 0.46, 0), Vector3(0.29, 0.063, 0.10))
			shapes._box(surface, size, Vector3(0.26, 0.40, 0), Vector3(0.08, 0.13, 0.09))
		"mini_wheelbarrow":
			shapes._box(surface, size, Vector3(-0.09, 0.02, 0), Vector3(0.52, 0.08, 0.69))
			for z in [-0.38, 0.38]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(-0.09, 0.19, z), Vector3(0.55, 0.33, 0.14), Basis(Vector3.RIGHT, signf(z) * 0.3))
				_rod(surface, shapes, size, Vector3(-0.28, -0.07, z * 0.75), Vector3(0.47, 0.05, z), 0.032)
				_rod(surface, shapes, size, Vector3(0.19, -0.02, z * 0.8), Vector3(0.12, -0.36, z), 0.032)
			for x in [-0.36, 0.17]:
				shapes._box(surface, size, Vector3(x, 0.19, 0), Vector3(0.08, 0.31, 0.77))
			shapes._cylinder(surface, size, Vector3(-0.35, -0.24, 0), Vector3(0.25, 0.48, 0.19), 12, false, true)
		"oscillating_sprinkler":
			for z in [-0.37, 0.37]:
				shapes._box(surface, size, Vector3(0, -0.41, z), Vector3(0.97, 0.15, 0.2))
			shapes._box(surface, size, Vector3(-0.37, -0.10, 0), Vector3(0.22, 0.62, 0.74))
			shapes._box(surface, size, Vector3(0.38, -0.12, 0), Vector3(0.16, 0.58, 0.72))
			shapes._cylinder(surface, size, Vector3(0, 0.17, 0), Vector3(0.73, 0.17, 0.18), 8, true)
			for i in range(7):
				shapes._cylinder(surface, size, Vector3((i - 3) * 0.092, 0.30, 0), Vector3(0.032, 0.19, 0.075), 6)
		"hanging_bird_feeder":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.95, 0.10, 0.95))
			for x in [-0.35, 0.35]:
				for z in [-0.32, 0.32]:
					shapes._box(surface, size, Vector3(x, -0.09, z), Vector3(0.075, 0.58, 0.085))
			_roof(surface, shapes, size, 0.47, 0.47, 0.17)
			_rod(surface, shapes, size, Vector3(-0.10, 0.42, 0), Vector3(0.10, 0.42, 0), 0.024)
		"garden_scarecrow":
			_rod(surface, shapes, size, Vector3(0, -0.48, 0), Vector3(0, 0.25, 0), 0.043)
			_rod(surface, shapes, size, Vector3(-0.46, 0.14, 0), Vector3(0.45, 0.12, 0), 0.06)
			shapes._box(surface, size, Vector3(0, -0.04, 0), Vector3(0.42, 0.32, 0.75))
			_oval(surface, shapes, size, Vector3(0, 0.29, 0), Vector3(0.34, 0.23, 0.68))
			shapes._cylinder(surface, size, Vector3(0, 0.38, 0), Vector3(0.57, 0.047, 0.92), 8)
			shapes._cone(surface, size, Vector3(0, 0.43, 0), Vector3(0.38, 0.13, 0.67))
		"soil_sieve":
			var rim := TorusMesh.new()
			rim.inner_radius = 0.424
			rim.outer_radius = 0.5
			rim.rings = 14
			rim.ring_segments = 5
			shapes._append(surface, rim, size, Vector3(0, -0.12, 0), Vector3(1, 0.88, 1))
			for i in range(-3, 4):
				var offset := i * 0.105
				var span := 2.0 * sqrt(0.45 * 0.45 - offset * offset)
				shapes._box(surface, size, Vector3(offset, -0.15, 0), Vector3(0.019, 0.09, span))
				shapes._box(surface, size, Vector3(0, -0.15, offset), Vector3(span, 0.09, 0.019))
			for x in [-0.41, 0.41]:
				shapes._box(surface, size, Vector3(x, 0.17, 0), Vector3(0.17, 0.24, 0.33))
		"draw_garden_hoe":
			shapes._cylinder(surface, size, Vector3(-0.12, 0.27, 0), Vector3(0.73, 0.22, 0.26), 8, true)
			_rod(surface, shapes, size, Vector3(0.23, 0.26, 0), Vector3(0.39, -0.19, 0), 0.055)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.365, -0.23, 0), Vector3(0.095, 0.52, 0.99), Basis(Vector3.BACK, -0.18))
		"vented_plant_cloche":
			var dome := SphereMesh.new()
			dome.is_hemisphere = true
			dome.radial_segments = 10
			dome.rings = 4
			shapes._append(surface, dome, size, Vector3(0, -0.39, 0), Vector3(0.95, 0.74, 0.93))
			shapes._cylinder(surface, size, Vector3(0, -0.41, 0), Vector3(1, 0.10, 0.97), 12)
			shapes._cylinder(surface, size, Vector3(0, 0.34, 0), Vector3(0.38, 0.07, 0.39), 8)
			shapes._box(surface, size, Vector3(0, 0.43, 0), Vector3(0.32, 0.13, 0.09))
		"potted_bamboo":
			_bowl(surface, shapes, size, Vector3(0, -0.34, 0), Vector3(0.9, 0.31, 0.86), 0.76)
			for x in [-0.22, 0, 0.19]:
				var top: float = 0.40 - absf(x) * 0.7
				_rod(surface, shapes, size, Vector3(x, -0.26, 0), Vector3(x, top, 0), 0.035)
				for y in [-0.15, 0.02, 0.17]:
					shapes._cylinder(surface, size, Vector3(x, y, 0), Vector3(0.10, 0.027, 0.09), 5)
				_leaf(surface, shapes, size, Vector3(x, top - 0.05, 0), Vector3(x + 0.17, top + 0.04, 0.22), 0.055)
				_leaf(surface, shapes, size, Vector3(x, top - 0.12, 0), Vector3(x - 0.17, top - 0.07, -0.30), 0.072)
		"lavender_bundle":
			for i in range(5):
				var x := (i - 2) * 0.16
				var top := 0.43 - absf(x) * 0.34
				_rod(surface, shapes, size, Vector3(x * 0.25, -0.45, 0), Vector3(x, top, x * 0.35), 0.021)
				for n in range(3):
					_oval(surface, shapes, size, Vector3(x + (n % 2 - 0.5) * 0.045, top - n * 0.054, x * 0.35), Vector3(0.12, 0.088, 0.16), Basis.IDENTITY, true)
			shapes._cylinder(surface, size, Vector3(0, -0.27, 0), Vector3(0.33, 0.054, 0.28), 8)
		"cattail_reeds":
			for tip in [Vector3(-0.23, 0.34, 0), Vector3(0.20, 0.30, 0.15), Vector3(0.03, 0.39, -0.2)]:
				_rod(surface, shapes, size, Vector3(tip.x * 0.22, -0.46, 0), tip, 0.029)
				shapes._cylinder(surface, size, tip - Vector3(0, 0.12, 0), Vector3(0.15, 0.22, 0.22), 8)
			_leaf(surface, shapes, size, Vector3(0, -0.31, 0), Vector3(-0.45, 0.19, 0.21), 0.075)
			_leaf(surface, shapes, size, Vector3(0.03, -0.35, 0), Vector3(0.43, 0.11, -0.30), 0.087)
		_:
			return false
	return true

static func _oval(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, rotation := Basis.IDENTITY, small_detail := false) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 5 if small_detail else 7
	mesh.rings = 1 if small_detail else 2
	shapes._append(surface, mesh, size, center, scale, rotation)

static func _rod(surface: SurfaceTool, shapes: Script, size: Vector3, start: Vector3, finish: Vector3, radius: float) -> void:
	var axis := finish - start
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = 0.5
	mesh.bottom_radius = 0.5
	mesh.radial_segments = 6
	mesh.rings = 0
	var rotation := Basis(Quaternion(Vector3.UP, axis.normalized()))
	shapes._append(surface, mesh, size, (start + finish) * 0.5, Vector3(radius * 2, axis.length(), radius * 2), rotation)

static func _leaf(surface: SurfaceTool, shapes: Script, size: Vector3, start: Vector3, tip: Vector3, width: float) -> void:
	var axis := tip - start
	var rotation := Basis(Quaternion(Vector3.RIGHT, axis.normalized()))
	var contour := [Vector3(-0.5, 0, 0), Vector3(-0.08, 0, 0.5), Vector3(0.5, 0, 0), Vector3(-0.08, 0, -0.5)]
	var blade := SurfaceTool.new()
	blade.begin(Mesh.PRIMITIVE_TRIANGLES)
	for index in contour.size():
		var a: Vector3 = contour[index]
		var b: Vector3 = contour[(index + 1) % contour.size()]
		_face(blade, a, Vector3(-0.08, 0.5, 0), b)
		_face(blade, a, b, Vector3(-0.08, -0.5, 0))
	blade.generate_normals()
	blade.index()
	shapes._append(surface, blade.commit(), size, (start + tip) * 0.5, Vector3(axis.length(), 0.049, width * 2), rotation)

static func _roof(surface: SurfaceTool, shapes: Script, size: Vector3, half_width: float, half_depth: float, eave: float) -> void:
	var gable_height := 0.45 - eave
	var slope := atan2(gable_height, half_width)
	var panel_length := Vector2(half_width, gable_height).length()
	for side in [-1, 1]:
		var center := Vector3(side * half_width * 0.5, eave + gable_height * 0.5, 0)
		shapes._append(surface, BoxMesh.new(), size, center, Vector3(panel_length, 0.09, half_depth * 2), Basis(Vector3.BACK, -side * slope))

static func _crystal(surface: SurfaceTool, shapes: Script, size: Vector3, start: Vector3, shoulder: Vector3, radius: float) -> void:
	_rod(surface, shapes, size, start, shoulder, radius)
	var axis := (shoulder - start).normalized()
	var tip_length := radius * 1.13
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = 0.0
	mesh.bottom_radius = 0.5
	mesh.radial_segments = 6
	mesh.rings = 0
	var rotation := Basis(Quaternion(Vector3.UP, axis))
	shapes._append(surface, mesh, size, shoulder + axis * tip_length * 0.5, Vector3(radius * 2, tip_length, radius * 2), rotation)

static func _scoop(surface: SurfaceTool, shapes: Script, size: Vector3) -> void:
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_smooth_group(-1)
	var rim := PackedVector3Array([
		Vector3(0.50, -0.14, 0), Vector3(0.37, -0.07, 0.31),
		Vector3(0.20, -0.07, 0.49), Vector3(0.04, -0.09, 0.37),
		Vector3(-0.02, -0.14, 0.11), Vector3(-0.02, -0.14, -0.11),
		Vector3(0.04, -0.09, -0.37), Vector3(0.20, -0.07, -0.49),
		Vector3(0.37, -0.07, -0.31),
	])
	var inner := Vector3(0.19, -0.34, 0)
	var underside := inner - Vector3.UP * 0.11
	for index in rim.size():
		var a := rim[index]
		var b := rim[(index + 1) % rim.size()]
		_face(builder, inner, a, b)
		_face(builder, underside, b, a)
	builder.generate_normals()
	builder.index()
	shapes._append(surface, builder.commit(), size, Vector3.ZERO, Vector3.ONE)

static func _bowl(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, foot_ratio: float) -> void:
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_smooth_group(-1)
	# Revolve an outer wall, rim, inner wall, and floor around the vertical axis.
	var profile := PackedVector2Array([Vector2(0, -0.5), Vector2(0.5 * foot_ratio, -0.5), Vector2(0.5, 0.5), Vector2(0.42, 0.5), Vector2(0.42 * foot_ratio, -0.28), Vector2(0, -0.28)])
	for segment in 10:
		var angle := TAU * segment / 10
		var next_angle := TAU * (segment + 1) / 10
		var direction := Vector3(cos(angle), 0, sin(angle))
		var next_direction := Vector3(cos(next_angle), 0, sin(next_angle))
		for row in profile.size() - 1:
			var bottom := profile[row]
			var top := profile[row + 1]
			var a := direction * bottom.x + Vector3.UP * bottom.y
			var b := next_direction * bottom.x + Vector3.UP * bottom.y
			var c := next_direction * top.x + Vector3.UP * top.y
			var d := direction * top.x + Vector3.UP * top.y
			if bottom.x > 0:
				_face(builder, a, b, c)
			if top.x > 0:
				_face(builder, a, c, d)
	builder.generate_normals()
	builder.index()
	shapes._append(surface, builder.commit(), size, center, scale)

static func _relief(surface: SurfaceTool, shapes: Script, size: Vector3, outline: PackedVector2Array, top: float, base: float) -> void:
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_smooth_group(-1)
	for index in outline.size():
		var a := outline[index]
		var b := outline[(index + 1) % outline.size()]
		var a_top := Vector3(a.x, 0, a.y)
		var b_top := Vector3(b.x, 0, b.y)
		var a_base := a_top + Vector3.UP * base
		var b_base := b_top + Vector3.UP * base
		_face(builder, Vector3.UP * top, a_top, b_top)
		_face(builder, a_top, a_base, b_base)
		_face(builder, a_top, b_base, b_top)
		_face(builder, Vector3.UP * base, b_base, a_base)
	builder.generate_normals()
	builder.index()
	shapes._append(surface, builder.commit(), size, Vector3.ZERO, Vector3.ONE)

static func _face(builder: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	builder.add_vertex(a)
	builder.add_vertex(b)
	builder.add_vertex(c)
