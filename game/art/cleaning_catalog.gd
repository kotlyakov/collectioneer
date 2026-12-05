extends RefCounted

const ITEMS := [
	{"type": "toy_broom", "name": "Игрушечная метла", "size_m": Vector3(0.083, 0.26, 0.055), "mass_kg": 0.054},
	{"type": "dustpan", "name": "Совок для мусора", "size_m": Vector3(0.23, 0.045, 0.14), "mass_kg": 0.088},
	{"type": "scrub_brush", "name": "Щётка для уборки", "size_m": Vector3(0.127, 0.070, 0.067), "mass_kg": 0.093},
	{"type": "toy_flat_mop", "name": "Игрушечная швабра", "size_m": Vector3(0.13, 0.25, 0.052), "mass_kg": 0.061},
	{"type": "window_squeegee", "name": "Водосгон для окон", "size_m": Vector3(0.23, 0.15, 0.027), "mass_kg": 0.085},
	{"type": "toy_cleaning_bucket", "name": "Игрушечное ведро", "size_m": Vector3(0.13, 0.13, 0.13), "mass_kg": 0.071},
	{"type": "feather_duster", "name": "Метёлка для пыли", "size_m": Vector3(0.24, 0.068, 0.076), "mass_kg": 0.042},
	{"type": "toy_toilet_brush", "name": "Игрушечный ёршик в стакане", "size_m": Vector3(0.057, 0.15, 0.057), "mass_kg": 0.054},
	{"type": "toy_plunger", "name": "Игрушечный вантуз", "size_m": Vector3(0.065, 0.16, 0.065), "mass_kg": 0.038},
	{"type": "soap_dish", "name": "Мыльница", "size_m": Vector3(0.125, 0.031, 0.085), "mass_kg": 0.083},
	{"type": "soap_dispenser", "name": "Дозатор для жидкого мыла", "size_m": Vector3(0.070, 0.16, 0.059), "mass_kg": 0.18},
	{"type": "toothbrush_rack", "name": "Подставка для зубных щёток", "size_m": Vector3(0.12, 0.060, 0.053), "mass_kg": 0.079},
	{"type": "dental_floss_case", "name": "Футляр зубной нити", "size_m": Vector3(0.043, 0.053, 0.020), "mass_kg": 0.023},
	{"type": "toilet_paper_roll", "name": "Рулон туалетной бумаги", "size_m": Vector3(0.122, 0.117, 0.136), "mass_kg": 0.095},
	{"type": "tissue_box", "name": "Коробка бумажных платочков", "size_m": Vector3(0.17, 0.095, 0.092), "mass_kg": 0.12},
	{"type": "folded_bath_towel", "name": "Сложенное полотенце", "size_m": Vector3(0.22, 0.067, 0.17), "mass_kg": 0.19},
	{"type": "bath_pouf", "name": "Мочалка-сетка", "size_m": Vector3(0.103, 0.072, 0.11), "mass_kg": 0.018},
	{"type": "shower_head", "name": "Насадка для душа", "size_m": Vector3(0.218, 0.045, 0.085), "mass_kg": 0.15},
	{"type": "sink_stopper", "name": "Пробка для раковины", "size_m": Vector3(0.094, 0.032, 0.051), "mass_kg": 0.026},
	{"type": "nail_clipper", "name": "Кусачки для ногтей", "size_m": Vector3(0.067, 0.019, 0.015), "mass_kg": 0.019},
	{"type": "shower_cap", "name": "Шапочка для душа", "size_m": Vector3(0.136, 0.06, 0.125), "mass_kg": 0.023},
	{"type": "suction_hook", "name": "Крючок на присоске", "size_m": Vector3(0.048, 0.071, 0.031), "mass_kg": 0.026},
	{"type": "toy_laundry_basket", "name": "Игрушечная корзина для белья", "size_m": Vector3(0.16, 0.14, 0.123), "mass_kg": 0.066},
	{"type": "fish_bath_thermometer", "name": "Термометр-рыбка для ванны", "size_m": Vector3(0.126, 0.020, 0.063), "mass_kg": 0.035},
	{"type": "toothpaste_tube", "name": "Тюбик зубной пасты", "size_m": Vector3(0.147, 0.036, 0.053), "mass_kg": 0.085},
	{"type": "safety_razor", "name": "Т-образная безопасная бритва", "size_m": Vector3(0.051, 0.109, 0.031), "mass_kg": 0.064},
	{"type": "scalp_shampoo_brush", "name": "Щётка-массажёр для кожи головы", "size_m": Vector3(0.079, 0.063, 0.073), "mass_kg": 0.041},
	{"type": "vented_hair_roller", "name": "Бигуди с прорезями", "size_m": Vector3(0.043, 0.071, 0.042), "mass_kg": 0.012},
	{"type": "mini_bathroom_scale", "name": "Мини-весы для ванной с циферблатом", "size_m": Vector3(0.163, 0.039, 0.155), "mass_kg": 0.14},
	{"type": "toy_water_tap", "name": "Игрушечный однорычажный кран", "size_m": Vector3(0.081, 0.13, 0.104), "mass_kg": 0.092},
	{"type": "square_drain_grate", "name": "Квадратная решётка для слива", "size_m": Vector3(0.084, 0.013, 0.086), "mass_kg": 0.043},
	{"type": "cordless_water_flosser", "name": "Беспроводной ирригатор", "size_m": Vector3(0.071, 0.21, 0.059), "mass_kg": 0.19},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"toy_broom":
			_profile(surface, size, shapes, [Vector2(0, -0.5), Vector2(0.46, -0.49), Vector2(0.38, -0.34), Vector2(0.19, -0.22), Vector2(0, -0.22)], 7, Vector3.ZERO, Vector3.ONE)
			shapes._cylinder(surface, size, Vector3(0, 0.11, 0), Vector3(0.19, 0.78, 0.26), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.28, 0), Vector3(0.55, 0.037, 0.57), 8)
			for x in [-0.27, 0.27]:
				shapes._box(surface, size, Vector3(x, -0.45, 0), Vector3(0.23, 0.10, 0.98))
		"dustpan":
			shapes._box(surface, size, Vector3(0.18, -0.37, 0), Vector3(0.64, 0.22, 1))
			for z in [-0.44, 0.44]:
				_bar(surface, size, shapes, Vector3(-0.10, 0.34, z), Vector3(0.45, -0.29, z), 0.13, 0.095)
			shapes._box(surface, size, Vector3(-0.12, -0.03, 0), Vector3(0.10, 0.77, 0.95))
			_bar(surface, size, shapes, Vector3(-0.16, 0.26, 0), Vector3(-0.465, 0.43, 0), 0.13, 0.31)
		"scrub_brush":
			shapes._cylinder(surface, size, Vector3(0, -0.19, 0), Vector3(1, 0.22, 1), 8)
			for x in [-0.30, 0.0, 0.30]:
				shapes._box(surface, size, Vector3(x, -0.39, 0), Vector3(0.25, 0.22, 0.75))
			_bar(surface, size, shapes, Vector3(-0.36, -0.08, 0), Vector3(-0.22, 0.42, 0), 0.12, 0.49)
			_bar(surface, size, shapes, Vector3(0.36, -0.08, 0), Vector3(0.22, 0.42, 0), 0.12, 0.49)
			shapes._box(surface, size, Vector3(0, 0.41, 0), Vector3(0.50, 0.17, 0.49))
		"toy_flat_mop":
			shapes._box(surface, size, Vector3(0, -0.46, 0), Vector3(1, 0.08, 1))
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.91, 0.09, 0.84))
			shapes._cylinder(surface, size, Vector3(0.02, -0.33, 0), Vector3(0.22, 0.14, 0.31), 6, false, true)
			_bar(surface, size, shapes, Vector3(0.025, -0.30, 0), Vector3(-0.32, 0.48, 0), 0.078, 0.21)
			_bar(surface, size, shapes, Vector3(-0.24, 0.32, 0), Vector3(-0.32, 0.47, 0), 0.12, 0.28)
		"window_squeegee":
			shapes._box(surface, size, Vector3(0, 0.43, 0), Vector3(1, 0.14, 0.25))
			shapes._box(surface, size, Vector3(0, 0.34, -0.01), Vector3(0.99, 0.10, 0.61))
			shapes._box(surface, size, Vector3(0, 0.21, 0), Vector3(0.30, 0.19, 0.71))
			shapes._cylinder(surface, size, Vector3(0, -0.15, 0), Vector3(0.12, 0.70, 0.98), 6)
		"toy_cleaning_bucket":
			_profile(surface, size, shapes, [Vector2(0, -0.5), Vector2(0.36, -0.5), Vector2(0.48, 0.10), Vector2(0.50, 0.11), Vector2(0.50, 0.18), Vector2(0.435, 0.18), Vector2(0.33, -0.41), Vector2(0, -0.41)], 8, Vector3.ZERO, Vector3.ONE)
			_bail(surface, size, shapes, 0.42, 0.12, 0.47, 0.048)
		"feather_duster":
			shapes._cylinder(surface, size, Vector3(-0.25, 0, 0), Vector3(0.50, 0.34, 0.31), 6, true)
			_profile(surface, size, shapes, [Vector2(0, -0.36), Vector2(0.19, -0.36), Vector2(0.37, -0.15), Vector2(0.31, 0.10), Vector2(0.50, 0.30), Vector2(0.41, 0.53), Vector2(0.18, 0.61), Vector2(0, 0.61)], 7, Vector3(0.09, 0, 0), Vector3(1.0, 0.66, 1.0), Basis(Vector3.BACK, -PI / 2))
		"toy_toilet_brush":
			_profile(surface, size, shapes, [Vector2(0, -0.5), Vector2(0.46, -0.5), Vector2(0.5, 0.06), Vector2(0.41, 0.06), Vector2(0.39, -0.40), Vector2(0, -0.40)], 8, Vector3.ZERO, Vector3.ONE)
			shapes._cylinder(surface, size, Vector3(0, 0.03, 0), Vector3(0.64, 0.25, 0.64), 7)
			shapes._cylinder(surface, size, Vector3(0, 0.26, 0), Vector3(0.15, 0.48, 0.15), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.45, 0), Vector3(0.25, 0.10, 0.25), 6)
		"toy_plunger":
			_profile(surface, size, shapes, [Vector2(0, -0.38), Vector2(0.40, -0.41), Vector2(0.45, -0.5), Vector2(0.5, -0.487), Vector2(0.5, -0.37), Vector2(0.31, -0.24), Vector2(0.14, -0.21), Vector2(0, -0.21)], 8, Vector3.ZERO, Vector3.ONE)
			shapes._cylinder(surface, size, Vector3(0, 0.08, 0), Vector3(0.18, 0.69, 0.18), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.42, 0), Vector3(0.29, 0.16, 0.29), 8)
		"soap_dish":
			_profile(surface, size, shapes, [Vector2(0, -0.45), Vector2(0.42, -0.45), Vector2(0.50, 0.40), Vector2(0.43, 0.40), Vector2(0.36, -0.16), Vector2(0, -0.16)], 8, Vector3.ZERO, Vector3.ONE)
			for x in [-0.24, 0.0, 0.24]:
				shapes._box(surface, size, Vector3(x, -0.08, 0), Vector3(0.075, 0.20, 0.54))
			for x in [-0.25, 0.25]:
				shapes._box(surface, size, Vector3(x, -0.45, 0), Vector3(0.18, 0.10, 0.53))
		"soap_dispenser":
			_profile(surface, size, shapes, [Vector2(0, -0.5), Vector2(0.42, -0.5), Vector2(0.48, -0.35), Vector2(0.43, 0.16), Vector2(0.24, 0.27), Vector2(0, 0.27)], 8, Vector3(-0.025, 0, 0), Vector3(0.97, 1, 1))
			shapes._cylinder(surface, size, Vector3(-0.025, 0.32, 0), Vector3(0.43, 0.13, 0.54), 8)
			shapes._box(surface, size, Vector3(0.13, 0.45, 0), Vector3(0.72, 0.10, 0.36))
			shapes._box(surface, size, Vector3(0.41, 0.38, 0), Vector3(0.14, 0.09, 0.30))
		"toothbrush_rack":
			shapes._box(surface, size, Vector3(0, -0.45, 0.04), Vector3(0.99, 0.10, 0.90))
			shapes._box(surface, size, Vector3(0, 0.04, -0.41), Vector3(0.98, 0.91, 0.18))
			shapes._box(surface, size, Vector3(0, 0.31, 0.43), Vector3(0.99, 0.13, 0.14))
			for x in [-0.45, -0.15, 0.15, 0.45]:
				shapes._box(surface, size, Vector3(x, 0.31, 0.05), Vector3(0.088, 0.13, 0.81))
		"dental_floss_case":
			_profile(surface, size, shapes, [Vector2(0, -0.42), Vector2(0.41, -0.42), Vector2(0.50, -0.28), Vector2(0.50, 0.09), Vector2(0.43, 0.17), Vector2(0, 0.17)], 8, Vector3.ZERO, Vector3.ONE)
			shapes._box(surface, size, Vector3(0, 0.19, -0.34), Vector3(0.61, 0.09, 0.23))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.29, -0.01), Vector3(0.82, 0.15, 0.80), Basis(Vector3.RIGHT, -0.37))
			shapes._box(surface, size, Vector3(0.11, 0.19, 0.25), Vector3(0.16, 0.11, 0.16))
		"toilet_paper_roll":
			_profile(surface, size, shapes, [Vector2(0.45, -0.46), Vector2(0.45, 0.46), Vector2(0.20, 0.46), Vector2(0.20, -0.46), Vector2(0.45, -0.46)], 10, Vector3(0, 0.02, -0.07), Vector3.ONE, Basis(Vector3.BACK, PI / 2))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.24, 0.34), Vector3(0.91, 0.41, 0.04), Basis(Vector3.RIGHT, -0.33))
			shapes._box(surface, size, Vector3(0, -0.43, 0.43), Vector3(0.91, 0.033, 0.12))
		"tissue_box":
			shapes._box(surface, size, Vector3(0, -0.25, 0), Vector3(1, 0.5, 1))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.01, 0.18, 0.08), Vector3(0.54, 0.59, 0.052), Basis(Vector3.RIGHT, 0.35) * Basis(Vector3.BACK, -0.14))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.02, 0.12, -0.10), Vector3(0.51, 0.41, 0.052), Basis(Vector3.RIGHT, -0.59) * Basis(Vector3.BACK, 0.20))
		"folded_bath_towel":
			shapes._cylinder(surface, size, Vector3(-0.13, 0, 0), Vector3(0.73, 1, 0.91), 8, false, true)
			for y in [-0.33, 0.0, 0.33]:
				shapes._box(surface, size, Vector3(0.14, y, 0), Vector3(0.71, 0.30, 0.97))
			shapes._box(surface, size, Vector3(-0.38, 0.45, 0), Vector3(0.21, 0.10, 0.95))
		"bath_pouf":
			for index in 5:
				var angle := TAU * index / 5.0
				var center := Vector3(cos(angle) * 0.22, (-1.0 if index % 2 == 0 else 1.0) * 0.15, sin(angle) * 0.20 - 0.07)
				shapes._cylinder(surface, size, center, Vector3(0.56, 0.65, 0.48), 5, index % 2 == 0)
			shapes._box(surface, size, Vector3(0, -0.08, 0.29), Vector3(0.08, 0.16, 0.30))
			shapes._box(surface, size, Vector3(0.17, -0.08, 0.30), Vector3(0.08, 0.16, 0.30))
			shapes._box(surface, size, Vector3(0.085, -0.08, 0.44), Vector3(0.25, 0.16, 0.10))
		"shower_head":
			shapes._cylinder(surface, size, Vector3(-0.29, -0.02, 0), Vector3(0.42, 0.67, 0.38), 8, true)
			shapes._cylinder(surface, size, Vector3(0.04, 0.02, 0), Vector3(0.27, 0.44, 0.31), 6, true)
			shapes._cylinder(surface, size, Vector3(0.27, -0.02, 0), Vector3(0.46, 0.82, 1), 10)
			for z in [-0.29, 0.0, 0.29]:
				shapes._box(surface, size, Vector3(0.27, -0.44, z), Vector3(0.21, 0.10, 0.073))
		"sink_stopper":
			_profile(surface, size, shapes, [Vector2(0, -0.5), Vector2(0.31, -0.5), Vector2(0.36, -0.2), Vector2(0.50, -0.16), Vector2(0.50, -0.02), Vector2(0, -0.02)], 8, Vector3(-0.23, 0, 0), Vector3(0.52, 1, 1))
			shapes._box(surface, size, Vector3(-0.22, 0.16, 0), Vector3(0.18, 0.36, 0.20))
			for index in 4:
				shapes._cylinder(surface, size, Vector3(-0.06 + index * 0.15, 0.22 - index * 0.13, 0), Vector3(0.17, 0.30, 0.18), 5, false, index % 2 == 0)
		"nail_clipper":
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(-0.43, -0.22, 0), Vector3(0.39, side * 0.13 - 0.12, 0), 0.13, 0.87)
			shapes._box(surface, size, Vector3(0.43, -0.07, 0), Vector3(0.14, 0.48, 0.91))
			shapes._cylinder(surface, size, Vector3(0.32, 0.09, 0), Vector3(0.11, 0.5, 0.48), 6)
			_bar(surface, size, shapes, Vector3(0.35, 0.21, 0), Vector3(-0.35, 0.42, 0), 0.13, 1.0)
		"shower_cap":
			_profile(surface, size, shapes, [Vector2(0, -0.33), Vector2(0.39, -0.35), Vector2(0.49, -0.46), Vector2(0.5, -0.20), Vector2(0.44, 0.11), Vector2(0.33, 0.35), Vector2(0.16, 0.50), Vector2(0, 0.45)], 12, Vector3.ZERO, Vector3.ONE)
			for x in [-0.29, 0.29]:
				shapes._box(surface, size, Vector3(x, -0.41, 0), Vector3(0.21, 0.15, 0.75))
		"suction_hook":
			_profile(surface, size, shapes, [Vector2(0, -0.35), Vector2(0.48, -0.38), Vector2(0.50, -0.23), Vector2(0.27, 0.06), Vector2(0.15, 0.24), Vector2(0, 0.24)], 8, Vector3(0, 0.13, -0.12), Vector3(1.0, 1.0, 0.69), Basis(Vector3.RIGHT, PI / 2))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.14, 0.14), Vector3(0.31, 0.50, 0.23), Basis(Vector3.RIGHT, -0.45))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.38, 0.29), Vector3(0.31, 0.19, 0.32), Basis(Vector3.RIGHT, 0.11))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.27, 0.40), Vector3(0.30, 0.27, 0.13), Basis(Vector3.RIGHT, -0.20))
		"toy_laundry_basket":
			shapes._box(surface, size, Vector3(0, -0.45, 0), Vector3(0.87, 0.10, 0.91))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, -0.19, 0), Vector3(0.12, 0.53, 0.94))
				shapes._box(surface, size, Vector3(side * 0.44, 0.41, 0), Vector3(0.12, 0.18, 0.97))
				shapes._box(surface, size, Vector3(0, 0.03, side * 0.45), Vector3(0.98, 0.91, 0.1))
				for z in [-0.35, 0.35]:
					shapes._box(surface, size, Vector3(side * 0.44, 0.20, z), Vector3(0.10, 0.40, 0.13))
		"fish_bath_thermometer":
			shapes._cylinder(surface, size, Vector3(0.09, -0.03, 0), Vector3(0.80, 0.69, 0.89), 8)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.375, -0.03, side * 0.13), Vector3(0.20, 0.53, 0.17), side * 0.35)
			shapes._box(surface, size, Vector3(0.06, 0.40, 0), Vector3(0.47, 0.17, 0.20))
			shapes._cylinder(surface, size, Vector3(0.35, 0.37, -0.18), Vector3(0.10, 0.17, 0.12), 6)
		"toothpaste_tube":
			_profile(surface, size, shapes, [Vector2(0, -0.5), Vector2(0.39, -0.49), Vector2(0.5, -0.24), Vector2(0.46, 0.23), Vector2(0.21, 0.33), Vector2(0, 0.33)], 10, Vector3.ZERO, Vector3(1, 0.97, 0.99), Basis(Vector3.FORWARD, PI / 2))
			shapes._box(surface, size, Vector3(-0.445, 0, 0), Vector3(0.09, 0.27, 0.93))
			shapes._cylinder(surface, size, Vector3(0.39, 0, 0), Vector3(0.20, 0.65, 0.51), 8, true)
		"safety_razor":
			shapes._cylinder(surface, size, Vector3(0, -0.08, 0), Vector3(0.20, 0.8, 0.38), 8)
			for y in [-0.39, -0.29, -0.19, -0.09]:
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(0.24, 0.045, 0.45), 8)
			shapes._box(surface, size, Vector3(0, 0.34, 0.08), Vector3(0.98, 0.13, 0.82))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.40, 0.04), Vector3(0.91, 0.085, 0.78), Basis(Vector3.RIGHT, 0.12))
		"scalp_shampoo_brush":
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(0.98, 0.23, 0.98), 12)
			shapes._box(surface, size, Vector3(0, 0.23, 0), Vector3(0.41, 0.23, 0.24))
			shapes._box(surface, size, Vector3(0, 0.39, 0), Vector3(0.56, 0.17, 0.36))
			for x in [-0.26, 0.0, 0.26]:
				for z in [-0.24, 0.0, 0.24]:
					shapes._cone(surface, size, Vector3(x, -0.27, z), Vector3(0.16, 0.38, 0.15), false, true)
		"vented_hair_roller":
			_profile(surface, size, shapes, [Vector2(0.37, -0.40), Vector2(0.48, -0.49), Vector2(0.49, -0.33), Vector2(0.36, -0.31)], 12, Vector3.ZERO, Vector3.ONE)
			_profile(surface, size, shapes, [Vector2(0.36, 0.31), Vector2(0.49, 0.33), Vector2(0.48, 0.49), Vector2(0.37, 0.40)], 12, Vector3.ZERO, Vector3.ONE)
			for index in range(8):
				var angle := TAU * index / 8.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.40, 0, sin(angle) * 0.40), Vector3(0.10, 0.73, 0.10))
		"mini_bathroom_scale":
			shapes._box(surface, size, Vector3(0, -0.08, 0), Vector3(0.98, 0.72, 0.97))
			for x in [-0.29, 0.29]:
				shapes._box(surface, size, Vector3(x, 0.31, 0.13), Vector3(0.23, 0.22, 0.55))
			shapes._cylinder(surface, size, Vector3(0, 0.33, -0.25), Vector3(0.34, 0.13, 0.34), 12)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.03, 0.43, -0.26), Vector3(0.035, 0.046, 0.18), Basis(Vector3.UP, -0.4))
		"toy_water_tap":
			shapes._cylinder(surface, size, Vector3(0, -0.39, -0.18), Vector3(0.76, 0.19, 0.59), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.095, -0.18), Vector3(0.57, 0.55, 0.42), 10)
			_bar(surface, size, shapes, Vector3(0, 0.03, -0.19), Vector3(0, 0.09, 0.36), 0.38, 0.18)
			shapes._cylinder(surface, size, Vector3(0, -0.015, 0.35), Vector3(0.30, 0.17, 0.23), 8)
			shapes._box(surface, size, Vector3(0, 0.36, 0.01), Vector3(0.3, 0.13, 0.63))
			shapes._box(surface, size, Vector3(0, 0.24, -0.18), Vector3(0.19, 0.21, 0.22))
		"square_drain_grate":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, 0, 0), Vector3(0.12, 0.74, 0.99))
				shapes._box(surface, size, Vector3(0, 0, side * 0.44), Vector3(0.81, 0.74, 0.12))
			for x in [-0.29, -0.15, 0, 0.15, 0.29]:
				shapes._box(surface, size, Vector3(x, 0.08, 0), Vector3(0.052, 0.65, 0.82))
			shapes._box(surface, size, Vector3(0, -0.35, 0), Vector3(0.89, 0.18, 0.09))
		"cordless_water_flosser":
			_profile(surface, size, shapes, [Vector2(0, -0.48), Vector2(0.43, -0.48), Vector2(0.49, -0.40), Vector2(0.42, 0.04), Vector2(0.30, 0.20), Vector2(0, 0.21)], 10, Vector3.ZERO, Vector3(0.94, 1, 0.96))
			shapes._box(surface, size, Vector3(0, -0.04, 0.41), Vector3(0.25, 0.09, 0.09))
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.11, 0.21, 0.11), 6)
			_bar(surface, size, shapes, Vector3(0, 0.37, 0), Vector3(0, 0.44, 0.29), 0.09, 0.06)
		_:
			return false
	return true

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, start: Vector3, end: Vector3, width: float, depth: float) -> void:
	var axis := end - start
	var along := axis.normalized()
	var across := Vector3.RIGHT if is_equal_approx(absf(along.z), 1.0) else along.cross(Vector3.BACK).normalized()
	var rotation := Basis(across, along, across.cross(along))
	shapes._append(surface, BoxMesh.new(), size, (start + end) / 2.0, Vector3(width, axis.length(), depth), rotation)

