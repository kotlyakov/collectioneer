extends RefCounted

const ITEMS := [
	{"type": "rubber_duck", "name": "Уточка", "size_m": Vector3(0.10, 0.08, 0.07), "mass_kg": 0.04},
	{"type": "teddy_bear", "name": "Медвежонок", "size_m": Vector3(0.15, 0.23, 0.11), "mass_kg": 0.13},
	{"type": "toy_robot", "name": "Робот", "size_m": Vector3(0.12, 0.19, 0.07), "mass_kg": 0.15},
	{"type": "toy_dinosaur", "name": "Динозавр", "size_m": Vector3(0.20, 0.13, 0.07), "mass_kg": 0.09},
	{"type": "toy_giraffe", "name": "Жираф", "size_m": Vector3(0.12, 0.19, 0.07), "mass_kg": 0.08},
	{"type": "toy_elephant", "name": "Слонёнок", "size_m": Vector3(0.16, 0.11, 0.09), "mass_kg": 0.10},
	{"type": "toy_turtle", "name": "Черепашка", "size_m": Vector3(0.13, 0.055, 0.095), "mass_kg": 0.06},
	{"type": "toy_penguin", "name": "Пингвин", "size_m": Vector3(0.105, 0.14, 0.08), "mass_kg": 0.08},
	{"type": "toy_owl", "name": "Совёнок", "size_m": Vector3(0.10, 0.13, 0.07), "mass_kg": 0.07},
	{"type": "toy_crab", "name": "Крабик", "size_m": Vector3(0.15, 0.047, 0.11), "mass_kg": 0.05},
	{"type": "toy_submarine", "name": "Подлодка", "size_m": Vector3(0.17, 0.08, 0.07), "mass_kg": 0.11},
	{"type": "toy_helicopter", "name": "Вертолёт", "size_m": Vector3(0.19, 0.095, 0.16), "mass_kg": 0.12},
	{"type": "toy_tractor", "name": "Трактор", "size_m": Vector3(0.16, 0.12, 0.10), "mass_kg": 0.14},
	{"type": "toy_bus", "name": "Автобус", "size_m": Vector3(0.18, 0.085, 0.07), "mass_kg": 0.13},
	{"type": "toy_skate", "name": "Фингерборд", "size_m": Vector3(0.10, 0.027, 0.038), "mass_kg": 0.028},
	{"type": "toy_piano", "name": "Пианино", "size_m": Vector3(0.22, 0.06, 0.13), "mass_kg": 0.24},
	{"type": "toy_xylophone", "name": "Ксилофон", "size_m": Vector3(0.21, 0.034, 0.12), "mass_kg": 0.23},
	{"type": "toy_guitar", "name": "Мини-гитара", "size_m": Vector3(0.29, 0.045, 0.12), "mass_kg": 0.19},
	{"type": "toy_kite", "name": "Воздушный змей", "size_m": Vector3(0.20, 0.018, 0.20), "mass_kg": 0.045},
	{"type": "toy_yoyo", "name": "Йо-йо", "size_m": Vector3(0.064, 0.035, 0.064), "mass_kg": 0.06},
	{"type": "toy_kendama", "name": "Кэндама", "size_m": Vector3(0.115, 0.18, 0.061), "mass_kg": 0.12},
	{"type": "toy_shuttlecock", "name": "Воланчик", "size_m": Vector3(0.065, 0.078, 0.065), "mass_kg": 0.006},
	{"type": "toy_pin", "name": "Кегля", "size_m": Vector3(0.068, 0.16, 0.068), "mass_kg": 0.05},
	{"type": "toy_chess_rook", "name": "Шахматная ладья", "size_m": Vector3(0.038, 0.057, 0.038), "mass_kg": 0.024},
	{"type": "toy_chess_pawn", "name": "Шахматная пешка", "size_m": Vector3(0.032, 0.049, 0.032), "mass_kg": 0.016},
	{"type": "toy_castle", "name": "Игрушечный замок", "size_m": Vector3(0.17, 0.15, 0.11), "mass_kg": 0.15},
	{"type": "toy_crown", "name": "Корона", "size_m": Vector3(0.16, 0.076, 0.15), "mass_kg": 0.04},
	{"type": "toy_trophy", "name": "Призовой кубок", "size_m": Vector3(0.11, 0.14, 0.07), "mass_kg": 0.085},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"rubber_duck":
			shapes._cylinder(surface, size, Vector3(-0.15, -0.22, 0), Vector3(0.68, 0.55, 0.98), 6, true)
			shapes._cylinder(surface, size, Vector3(0.20, 0.16, 0), Vector3(0.45, 0.62, 0.62), 6)
			shapes._box(surface, size, Vector3(0.36, 0.11, 0), Vector3(0.28, 0.18, 0.45))
		"teddy_bear":
			shapes._cylinder(surface, size, Vector3(0, -0.11, 0), Vector3(0.58, 0.52, 0.79), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.23, 0), Vector3(0.62, 0.40, 0.85), 6)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.27, 0.41, 0), Vector3(0.17, 0.17, 0.27))
				shapes._box(surface, size, Vector3(side * 0.37, -0.13, 0), Vector3(0.24, 0.24, 0.44))
				shapes._box(surface, size, Vector3(side * 0.18, -0.39, 0.14), Vector3(0.25, 0.19, 0.68))
		"toy_robot":
			shapes._box(surface, size, Vector3(0, 0.02, 0), Vector3(0.61, 0.37, 0.92))
			shapes._box(surface, size, Vector3(0, 0.31, 0), Vector3(0.47, 0.22, 0.74))
			shapes._box(surface, size, Vector3(0, 0.44, 0), Vector3(0.08, 0.12, 0.09))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.40, 0, 0), Vector3(0.18, 0.29, 0.46))
				shapes._box(surface, size, Vector3(side * 0.18, -0.32, 0), Vector3(0.22, 0.35, 0.55))
		"toy_dinosaur":
			shapes._cylinder(surface, size, Vector3(-0.08, -0.08, 0), Vector3(0.54, 0.54, 0.82), 6, true)
			shapes._box(surface, size, Vector3(0.18, 0.22, 0), Vector3(0.16, 0.43, 0.50))
			shapes._box(surface, size, Vector3(0.34, 0.36, 0), Vector3(0.30, 0.27, 0.62))
			shapes._box(surface, size, Vector3(-0.34, -0.11, 0), Vector3(0.31, 0.19, 0.24))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.03, -0.34, side * 0.26), Vector3(0.15, 0.31, 0.32))
		"toy_giraffe":
			shapes._box(surface, size, Vector3(-0.11, -0.11, 0), Vector3(0.64, 0.30, 0.66))
			shapes._box(surface, size, Vector3(0.19, 0.15, 0), Vector3(0.18, 0.51, 0.38))
			shapes._box(surface, size, Vector3(0.31, 0.39, 0), Vector3(0.34, 0.15, 0.53))
			for x in [-0.31, 0.13]:
				for side in [-1, 1]:
					shapes._box(surface, size, Vector3(x, -0.37, side * 0.25), Vector3(0.13, 0.24, 0.18))
		"toy_elephant":
			shapes._box(surface, size, Vector3(-0.14, -0.03, 0), Vector3(0.62, 0.64, 0.68))
			shapes._box(surface, size, Vector3(0.22, 0.16, 0), Vector3(0.35, 0.62, 0.60))
			shapes._box(surface, size, Vector3(0.42, -0.12, 0), Vector3(0.15, 0.61, 0.25))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0.14, 0.13, side * 0.37), Vector3(0.25, 0.60, 0.24))
				shapes._box(surface, size, Vector3(-0.16, -0.35, side * 0.24), Vector3(0.40, 0.29, 0.25))
		"toy_turtle":
			shapes._cone(surface, size, Vector3(-0.12, 0.15, 0), Vector3(0.74, 0.69, 0.94))
			shapes._box(surface, size, Vector3(-0.11, -0.23, 0), Vector3(0.71, 0.29, 0.87))
			shapes._box(surface, size, Vector3(0.34, -0.12, 0), Vector3(0.31, 0.34, 0.37))
			for side in [-1, 1]:
				for x in [-0.32, 0.12]:
					shapes._box(surface, size, Vector3(x, -0.33, side * 0.38), Vector3(0.22, 0.28, 0.21))
		"toy_penguin":
			shapes._cylinder(surface, size, Vector3(0, -0.16, 0), Vector3(0.63, 0.64, 0.80), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.53, 0.41, 0.72), 6)
			shapes._box(surface, size, Vector3(0, 0.25, 0.39), Vector3(0.27, 0.12, 0.21))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.38, -0.14, 0), Vector3(0.19, 0.43, 0.25))
		"toy_owl":
			shapes._cylinder(surface, size, Vector3(0, -0.10, 0), Vector3(0.98, 0.78, 0.70), 8)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.34, 0.34, 0), Vector3(0.22, 0.31, 0.33))
				shapes._cylinder(surface, size, Vector3(side * 0.23, 0.12, 0.36), Vector3(0.36, 0.29, 0.25), 6, false, true)
		"toy_crab":
			shapes._cylinder(surface, size, Vector3(0, -0.04, -0.04), Vector3(0.55, 0.73, 0.62), 6)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.345, -0.10, 0.23), Vector3(0.18, 0.35, 0.38), side * 0.35)
				shapes._box(surface, size, Vector3(side * 0.40, 0.12, 0.34), Vector3(0.17, 0.54, 0.25))
				shapes._box(surface, size, Vector3(side * 0.34, -0.21, -0.20), Vector3(0.27, 0.20, 0.15))
		"toy_submarine":
			shapes._cylinder(surface, size, Vector3(-0.06, -0.18, 0), Vector3(0.88, 0.57, 0.69), 8, true)
			shapes._box(surface, size, Vector3(-0.09, 0.14, 0), Vector3(0.32, 0.30, 0.44))
			shapes._box(surface, size, Vector3(-0.10, 0.38, 0), Vector3(0.06, 0.22, 0.18))
			shapes._box(surface, size, Vector3(0.36, -0.18, 0), Vector3(0.15, 0.23, 0.96))
		"toy_helicopter":
			shapes._cylinder(surface, size, Vector3(0.19, -0.05, 0), Vector3(0.56, 0.61, 0.51), 6, true)
			shapes._box(surface, size, Vector3(-0.25, 0.02, 0), Vector3(0.48, 0.17, 0.17))
			shapes._box(surface, size, Vector3(-0.42, 0.15, 0), Vector3(0.13, 0.25, 0.13))
			shapes._box(surface, size, Vector3(0.12, 0.33, 0), Vector3(0.10, 0.24, 0.12))
			shapes._box(surface, size, Vector3(0.04, 0.45, 0), Vector3(0.66, 0.09, 0.86), 0.14)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0.07, -0.40, side * 0.25), Vector3(0.52, 0.14, 0.09))
		"toy_tractor":
			shapes._box(surface, size, Vector3(0, -0.10, 0), Vector3(0.98, 0.33, 0.68))
			shapes._box(surface, size, Vector3(-0.27, 0.24, 0), Vector3(0.38, 0.50, 0.69))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(-0.27, -0.20, side * 0.39), Vector3(0.46, 0.60, 0.21), 6, false, true)
				shapes._cylinder(surface, size, Vector3(0.32, -0.29, side * 0.36), Vector3(0.24, 0.41, 0.18), 6, false, true)
		"toy_bus":
			shapes._box(surface, size, Vector3(0, 0.04, 0), Vector3(0.98, 0.76, 0.79))
			shapes._box(surface, size, Vector3(-0.04, 0.43, 0), Vector3(0.84, 0.13, 0.81))
			for x in [-0.32, 0.32]:
				shapes._cylinder(surface, size, Vector3(x, -0.31, 0), Vector3(0.22, 0.37, 0.99), 8, false, true)
		"toy_skate":
			shapes._box(surface, size, Vector3(0, 0.20, 0), Vector3(0.76, 0.24, 0.96))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.43, 0.31, 0), Vector3(0.13, 0.26, 0.86))
				shapes._cylinder(surface, size, Vector3(side * 0.23, -0.22, 0), Vector3(0.14, 0.53, 0.78), 6, false, true)
		"toy_piano":
			shapes._box(surface, size, Vector3(0, -0.12, 0), Vector3(0.99, 0.71, 0.99))
			shapes._box(surface, size, Vector3(0, 0.30, 0.22), Vector3(0.90, 0.14, 0.52))
			for index in range(6):
				shapes._box(surface, size, Vector3(-0.37 + index * 0.15, 0.43, 0.20), Vector3(0.07, 0.13, 0.22))
		"toy_xylophone":
			shapes._box(surface, size, Vector3(0, -0.27, 0), Vector3(0.99, 0.44, 0.37))
			for index in range(7):
				shapes._box(surface, size, Vector3(-0.42 + index * 0.14, 0.18, 0), Vector3(0.11, 0.61, 0.99 - index * 0.105))
		"toy_guitar":
			shapes._cylinder(surface, size, Vector3(-0.27, 0, 0), Vector3(0.46, 0.94, 0.98), 8)
			shapes._cylinder(surface, size, Vector3(-0.06, 0, 0), Vector3(0.35, 0.90, 0.72), 6)
			shapes._box(surface, size, Vector3(0.18, 0.06, 0), Vector3(0.49, 0.55, 0.22))
			shapes._box(surface, size, Vector3(0.42, 0.09, 0), Vector3(0.15, 0.61, 0.44))
		"toy_kite":
			shapes._box(surface, size, Vector3(-0.07, 0, 0), Vector3(0.60, 0.38, 0.60), PI / 4)
			shapes._box(surface, size, Vector3(0.29, -0.12, 0), Vector3(0.40, 0.27, 0.054))
			shapes._box(surface, size, Vector3(0.385, -0.10, 0), Vector3(0.11, 0.37, 0.19), PI / 4)
		"toy_yoyo":
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(0, side * 0.34, 0), Vector3(0.97, 0.32, 0.97), 8)
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.47, 0.42, 0.47), 6)
		"toy_kendama":
			shapes._cylinder(surface, size, Vector3(0, -0.15, 0), Vector3(0.22, 0.69, 0.26), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.13, 0), Vector3(0.91, 0.14, 0.67), 6, true)
			shapes._cylinder(surface, size, Vector3(0.14, 0.35, 0), Vector3(0.41, 0.28, 0.76), 8)
		"toy_shuttlecock":
			shapes._cylinder(surface, size, Vector3(0, -0.35, 0), Vector3(0.41, 0.29, 0.41), 8)
			shapes._cone(surface, size, Vector3(0, 0.12, 0), Vector3(0.97, 0.74, 0.97), false, true)
		"toy_pin":
			shapes._cylinder(surface, size, Vector3(0, -0.28, 0), Vector3(0.82, 0.41, 0.82), 8)
			shapes._cone(surface, size, Vector3(0, -0.04, 0), Vector3(0.82, 0.23, 0.82))
			shapes._cylinder(surface, size, Vector3(0, 0.19, 0), Vector3(0.34, 0.43, 0.34), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.41, 0), Vector3(0.50, 0.16, 0.50), 8)
		"toy_chess_rook":
			shapes._cylinder(surface, size, Vector3(0, -0.38, 0), Vector3(0.97, 0.22, 0.97), 8)
			shapes._cylinder(surface, size, Vector3(0, -0.04, 0), Vector3(0.63, 0.54, 0.63), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.26, 0), Vector3(0.87, 0.16, 0.87), 8)
			for x in [-0.25, 0.25]:
				for z in [-0.25, 0.25]:
					shapes._box(surface, size, Vector3(x, 0.42, z), Vector3(0.22, 0.16, 0.22))
		"toy_chess_pawn":
			shapes._cylinder(surface, size, Vector3(0, -0.38, 0), Vector3(0.96, 0.22, 0.96), 8)
			shapes._cone(surface, size, Vector3(0, -0.09, 0), Vector3(0.78, 0.43, 0.78))
			shapes._cylinder(surface, size, Vector3(0, 0.11, 0), Vector3(0.56, 0.14, 0.56), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.32, 0), Vector3(0.57, 0.34, 0.57), 8)
		"toy_castle":
			shapes._box(surface, size, Vector3(0, -0.28, 0), Vector3(0.65, 0.37, 0.73))
			shapes._box(surface, size, Vector3(0, 0.25, -0.25), Vector3(0.32, 0.48, 0.38))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.34, -0.06, 0), Vector3(0.26, 0.83, 0.88))
				shapes._box(surface, size, Vector3(side * 0.34, 0.40, 0), Vector3(0.30, 0.18, 0.88))
		"toy_crown":
			shapes._ring(surface, size, Vector3(0, -0.28, 0), Vector3(0.98, 0.42, 0.98))
			for index in range(5):
				var angle := TAU * index / 5.0
				shapes._cone(surface, size, Vector3(cos(angle) * 0.36, 0.14, sin(angle) * 0.36), Vector3(0.24, 0.67, 0.24))
		"toy_trophy":
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.57, 0.16, 0.91))
			shapes._cylinder(surface, size, Vector3(0, -0.19, 0), Vector3(0.22, 0.32, 0.27), 6)
			shapes._cone(surface, size, Vector3(0, 0.21, 0), Vector3(0.65, 0.56, 0.94), false, true)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.37, 0.29, 0), Vector3(0.21, 0.12, 0.18))
				shapes._box(surface, size, Vector3(side * 0.43, 0.19, 0), Vector3(0.09, 0.26, 0.18))
		_:
			return false
	return true
