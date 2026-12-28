extends RefCounted

const ITEMS := [
	{"type": "sock", "name": "Носок", "size_m": Vector3(0.16, 0.023, 0.12), "mass_kg": 0.023},
	{"type": "mittens", "name": "Варежка", "size_m": Vector3(0.16, 0.039, 0.092), "mass_kg": 0.032},
	{"type": "scarf", "name": "Сложенный шарф", "size_m": Vector3(0.21, 0.052, 0.12), "mass_kg": 0.15},
	{"type": "belt", "name": "Ремень с пряжкой", "size_m": Vector3(0.12, 0.044, 0.10), "mass_kg": 0.14},
	{"type": "bracelet", "name": "Браслет с подвеской", "size_m": Vector3(0.083, 0.018, 0.072), "mass_kg": 0.028},
	{"type": "tie", "name": "Галстук", "size_m": Vector3(0.28, 0.015, 0.061), "mass_kg": 0.042},
	{"type": "bowtie", "name": "Галстук-бабочка", "size_m": Vector3(0.105, 0.025, 0.057), "mass_kg": 0.014},
	{"type": "cap", "name": "Бейсболка", "size_m": Vector3(0.24, 0.105, 0.17), "mass_kg": 0.063},
	{"type": "beanie", "name": "Шапка с помпоном", "size_m": Vector3(0.17, 0.14, 0.16), "mass_kg": 0.078},
	{"type": "shoe", "name": "Кроссовок", "size_m": Vector3(0.21, 0.095, 0.087), "mass_kg": 0.19},
	{"type": "sandal", "name": "Сандалия", "size_m": Vector3(0.19, 0.056, 0.081), "mass_kg": 0.12},
	{"type": "slipper", "name": "Тапочек", "size_m": Vector3(0.20, 0.06, 0.09), "mass_kg": 0.11},
	{"type": "purse", "name": "Кошелёк на застёжке", "size_m": Vector3(0.12, 0.035, 0.085), "mass_kg": 0.048},
	{"type": "backpack", "name": "Детский рюкзак", "size_m": Vector3(0.24, 0.30, 0.14), "mass_kg": 0.30},
	{"type": "eyeglasses", "name": "Очки", "size_m": Vector3(0.137, 0.034, 0.058), "mass_kg": 0.027},
	{"type": "watch", "name": "Наручные часы", "size_m": Vector3(0.16, 0.018, 0.041), "mass_kg": 0.046},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"sock":
			var outline := PackedVector2Array([
				Vector2(-0.45, -0.48), Vector2(-0.01, -0.48), Vector2(-0.02, 0.014),
				Vector2(0.13, 0.086), Vector2(0.39, 0.12), Vector2(0.48, 0.23),
				Vector2(0.48, 0.36), Vector2(0.40, 0.45), Vector2(0.29, 0.48),
				Vector2(-0.30, 0.48), Vector2(-0.42, 0.42), Vector2(-0.48, 0.28),
			])
			shapes._append_cloth_outline(surface, size, outline, 0.30)
			shapes._box(surface, size, Vector3(-0.229, 0, -0.410), Vector3(0.45, 0.90, 0.139))
		"mittens":
			shapes._box(surface, size, Vector3(0.08, 0, 0.03), Vector3(0.75, 0.85, 0.62))
			shapes._cylinder(surface, size, Vector3(0.2, 0, -0.33), Vector3(0.39, 0.82, 0.32), 8)
			shapes._box(surface, size, Vector3(-0.39, 0, 0.02), Vector3(0.2, 0.96, 0.51))
		"scarf":
			shapes._box(surface, size, Vector3(0.01, -0.18, 0), Vector3(0.95, 0.61, 0.86))
			shapes._box(surface, size, Vector3(-0.09, 0.23, -0.04), Vector3(0.67, 0.40, 0.72), 0.10)
			for index in 5:
				shapes._box(surface, size, Vector3(0.45, -0.1, -0.32 + index * 0.16), Vector3(0.09, 0.15, 0.05))
		"belt":
			shapes._ring(surface, size, Vector3(-0.08, 0, 0), Vector3(0.79, 0.99, 0.96))
			shapes._box(surface, size, Vector3(0.37, 0.37, 0.02), Vector3(0.25, 0.2, 0.40))
		"bracelet":
			shapes._ring(surface, size, Vector3(-0.08, 0, 0), Vector3(0.81, 0.64, 0.98))
			shapes._box(surface, size, Vector3(0.34, 0, 0.02), Vector3(0.19, 0.87, 0.27), PI / 5)
		"tie":
			shapes._box(surface, size, Vector3(-0.35, 0, 0), Vector3(0.25, 0.62, 0.34))
			shapes._box(surface, size, Vector3(0.02, 0, 0), Vector3(0.52, 0.67, 0.56))
			shapes._cylinder(surface, size, Vector3(0.33, 0, 0), Vector3(0.33, 0.55, 0.94), 4)
		"bowtie":
			for side in [-1, 1]:
				shapes._cone(surface, size, Vector3(side * 0.27, 0, 0), Vector3(0.40, 0.85, 0.99), true, side > 0)
			shapes._box(surface, size, Vector3.ZERO, Vector3(0.21, 0.99, 0.42))
		"cap":
			shapes._cylinder(surface, size, Vector3(-0.15, 0.03, 0), Vector3(0.63, 0.76, 0.95), 10)
			shapes._cylinder(surface, size, Vector3(0.26, -0.36, 0), Vector3(0.47, 0.16, 0.83), 10)
		"beanie":
			shapes._cylinder(surface, size, Vector3(0, -0.34, 0), Vector3(0.98, 0.29, 0.98), 10)
			shapes._cone(surface, size, Vector3(0.0, -0.04, 0), Vector3(0.92, 0.52, 0.93))
			shapes._cylinder(surface, size, Vector3(0, 0.32, 0), Vector3(0.34, 0.34, 0.34), 8)
		"shoe":
			shapes._cylinder(surface, size, Vector3(0, -0.35, 0), Vector3(0.98, 0.24, 0.98), 10)
			shapes._box(surface, size, Vector3(-0.21, 0.12, 0), Vector3(0.47, 0.72, 0.80))
			shapes._box(surface, size, Vector3(0.18, -0.11, 0), Vector3(0.55, 0.35, 0.72))
		"sandal":
			shapes._cylinder(surface, size, Vector3(0, -0.33, 0), Vector3(1, 0.29, 0.98), 10)
			for x in [-0.23, 0.20]:
				shapes._box(surface, size, Vector3(x, 0.15, 0), Vector3(0.11, 0.60, 0.79), 0.12)
		"slipper":
			shapes._cylinder(surface, size, Vector3(0, -0.35, 0), Vector3(0.98, 0.27, 0.97), 10)
			shapes._cylinder(surface, size, Vector3(0.23, 0.04, 0), Vector3(0.51, 0.84, 0.89), 10)
		"purse":
			shapes._box(surface, size, Vector3(0, -0.06, 0), Vector3(0.97, 0.8, 0.92))
			shapes._box(surface, size, Vector3(0, 0.40, -0.10), Vector3(0.86, 0.18, 0.60))
			shapes._cylinder(surface, size, Vector3(0, 0.45, 0.16), Vector3(0.12, 0.1, 0.13), 8)
		"backpack":
			shapes._box(surface, size, Vector3(0, -0.04, -0.04), Vector3(0.95, 0.81, 0.81))
			shapes._box(surface, size, Vector3(0, -0.17, 0.37), Vector3(0.74, 0.38, 0.23))
			shapes._ring(surface, size, Vector3(0, 0.36, 0), Vector3(0.30, 0.98, 0.48))
		"eyeglasses":
			for side in [-1, 1]:
				shapes._ring(surface, size, Vector3(side * 0.27, 0, -0.10), Vector3(0.41, 0.77, 0.70))
				shapes._box(surface, size, Vector3(side * 0.46, 0, 0.16), Vector3(0.04, 0.18, 0.65))
			shapes._box(surface, size, Vector3(0, 0, -0.08), Vector3(0.19, 0.22, 0.10))
		"watch":
			shapes._box(surface, size, Vector3.ZERO, Vector3(1, 0.47, 0.63))
			shapes._cylinder(surface, size, Vector3(0, 0.155, 0), Vector3(0.25, 0.52, 0.98), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.408, 0), Vector3(0.207, 0.074, 0.81), 10)
			shapes._box(surface, size, Vector3(0.036, 0.460, 0), Vector3(0.074, 0.026, 0.078))
			shapes._box(surface, size, Vector3(0, 0.466, -0.134), Vector3(0.022, 0.026, 0.273))
		_:
			return false
	return true