static func _bail(surface: SurfaceTool, size: Vector3, shapes: Script, reach: float, bottom: float, top: float, width: float) -> void:
	for side in [-1, 1]:
		_bar(surface, size, shapes, Vector3(side * reach, bottom, 0), Vector3(side * reach * 0.91, top - 0.12, 0), width, width)
		_bar(surface, size, shapes, Vector3(side * reach * 0.91, top - 0.12, 0), Vector3(side * reach * 0.52, top, 0), width, width)
	_bar(surface, size, shapes, Vector3(-reach * 0.56, top, 0), Vector3(reach * 0.56, top, 0), width, width)

# Each pair of radius/height points traces one band of a lathed surface.
static func _profile(surface: SurfaceTool, size: Vector3, shapes: Script, points: Array[Vector2], sides: int, center: Vector3, scale: Vector3, rotation := Basis.IDENTITY) -> void:
	var tool := SurfaceTool.new()
	tool.begin(Mesh.PRIMITIVE_TRIANGLES)
	for row in points.size() - 1:
		var low := points[row]
		var high := points[row + 1]
		for index in sides:
			var first := TAU * index / sides
			var second := TAU * (index + 1) / sides
			var a := Vector3(low.x * cos(first), low.y, low.x * sin(first))
			var b := Vector3(low.x * cos(second), low.y, low.x * sin(second))
			var c := Vector3(high.x * cos(second), high.y, high.x * sin(second))
			var d := Vector3(high.x * cos(first), high.y, high.x * sin(first))
			if low.x > 0.0:
				for vertex in [a, b, c]:
					tool.add_vertex(vertex)
			if high.x > 0.0:
				for vertex in [a, c, d]:
					tool.add_vertex(vertex)
	tool.generate_normals()
	tool.index()
	shapes._append(surface, tool.commit(), size, center, scale, rotation)
