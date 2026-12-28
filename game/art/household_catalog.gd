extends RefCounted

const ITEMS := [
	{"type": "toothbrush", "name": "Зубная щётка", "size_m": Vector3(0.18, 0.02, 0.02), "mass_kg": 0.019},
	{"type": "soap_bar", "name": "Кусок мыла", "size_m": Vector3(0.09, 0.03, 0.05), "mass_kg": 0.095},
	{"type": "sponge", "name": "Губка", "size_m": Vector3(0.095, 0.027, 0.063), "mass_kg": 0.012},
	{"type": "alarm_clock", "name": "Будильник", "size_m": Vector3(0.10, 0.12, 0.045), "mass_kg": 0.19},
	{"type": "hair_dryer", "name": "Фен", "size_m": Vector3(0.20, 0.19, 0.08), "mass_kg": 0.40},
	{"type": "iron", "name": "Дорожный утюг", "size_m": Vector3(0.18, 0.13, 0.09), "mass_kg": 0.58},
	{"type": "clothes_peg", "name": "Прищепка", "size_m": Vector3(0.073, 0.017, 0.012), "mass_kg": 0.007},
	{"type": "picture_frame", "name": "Рамка для фото", "size_m": Vector3(0.15, 0.018, 0.11), "mass_kg": 0.17},
	{"type": "pocket_mirror", "name": "Карманное зеркало", "size_m": Vector3(0.086, 0.013, 0.057), "mass_kg": 0.061},
	{"type": "light_switch", "name": "Выключатель", "size_m": Vector3(0.073, 0.024, 0.073), "mass_kg": 0.055},
	{"type": "remote_control", "name": "Пульт", "size_m": Vector3(0.15, 0.024, 0.048), "mass_kg": 0.100},
	{"type": "computer_mouse", "name": "Компьютерная мышь", "size_m": Vector3(0.105, 0.04, 0.063), "mass_kg": 0.085},
	{"type": "wall_charger", "name": "Сетевой адаптер", "size_m": Vector3(0.055, 0.057, 0.041), "mass_kg": 0.049},
	{"type": "calculator", "name": "Калькулятор", "size_m": Vector3(0.12, 0.019, 0.072), "mass_kg": 0.083},
	{"type": "camera", "name": "Фотоаппарат", "size_m": Vector3(0.112, 0.075, 0.059), "mass_kg": 0.23},
	{"type": "door_stop", "name": "Дверной клин", "size_m": Vector3(0.10, 0.035, 0.046), "mass_kg": 0.034},
	{"type": "rubber_stamp", "name": "Печать", "size_m": Vector3(0.046, 0.076, 0.046), "mass_kg": 0.071},
	{"type": "letter_tray", "name": "Лоток для бумаги", "size_m": Vector3(0.28, 0.046, 0.21), "mass_kg": 0.24},
	{"type": "fork", "name": "Вилка", "size_m": Vector3(0.171, 0.016, 0.026), "mass_kg": 0.040},
	{"type": "measuring_cup", "name": "Мерный стакан", "size_m": Vector3(0.086, 0.108, 0.077), "mass_kg": 0.071},
	{"type": "salt_shaker", "name": "Солонка", "size_m": Vector3(0.045, 0.087, 0.045), "mass_kg": 0.074},
	{"type": "funnel", "name": "Воронка", "size_m": Vector3(0.093, 0.112, 0.093), "mass_kg": 0.025},
	{"type": "rolling_pin", "name": "Скалка", "size_m": Vector3(0.23, 0.044, 0.044), "mass_kg": 0.19},
	{"type": "oven_mitt", "name": "Кухонная рукавица", "size_m": Vector3(0.19, 0.022, 0.12), "mass_kg": 0.042},
	{"type": "spray_bottle", "name": "Пульверизатор", "size_m": Vector3(0.098, 0.18, 0.064), "mass_kg": 0.11},
	{"type": "lock", "name": "Навесной замок", "size_m": Vector3(0.045, 0.069, 0.018), "mass_kg": 0.096},
	{"type": "coffee_filter", "name": "Кофейный фильтр", "size_m": Vector3(0.11, 0.008, 0.082), "mass_kg": 0.003},
	{"type": "travel_kettle", "name": "Дорожный чайник", "size_m": Vector3(0.14, 0.14, 0.11), "mass_kg": 0.29},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"toothbrush":
			shapes._box(surface, size, Vector3(-0.15, -0.15, 0), Vector3(0.69, 0.36, 0.59))
			shapes._box(surface, size, Vector3(0.33, -0.20, 0), Vector3(0.32, 0.34, 0.91))
			for x in [0.23, 0.32, 0.41]:
				shapes._box(surface, size, Vector3(x, 0.15, 0), Vector3(0.06, 0.61, 0.9))
		"soap_bar":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(1, 0.82, 1), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.42, 0), Vector3(0.68, 0.15, 0.66), 8)
		"sponge":
			shapes._box(surface, size, Vector3(0, -0.12, 0), Vector3(0.96, 0.73, 0.96))
			shapes._box(surface, size, Vector3(0, 0.39, 0), Vector3(1, 0.20, 1))
		"alarm_clock":
			shapes._cylinder(surface, size, Vector3(0, -0.05, 0), Vector3(0.79, 0.73, 0.86), 10, false, true)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.27, -0.42, 0.05), Vector3(0.11, 0.15, 0.42))
				shapes._cylinder(surface, size, Vector3(side * 0.31, 0.36, 0), Vector3(0.31, 0.27, 0.62), 6)
			shapes._box(surface, size, Vector3(0.02, 0.09, 0.46), Vector3(0.055, 0.31, 0.06))
		"hair_dryer":
			shapes._cylinder(surface, size, Vector3(-0.14, 0.26, 0), Vector3(0.65, 0.43, 0.91), 8, true)
			shapes._cylinder(surface, size, Vector3(0.32, 0.26, 0), Vector3(0.34, 0.26, 0.58), 8, true)
			shapes._box(surface, size, Vector3(-0.18, -0.21, 0), Vector3(0.18, 0.56, 0.54))
		"iron":
			shapes._box(surface, size, Vector3(-0.13, -0.38, 0), Vector3(0.73, 0.22, 0.97))
			shapes._cone(surface, size, Vector3(0.29, -0.38, 0), Vector3(0.40, 0.21, 0.97), true)
			shapes._box(surface, size, Vector3(-0.22, -0.04, 0), Vector3(0.47, 0.49, 0.66))
			shapes._box(surface, size, Vector3(-0.01, 0.39, 0), Vector3(0.62, 0.19, 0.32))
			shapes._box(surface, size, Vector3(0.26, 0.18, 0), Vector3(0.09, 0.38, 0.32))
		"clothes_peg":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.02, side * 0.32, 0), Vector3(0.93, 0.24, 0.83))
			shapes._cylinder(surface, size, Vector3(-0.12, 0, 0), Vector3(0.24, 0.89, 0.98), 6, false, true)
		"picture_frame":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, 0, 0), Vector3(0.11, 0.89, 0.99))
				shapes._box(surface, size, Vector3(0, 0, side * 0.44), Vector3(0.99, 0.89, 0.11))
			shapes._box(surface, size, Vector3(0, -0.21, 0), Vector3(0.86, 0.23, 0.86))
		"pocket_mirror":
			shapes._cylinder(surface, size, Vector3(-0.17, 0, 0), Vector3(0.65, 0.78, 0.98), 10)
			shapes._box(surface, size, Vector3(0.28, 0, 0), Vector3(0.42, 0.59, 0.34))
		"light_switch":
			shapes._box(surface, size, Vector3(0, -0.28, 0), Vector3(0.99, 0.42, 0.99))
			shapes._box(surface, size, Vector3(0, 0.01, 0), Vector3(0.69, 0.25, 0.74))
			shapes._box(surface, size, Vector3(0, 0.27, -0.09), Vector3(0.48, 0.25, 0.51))
		"remote_control":
			shapes._box(surface, size, Vector3(0, -0.08, 0), Vector3(0.96, 0.79, 0.95))
			for index in 5:
				shapes._box(surface, size, Vector3(-0.31 + index * 0.14, 0.35, 0), Vector3(0.07, 0.22, 0.52))
		"computer_mouse":
			shapes._cylinder(surface, size, Vector3(0, -0.18, 0), Vector3(0.98, 0.58, 0.95), 10)
			shapes._cylinder(surface, size, Vector3(-0.14, 0.15, 0), Vector3(0.67, 0.45, 0.84), 8)
			shapes._cylinder(surface, size, Vector3(0.25, 0.21, 0), Vector3(0.17, 0.30, 0.22), 6, false, true)
		"wall_charger":
			shapes._box(surface, size, Vector3(0, -0.15, 0), Vector3(0.97, 0.69, 0.97))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.23, 0.33, 0), Vector3(0.12, 0.32, 0.14), 6)
		"calculator":
			shapes._box(surface, size, Vector3(0, -0.15, 0), Vector3(1, 0.65, 1))
			shapes._box(surface, size, Vector3(-0.31, 0.23, 0), Vector3(0.26, 0.20, 0.75))
			for x in [0.02, 0.20, 0.38]:
				for z in [-0.23, 0.23]:
					shapes._box(surface, size, Vector3(x, 0.25, z), Vector3(0.11, 0.21, 0.22))
		"camera":
			shapes._box(surface, size, Vector3(0, -0.04, -0.15), Vector3(0.98, 0.83, 0.66))
			shapes._cylinder(surface, size, Vector3(-0.06, -0.04, 0.29), Vector3(0.59, 0.72, 0.42), 8, false, true)
			shapes._box(surface, size, Vector3(0.26, 0.43, -0.16), Vector3(0.24, 0.12, 0.36))
		"door_stop":
			shapes._box(surface, size, Vector3(0, -0.37, 0), Vector3(0.98, 0.20, 0.99))
			shapes._cone(surface, size, Vector3(-0.06, -0.12, 0), Vector3(0.83, 0.70, 0.98), true)
		"rubber_stamp":
			shapes._box(surface, size, Vector3(0, -0.36, 0), Vector3(0.98, 0.25, 0.98))
			shapes._cylinder(surface, size, Vector3(0, -0.04, 0), Vector3(0.42, 0.56, 0.42), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.32, 0), Vector3(0.85, 0.31, 0.85), 8)
		"letter_tray":
			shapes._box(surface, size, Vector3(0, -0.37, 0), Vector3(0.99, 0.25, 0.99))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.46, 0.11, 0), Vector3(0.07, 0.75, 0.99))
			shapes._box(surface, size, Vector3(0, 0.11, -0.46), Vector3(0.96, 0.75, 0.07))
		"fork":
			shapes._box(surface, size, Vector3(-0.15, -0.06, 0), Vector3(0.70, 0.49, 0.51))
			shapes._box(surface, size, Vector3(0.20, 0.03, 0), Vector3(0.13, 0.62, 0.97))
			for z in [-0.34, 0, 0.34]:
				shapes._box(surface, size, Vector3(0.35, 0.09, z), Vector3(0.29, 0.32, 0.15))
		"measuring_cup":
			shapes._cylinder(surface, size, Vector3(-0.08, -0.09, 0), Vector3(0.79, 0.79, 0.92), 8)
			shapes._ring(surface, size, Vector3(-0.08, 0.35, 0), Vector3(0.79, 0.37, 0.94))
			shapes._box(surface, size, Vector3(0.36, 0.24, 0), Vector3(0.27, 0.14, 0.22))
			for level in 3:
				shapes._box(surface, size, Vector3(0.06, -0.29 + level * 0.19, 0.398), Vector3(0.13 + level * 0.035, 0.04, 0.032), 0.45)
		"salt_shaker":
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.92, 0.68, 0.92), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.32, 0), Vector3(0.98, 0.29, 0.98), 8)
		"funnel":
			shapes._cone(surface, size, Vector3(0, 0.15, 0), Vector3(0.95, 0.66, 0.95), false, true)
			shapes._cylinder(surface, size, Vector3(0, -0.33, 0), Vector3(0.23, 0.33, 0.23), 6)
		"rolling_pin":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.65, 0.98, 0.98), 8, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.40, 0, 0), Vector3(0.19, 0.51, 0.51), 6, true)
		"oven_mitt":
			shapes._cylinder(surface, size, Vector3(-0.08, 0, -0.08), Vector3(0.82, 0.78, 0.78), 8)
			shapes._box(surface, size, Vector3(-0.33, 0, -0.08), Vector3(0.32, 0.96, 0.76))
			shapes._cylinder(surface, size, Vector3(0.04, 0, 0.27), Vector3(0.37, 0.81, 0.45), 6)
		"spray_bottle":
			shapes._cylinder(surface, size, Vector3(-0.13, -0.16, 0), Vector3(0.70, 0.67, 0.97), 10)
			shapes._cylinder(surface, size, Vector3(-0.14, 0.25, 0), Vector3(0.40, 0.18, 0.60), 6)
			shapes._box(surface, size, Vector3(0.02, 0.39, 0), Vector3(0.86, 0.20, 0.62))
			shapes._box(surface, size, Vector3(0.29, 0.18, 0), Vector3(0.14, 0.32, 0.25))
		"lock":
			shapes._box(surface, size, Vector3(0, -0.22, 0), Vector3(0.95, 0.53, 0.95))
			var shackle := TorusMesh.new()
			shackle.inner_radius = 0.30
			shackle.outer_radius = 0.5
			shackle.rings = 8
			shackle.ring_segments = 5
			shapes._append(surface, shackle, size, Vector3(0, 0.20, 0), Vector3(0.69, 0.8, 0.59), Basis(Vector3.RIGHT, PI / 2))
		"coffee_filter":
			shapes._cylinder(surface, size, Vector3(0, -0.16, 0), Vector3(0.98, 0.53, 0.96), 10)
			shapes._box(surface, size, Vector3(0.30, 0.30, 0.05), Vector3(0.27, 0.27, 0.68))
		"travel_kettle":
			shapes._cylinder(surface, size, Vector3(-0.10, -0.12, 0), Vector3(0.75, 0.74, 0.94), 8)
			shapes._cylinder(surface, size, Vector3(-0.10, 0.31, 0), Vector3(0.60, 0.13, 0.78), 8)
			shapes._cone(surface, size, Vector3(0.31, 0.15, 0), Vector3(0.37, 0.45, 0.47), true)
			shapes._box(surface, size, Vector3(-0.1, 0.43, 0), Vector3(0.17, 0.13, 0.21))
		_:
			return false
	return true
