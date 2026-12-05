extends RefCounted

const ITEMS := [
	{"type": "strap_luggage_tag", "name": "Адресная бирка на чемодан", "size_m": Vector3(0.064, 0.015, 0.122), "mass_kg": 0.025},
	{"type": "horseshoe_neck_pillow", "name": "Дорожная подушка-подкова", "size_m": Vector3(0.26, 0.090, 0.24), "mass_kg": 0.16},
	{"type": "terminal_queue_barrier", "name": "Миниатюра ленточного ограждения в аэропорту", "size_m": Vector3(0.19, 0.125, 0.055), "mass_kg": 0.088},
	{"type": "ribbed_rolling_suitcase", "name": "Ребристый чемодан на колёсах", "size_m": Vector3(0.23, 0.32, 0.15), "mass_kg": 0.53},
	{"type": "terminal_luggage_trolley", "name": "Миниатюра багажной тележки", "size_m": Vector3(0.115, 0.145, 0.182), "mass_kg": 0.10},
	{"type": "skybridge_model", "name": "Макет телескопического трапа", "size_m": Vector3(0.24, 0.132, 0.12), "mass_kg": 0.13},
	{"type": "overhead_luggage_bin_model", "name": "Макет открытой багажной полки самолёта", "size_m": Vector3(0.17, 0.111, 0.095), "mass_kg": 0.075},
	{"type": "boarding_pass_stub", "name": "Посадочный талон с отрывным корешком", "size_m": Vector3(0.17, 0.009, 0.076), "mass_kg": 0.005},
	{"type": "cabin_seat_model", "name": "Миниатюра кресла авиапассажира", "size_m": Vector3(0.11, 0.173, 0.135), "mass_kg": 0.081},
	{"type": "suspended_luggage_scale", "name": "Ручной безмен для багажа", "size_m": Vector3(0.12, 0.095, 0.037), "mass_kg": 0.09},
	{"type": "train_berth_ladder_model", "name": "Миниатюра лестницы к верхней полке вагона", "size_m": Vector3(0.071, 0.18, 0.036), "mass_kg": 0.04},
	{"type": "airport_checkin_kiosk_model", "name": "Миниатюра киоска регистрации на рейс", "size_m": Vector3(0.090, 0.17, 0.067), "mass_kg": 0.084},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"strap_luggage_tag":
			shapes._box(surface, size, Vector3(0, -0.07, 0.11), Vector3(0.87, 0.60, 0.67))
			shapes._box(surface, size, Vector3(0, 0.24, 0.15), Vector3(0.64, 0.15, 0.42))
			shapes._box(surface, size, Vector3(0, -0.01, -0.23), Vector3(0.24, 0.42, 0.08))
			shapes._ring(surface, size, Vector3(0, -0.01, -0.36), Vector3(0.51, 0.38, 0.28))
		"horseshoe_neck_pillow":
			var cushion := SphereMesh.new()
			cushion.radial_segments = 8
			cushion.rings = 4
			for index in range(7):
				var angle := -PI * 0.7 + index * PI * 1.4 / 6
				var center := Vector3(sin(angle) * 0.31, 0.0, -cos(angle) * 0.27)
				shapes._append(surface, cushion, size, center, Vector3(0.31, 0.87, 0.37), Basis(Vector3.UP, -angle))
		"terminal_queue_barrier":
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.38, -0.428, 0), Vector3(0.21, 0.12, 0.94), 8)
				shapes._cylinder(surface, size, Vector3(side * 0.38, -0.02, 0), Vector3(0.060, 0.81, 0.26), 6)
				shapes._cylinder(surface, size, Vector3(side * 0.38, 0.42, 0), Vector3(0.10, 0.12, 0.39), 8)
			shapes._box(surface, size, Vector3(0, 0.393, 0), Vector3(0.73, 0.097, 0.083))
		"ribbed_rolling_suitcase":
			shapes._box(surface, size, Vector3(0, -0.11, 0), Vector3(0.88, 0.64, 0.89))
			for rib in [-0.28, -0.14, 0, 0.14, 0.28]:
				shapes._box(surface, size, Vector3(rib, -0.11, 0.449), Vector3(0.047, 0.51, 0.069))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.33, -0.429, 0), Vector3(0.097, 0.13, 0.27), 8, true)
				shapes._box(surface, size, Vector3(side * 0.18, 0.307, -0.28), Vector3(0.054, 0.25, 0.069))
			shapes._box(surface, size, Vector3(0, 0.431, -0.28), Vector3(0.45, 0.089, 0.11))
		"terminal_luggage_trolley":
			shapes._box(surface, size, Vector3(0, -0.25, -0.047), Vector3(0.86, 0.09, 0.89))
			shapes._box(surface, size, Vector3(0, -0.16, -0.452), Vector3(0.86, 0.14, 0.083))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.343, 0.096, 0.316), Vector3(0.08, 0.76, 0.083), Basis(Vector3.RIGHT, 0.17))
				for end in [-1, 1]:
					shapes._cylinder(surface, size, Vector3(side * 0.35, -0.37, end * 0.33), Vector3(0.14, 0.19, 0.20), 8, true)
			shapes._box(surface, size, Vector3(0, 0.433, 0.379), Vector3(0.78, 0.105, 0.093))
		"skybridge_model":
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.02, 0.24, 0.03), Vector3(0.77, 0.31, 0.62), Basis(Vector3.BACK, -0.13))
			shapes._cylinder(surface, size, Vector3(-0.375, 0.27, 0.03), Vector3(0.17, 0.39, 0.69), 8)
			shapes._box(surface, size, Vector3(0.355, 0.164, 0.03), Vector3(0.25, 0.28, 0.73))
			shapes._box(surface, size, Vector3(0.18, -0.22, 0.025), Vector3(0.115, 0.49, 0.19))
			shapes._box(surface, size, Vector3(0.18, -0.431, 0.025), Vector3(0.28, 0.11, 0.53))
		"overhead_luggage_bin_model":
			shapes._box(surface, size, Vector3(0, -0.024, -0.39), Vector3(0.97, 0.58, 0.17))
			shapes._box(surface, size, Vector3(0, -0.282, -0.092), Vector3(0.97, 0.15, 0.71))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.443, -0.021, -0.085), Vector3(0.085, 0.57, 0.71))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.333, -0.013), Vector3(0.97, 0.11, 0.72), Basis(Vector3.RIGHT, -0.30))
			shapes._box(surface, size, Vector3(0, 0.443, 0.247), Vector3(0.25, 0.087, 0.096))
		"boarding_pass_stub":
			shapes._box(surface, size, Vector3(-0.126, -0.1, 0), Vector3(0.74, 0.30, 0.96))
			shapes._box(surface, size, Vector3(0.37, -0.1, 0), Vector3(0.24, 0.27, 0.91))
			shapes._box(surface, size, Vector3(0.247, -0.1, 0), Vector3(0.025, 0.27, 0.54))
			for index in range(5):
				shapes._box(surface, size, Vector3(0.28 + index * 0.036, 0.059, 0.05), Vector3(0.012, 0.045, 0.49))
			shapes._box(surface, size, Vector3(-0.149, 0.067, -0.29), Vector3(0.545, 0.045, 0.16))
		"cabin_seat_model":
			shapes._box(surface, size, Vector3(0, -0.147, 0.043), Vector3(0.72, 0.18, 0.83))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.19, -0.266), Vector3(0.74, 0.53, 0.195), Basis(Vector3.RIGHT, -0.23))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.425, -0.07, 0.086), Vector3(0.12, 0.085, 0.67))
				shapes._box(surface, size, Vector3(side * 0.27, -0.328, 0.085), Vector3(0.083, 0.31, 0.58))
		"suspended_luggage_scale":
			shapes._box(surface, size, Vector3(0, 0.20, 0), Vector3(0.93, 0.285, 0.91))
			shapes._box(surface, size, Vector3(0.03, 0.35, 0), Vector3(0.44, 0.095, 0.58))
			shapes._box(surface, size, Vector3(0, -0.046, 0), Vector3(0.073, 0.23, 0.20))
			shapes._box(surface, size, Vector3(0.08, -0.195, 0), Vector3(0.24, 0.085, 0.26))
			shapes._box(surface, size, Vector3(0.17, -0.32, 0), Vector3(0.083, 0.27, 0.25))
			shapes._box(surface, size, Vector3(0.06, -0.436, 0), Vector3(0.24, 0.085, 0.25))
		"train_berth_ladder_model":
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.413, -0.017, 0), Vector3(0.106, 0.92, 0.22), Basis(Vector3.RIGHT, 0.22))
				shapes._box(surface, size, Vector3(side * 0.413, 0.415, 0.20), Vector3(0.106, 0.135, 0.48))
			for height in [-0.34, -0.15, 0.04, 0.23]:
				shapes._box(surface, size, Vector3(0, height, height * 0.224), Vector3(0.77, 0.069, 0.22))
		"airport_checkin_kiosk_model":
			shapes._box(surface, size, Vector3(0, -0.435, -0.017), Vector3(0.87, 0.119, 0.90))
			shapes._box(surface, size, Vector3(0, -0.18, -0.091), Vector3(0.48, 0.45, 0.50))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.22, -0.03), Vector3(0.94, 0.44, 0.28), Basis(Vector3.RIGHT, -0.40))
			shapes._box(surface, size, Vector3(0, 0.02, 0.24), Vector3(0.76, 0.095, 0.45))
			shapes._box(surface, size, Vector3(0.218, -0.05, 0.22), Vector3(0.23, 0.100, 0.33))
		_:
			return false
	return true
