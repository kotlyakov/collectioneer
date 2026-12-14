extends RefCounted

const ITEMS := [
	{"type": "tshirt", "name": "Футболка", "size_m": Vector3(0.33, 0.021, 0.29), "mass_kg": 0.12},
	{"type": "hoodie", "name": "Толстовка с капюшоном", "size_m": Vector3(0.34, 0.055, 0.33), "mass_kg": 0.30},
	{"type": "jeans", "name": "Джинсы", "size_m": Vector3(0.23, 0.027, 0.38), "mass_kg": 0.37},
	{"type": "dress", "name": "Платье без рукавов", "size_m": Vector3(0.28, 0.031, 0.37), "mass_kg": 0.21},
	{"type": "pleated_skirt", "name": "Плиссированная юбка", "size_m": Vector3(0.27, 0.031, 0.22), "mass_kg": 0.15},
	{"type": "overalls", "name": "Комбинезон на лямках", "size_m": Vector3(0.25, 0.034, 0.38), "mass_kg": 0.33},
	{"type": "rain_poncho", "name": "Плащ-пончо", "size_m": Vector3(0.34, 0.041, 0.30), "mass_kg": 0.19},
	{"type": "bathrobe", "name": "Махровый халат", "size_m": Vector3(0.34, 0.052, 0.37), "mass_kg": 0.46},
	{"type": "rubber_boot", "name": "Резиновый сапог", "size_m": Vector3(0.20, 0.22, 0.086), "mass_kg": 0.29},
	{"type": "pump_shoe", "name": "Туфля на каблуке", "size_m": Vector3(0.19, 0.094, 0.072), "mass_kg": 0.20},
	{"type": "wooden_clog", "name": "Деревянное сабо", "size_m": Vector3(0.19, 0.075, 0.092), "mass_kg": 0.23},
	{"type": "sleep_mask", "name": "Маска для сна", "size_m": Vector3(0.17, 0.017, 0.081), "mass_kg": 0.026},
	{"type": "hair_claw", "name": "Заколка-краб", "size_m": Vector3(0.079, 0.039, 0.041), "mass_kg": 0.021},
	{"type": "bobby_pin", "name": "Заколка-невидимка", "size_m": Vector3(0.059, 0.008, 0.017), "mass_kg": 0.004},
	{"type": "headband", "name": "Ободок для волос", "size_m": Vector3(0.143, 0.021, 0.128), "mass_kg": 0.033},
	{"type": "brooch_flower", "name": "Брошь-цветок", "size_m": Vector3(0.062, 0.018, 0.062), "mass_kg": 0.017},
	{"type": "cufflink", "name": "Запонка", "size_m": Vector3(0.026, 0.024, 0.023), "mass_kg": 0.009},
	{"type": "badge_lanyard", "name": "Бейдж на шнурке", "size_m": Vector3(0.15, 0.015, 0.091), "mass_kg": 0.035},
	{"type": "clothes_hanger", "name": "Вешалка-плечики", "size_m": Vector3(0.31, 0.019, 0.17), "mass_kg": 0.079},
	{"type": "lint_roller", "name": "Ролик для чистки одежды", "size_m": Vector3(0.21, 0.050, 0.050), "mass_kg": 0.074},
	{"type": "shoehorn", "name": "Рожок для обуви", "size_m": Vector3(0.18, 0.021, 0.049), "mass_kg": 0.064},
	{"type": "sewing_thimble", "name": "Напёрсток", "size_m": Vector3(0.024, 0.032, 0.024), "mass_kg": 0.012},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"tshirt":
			shapes._box(surface, size, Vector3(0, 0, 0.11), Vector3(0.53, 0.75, 0.74))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.32, 0, -0.25), Vector3(0.23, 0.73, 0.35), -side * 0.42)
			shapes._ring(surface, size, Vector3(0, 0.32, -0.27), Vector3(0.29, 0.18, 0.35))
		"hoodie":
			shapes._box(surface, size, Vector3(0, 0, 0.12), Vector3(0.52, 0.70, 0.71))
			shapes._ring(surface, size, Vector3(0, 0.02, -0.29), Vector3(0.48, 0.90, 0.41))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.36, 0, 0.07), Vector3(0.16, 0.57, 0.68), side * 0.10)
			shapes._box(surface, size, Vector3(0, 0.38, 0.31), Vector3(0.34, 0.13, 0.23))
		"jeans":
			shapes._box(surface, size, Vector3(0, 0, -0.36), Vector3(0.91, 0.85, 0.28))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.23, 0, 0.13), Vector3(0.40, 0.66, 0.70), side * 0.05)
				shapes._box(surface, size, Vector3(side * 0.24, 0.42, -0.32), Vector3(0.24, 0.13, 0.16))
		"dress":
			shapes._box(surface, size, Vector3(0, 0, -0.20), Vector3(0.45, 0.68, 0.39))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.16, 0, -0.40), Vector3(0.13, 0.60, 0.18))
			shapes._append(surface, PrismMesh.new(), size, Vector3(0, 0, 0.18), Vector3(0.95, 0.63, 0.57), Basis(Vector3.RIGHT, -PI / 2))
		"pleated_skirt":
			shapes._append(surface, PrismMesh.new(), size, Vector3(0, 0, 0.04), Vector3(0.98, 0.62, 0.89), Basis(Vector3.RIGHT, -PI / 2))
			shapes._box(surface, size, Vector3(0, 0, -0.35), Vector3(0.49, 0.90, 0.18))
			for fold in [-2, -1, 0, 1, 2]:
				shapes._box(surface, size, Vector3(fold * 0.12, 0.36, 0.21), Vector3(0.056, 0.12, 0.33), -fold * 0.10)
		"overalls":
			shapes._box(surface, size, Vector3(0, 0, -0.10), Vector3(0.75, 0.70, 0.32))
			shapes._box(surface, size, Vector3(0, 0.39, -0.11), Vector3(0.34, 0.17, 0.16))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.25, 0, -0.36), Vector3(0.15, 0.60, 0.26))
				shapes._box(surface, size, Vector3(side * 0.23, 0, 0.27), Vector3(0.41, 0.70, 0.43))
		"rain_poncho":
			shapes._append(surface, PrismMesh.new(), size, Vector3(0, -0.07, 0.04), Vector3(0.98, 0.49, 0.84), Basis(Vector3.RIGHT, -PI / 2))
			shapes._ring(surface, size, Vector3(0, 0.04, -0.22), Vector3(0.39, 0.9, 0.48))
			shapes._box(surface, size, Vector3(0, 0.25, 0.13), Vector3(0.041, 0.17, 0.55))
		"bathrobe":
			shapes._box(surface, size, Vector3(0, 0, 0.13), Vector3(0.64, 0.78, 0.73))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.35, 0, -0.22), Vector3(0.20, 0.65, 0.40), side * 0.23)
				shapes._box(surface, size, Vector3(side * 0.14, 0.35, -0.13), Vector3(0.11, 0.26, 0.30), side * 0.42)
			shapes._box(surface, size, Vector3(0, 0.44, 0.13), Vector3(0.69, 0.10, 0.094))
		"rubber_boot":
			shapes._cylinder(surface, size, Vector3(-0.2, 0.04, 0), Vector3(0.54, 0.82, 0.85), 8)
			shapes._cylinder(surface, size, Vector3(0.11, -0.27, 0), Vector3(0.77, 0.33, 0.91), 8)
			shapes._ring(surface, size, Vector3(-0.20, 0.42, 0), Vector3(0.57, 0.14, 0.94))
			shapes._box(surface, size, Vector3(0, -0.45, 0), Vector3(0.97, 0.09, 0.94))
		"pump_shoe":
			shapes._cylinder(surface, size, Vector3(0.17, -0.20, 0), Vector3(0.64, 0.37, 0.94), 8)
			shapes._box(surface, size, Vector3(-0.14, 0.04, 0), Vector3(0.53, 0.22, 0.60))
			shapes._cylinder(surface, size, Vector3(-0.37, -0.22, 0), Vector3(0.095, 0.53, 0.21), 6)
			shapes._box(surface, size, Vector3(-0.38, 0.29, 0), Vector3(0.17, 0.27, 0.79))
		"wooden_clog":
			shapes._box(surface, size, Vector3(0, -0.33, 0), Vector3(0.98, 0.27, 0.85))
			var toe := SphereMesh.new()
			toe.radial_segments = 8
			toe.rings = 4
			shapes._append(surface, toe, size, Vector3(0.18, 0.04, 0), Vector3(0.62, 0.88, 0.96))
			shapes._box(surface, size, Vector3(-0.27, -0.10, 0.32), Vector3(0.37, 0.36, 0.15))
			shapes._box(surface, size, Vector3(-0.27, -0.10, -0.32), Vector3(0.37, 0.36, 0.15))
		"sleep_mask":
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.22, 0, 0.07), Vector3(0.52, 0.68, 0.78), 8)
			shapes._box(surface, size, Vector3(0, 0, -0.14), Vector3(0.85, 0.65, 0.27))
		"hair_claw":
			shapes._cylinder(surface, size, Vector3(0, 0.34, 0), Vector3(0.92, 0.28, 0.31), 6, true)
			for tooth in range(4):
				var side := 1 if tooth % 2 == 0 else -1
				shapes._box(surface, size, Vector3(-0.34 + tooth * 0.23, 0.02, side * 0.26), Vector3(0.08, 0.66, 0.38))
				shapes._box(surface, size, Vector3(-0.34 + tooth * 0.23, -0.36, side * 0.14), Vector3(0.08, 0.17, 0.31))
		"bobby_pin":
			shapes._box(surface, size, Vector3(0, -0.02, 0.26), Vector3(0.89, 0.36, 0.10))
			shapes._box(surface, size, Vector3(-0.42, -0.02, 0), Vector3(0.11, 0.36, 0.58))
			for wave in range(5):
				shapes._box(surface, size, Vector3(-0.31 + wave * 0.16, 0.04, -0.19), Vector3(0.19, 0.33, 0.11), 0.37 if wave % 2 == 0 else -0.37)
		"headband":
			for segment in range(8):
				var angle := -0.35 + segment * 0.52
				var center := Vector3(cos(angle) * 0.40, 0, -sin(angle) * 0.42)
				shapes._box(surface, size, center, Vector3(0.086, 0.79, 0.24), angle)
		"brooch_flower":
			for petal in range(5):
				var angle := petal * TAU / 5
				shapes._cylinder(surface, size, Vector3(cos(angle) * 0.26, 0, sin(angle) * 0.26), Vector3(0.42, 0.50, 0.42), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.20, 0), Vector3(0.31, 0.51, 0.31), 6)
		"cufflink":
			shapes._box(surface, size, Vector3(0, 0.33, 0), Vector3(0.69, 0.30, 0.69), PI / 4)
			shapes._box(surface, size, Vector3(0, 0.03, 0), Vector3(0.25, 0.40, 0.24))
			shapes._cylinder(surface, size, Vector3(0, -0.29, 0), Vector3(0.83, 0.29, 0.31), 6, true)
		"badge_lanyard":
			shapes._ring(surface, size, Vector3(-0.16, 0, 0), Vector3(0.68, 0.64, 0.86))
			shapes._box(surface, size, Vector3(0.30, 0, 0), Vector3(0.31, 0.58, 0.63))
			shapes._box(surface, size, Vector3(0.30, 0.31, 0), Vector3(0.23, 0.23, 0.47))
		"clothes_hanger":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.22, 0, 0.07), Vector3(0.62, 0.44, 0.082), -side * 0.80)
			shapes._box(surface, size, Vector3(0, 0, 0.29), Vector3(0.91, 0.46, 0.059))
			shapes._box(surface, size, Vector3(0, 0, -0.22), Vector3(0.026, 0.45, 0.18))
			for piece in range(5):
				var angle := piece * 0.64
				shapes._box(surface, size, Vector3(cos(angle) * 0.072, 0, -0.27 - sin(angle) * 0.13), Vector3(0.035, 0.48, 0.09), angle)
		"lint_roller":
			shapes._cylinder(surface, size, Vector3(0.21, 0, 0), Vector3(0.57, 0.99, 0.99), 10, true)
			shapes._cylinder(surface, size, Vector3(-0.29, -0.10, 0), Vector3(0.40, 0.40, 0.40), 6, true)
		"shoehorn":
			shapes._box(surface, size, Vector3(-0.18, 0.06, 0), Vector3(0.57, 0.25, 0.33))
			shapes._cylinder(surface, size, Vector3(0.24, -0.17, 0), Vector3(0.50, 0.47, 0.95), 8)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0.25, 0.16, side * 0.35), Vector3(0.29, 0.53, 0.11), side * 0.13)
		"sewing_thimble":
			shapes._cylinder(surface, size, Vector3(0, -0.08, 0), Vector3(0.79, 0.78, 0.79), 8)
			shapes._ring(surface, size, Vector3(0, -0.36, 0), Vector3(0.99, 0.21, 0.99))
			shapes._cylinder(surface, size, Vector3(0, 0.35, 0), Vector3(0.66, 0.23, 0.66), 8)
		_:
			return false
	return true
