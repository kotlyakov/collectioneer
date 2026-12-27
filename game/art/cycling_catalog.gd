extends RefCounted

const ITEMS := [
	{"type": "bike_saddle", "name": "Велосипедное седло на рельсах", "size_m": Vector3(0.13, 0.06, 0.225), "mass_kg": 0.24},
	{"type": "drop_handlebar", "name": "Шоссейный руль-баран", "size_m": Vector3(0.30, 0.10, 0.15), "mass_kg": 0.27},
	{"type": "bike_crankset", "name": "Велосипедный шатун с ведущей звездой", "size_m": Vector3(0.225, 0.022, 0.14), "mass_kg": 0.32},
	{"type": "bike_disc_rotor", "name": "Перфорированный тормозной ротор", "size_m": Vector3(0.15, 0.012, 0.15), "mass_kg": 0.12},
	{"type": "bike_hub", "name": "Велосипедная втулка с фланцами", "size_m": Vector3(0.16, 0.061, 0.061), "mass_kg": 0.21},
	{"type": "bike_rear_derailleur", "name": "Задний переключатель с двумя роликами", "size_m": Vector3(0.12, 0.17, 0.069), "mass_kg": 0.25},
	{"type": "bike_brake_lever", "name": "Ручка велосипедного тормоза с хомутом", "size_m": Vector3(0.17, 0.045, 0.083), "mass_kg": 0.105},
	{"type": "bike_u_lock", "name": "Скобовый велосипедный замок", "size_m": Vector3(0.13, 0.21, 0.035), "mass_kg": 0.37},
	{"type": "bike_bottle_cage", "name": "Флягодержатель с открытым верхом", "size_m": Vector3(0.077, 0.137, 0.083), "mass_kg": 0.052},
	{"type": "bike_clip_fender", "name": "Съёмное велосипедное крыло", "size_m": Vector3(0.067, 0.07, 0.248), "mass_kg": 0.075},
	{"type": "bike_floor_display", "name": "Подставка для парковки велосипеда за колесо", "size_m": Vector3(0.16, 0.16, 0.2), "mass_kg": 0.37},
	{"type": "bike_repair_stand_model", "name": "Миниатюра ремонтной стойки с зажимом", "size_m": Vector3(0.145, 0.24, 0.14), "mass_kg": 0.095},
	{"type": "bike_tire_lever", "name": "Бортировочная лопатка с крючком для спицы", "size_m": Vector3(0.126, 0.019, 0.028), "mass_kg": 0.025},
	{"type": "bike_chain_breaker", "name": "Выжимка велосипедной цепи", "size_m": Vector3(0.092, 0.052, 0.042), "mass_kg": 0.13},
	{"type": "bike_chain_whip", "name": "Ключ-хлыст для велосипедной кассеты", "size_m": Vector3(0.22, 0.021, 0.075), "mass_kg": 0.19},
	{"type": "bike_spoke_key", "name": "Спицевой ключ с боковым пазом", "size_m": Vector3(0.042, 0.012, 0.044), "mass_kg": 0.032},
	{"type": "bike_spoked_wheel_model", "name": "Миниатюра велосипедного колеса со спицами", "size_m": Vector3(0.19, 0.19, 0.037), "mass_kg": 0.089},
	{"type": "bike_bar_end_mirror", "name": "Велозеркало с креплением в торец руля", "size_m": Vector3(0.13, 0.095, 0.035), "mass_kg": 0.061},
	{"type": "bike_kickstand", "name": "Складная велосипедная подножка", "size_m": Vector3(0.055, 0.22, 0.047), "mass_kg": 0.17},
	{"type": "bike_shoe_cleat", "name": "Шип подошвы для контактной педали", "size_m": Vector3(0.071, 0.02, 0.07), "mass_kg": 0.044},
	{"type": "bike_spoke_reflector", "name": "Велосипедный отражатель на спицу", "size_m": Vector3(0.086, 0.022, 0.033), "mass_kg": 0.021},
	{"type": "bike_suspension_fork_model", "name": "Миниатюра амортизационной вилки велосипеда", "size_m": Vector3(0.106, 0.225, 0.043), "mass_kg": 0.13},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"bike_saddle":
			var saddle := SphereMesh.new()
			saddle.radial_segments = 8
			saddle.rings = 2
			shapes._append(surface, saddle, size, Vector3(0, 0.16, -0.22), Vector3(0.98, 0.57, 0.53))
			shapes._append(surface, saddle, size, Vector3(0, 0.12, 0.18), Vector3(0.40, 0.52, 0.61))
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.26, 0, -0.35), Vector3(side * 0.10, -0.34, 0.30), 0.07)
			shapes._box(surface, size, Vector3(0, -0.27, -0.05), Vector3(0.45, 0.15, 0.22))
		"drop_handlebar":
			_bar(surface, size, shapes, Vector3(-0.39, 0.33, 0.25), Vector3(0.39, 0.33, 0.25), 0.12)
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.39, 0.33, 0.25), Vector3(side * 0.415, 0.22, -0.28), 0.14)
				_bar(surface, size, shapes, Vector3(side * 0.415, 0.22, -0.28), Vector3(side * 0.415, -0.23, -0.40), 0.14)
				_bar(surface, size, shapes, Vector3(side * 0.415, -0.23, -0.40), Vector3(side * 0.415, -0.35, 0.10), 0.14)
		"bike_crankset":
			_rim(surface, size, shapes, Vector3(-0.20, 0.04, 0), Vector3(0.56, 1, 0.93), false)
			shapes._cylinder(surface, size, Vector3(-0.20, 0.02, 0), Vector3(0.19, 0.40, 0.25), 8)
			for i in 8:
				var turn := Basis(Vector3.UP, TAU * i / 8.0)
				var tooth := Vector3(-0.20, 0.04, 0) + (turn * Vector3(0.28, 0, 0)) * Vector3(1, 1, 1.56)
				shapes._append(surface, BoxMesh.new(), size, tooth, Vector3(0.041, 0.22, 0.08), turn)
			_bar(surface, size, shapes, Vector3(-0.20, -0.16, 0), Vector3(0.40, -0.20, 0.16), 0.14)
			shapes._cylinder(surface, size, Vector3(0.40, -0.18, 0.16), Vector3(0.15, 0.30, 0.19), 8)
		"bike_disc_rotor":
			_rim(surface, size, shapes, Vector3.ZERO, Vector3(0.99, 1, 0.99), false)
			_rim(surface, size, shapes, Vector3.ZERO, Vector3(0.43, 1, 0.43), false)
			for i in 6:
				var turn := Basis(Vector3.UP, TAU * i / 6.0)
				shapes._append(surface, BoxMesh.new(), size, turn * Vector3(0.31, 0, 0.04), Vector3(0.29, 0.34, 0.075), turn)
		"bike_hub":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(1, 0.26, 0.26), 6, true)
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.47, 0.61, 0.61), 8, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.24, 0, 0), Vector3(0.10, 0.96, 0.96), 10, true)
		"bike_rear_derailleur":
			shapes._box(surface, size, Vector3(-0.19, 0.34, -0.20), Vector3(0.51, 0.28, 0.56))
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(-0.27, 0.27, side * 0.22), Vector3(0.15, 0.01, side * 0.22), 0.13)
				_bar(surface, size, shapes, Vector3(0.15, 0.01, side * 0.18), Vector3(0.31, -0.35, side * 0.18), 0.14)
			for center in [Vector3(0.09, -0.02, 0), Vector3(0.30, -0.36, 0)]:
				shapes._cylinder(surface, size, center, Vector3(0.33, 0.26, 0.37), 8, false, true)
		"bike_brake_lever":
			_rim(surface, size, shapes, Vector3(-0.32, 0, 0), Vector3(0.31, 0.88, 0.71), false)
			shapes._box(surface, size, Vector3(-0.20, 0, 0.28), Vector3(0.30, 0.72, 0.26))
			_bar(surface, size, shapes, Vector3(-0.10, 0, 0.29), Vector3(0.23, 0, 0.40), 0.14)
			_bar(surface, size, shapes, Vector3(0.23, 0, 0.40), Vector3(0.43, 0, 0.27), 0.13)
		"bike_u_lock":
			shapes._box(surface, size, Vector3(0, -0.38, 0), Vector3(1, 0.22, 0.96))
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.37, -0.32, 0), Vector3(side * 0.37, 0.25, 0), 0.16)
				_bar(surface, size, shapes, Vector3(side * 0.37, 0.25, 0), Vector3(side * 0.23, 0.40, 0), 0.16)
			_bar(surface, size, shapes, Vector3(-0.23, 0.40, 0), Vector3(0.23, 0.40, 0), 0.16)
		"bike_bottle_cage":
			shapes._box(surface, size, Vector3(0, 0, -0.40), Vector3(0.23, 0.85, 0.12))
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(0, -0.41, -0.36), Vector3(side * 0.31, -0.39, 0.25), 0.09)
				_bar(surface, size, shapes, Vector3(side * 0.31, -0.39, 0.25), Vector3(side * 0.41, 0.20, 0.30), 0.09)
				_bar(surface, size, shapes, Vector3(side * 0.41, 0.20, 0.30), Vector3(side * 0.35, 0.30, -0.27), 0.09)
		"bike_clip_fender":
			var panel := BoxMesh.new()
			for i in 5:
				var start_z := lerpf(-0.44, 0.44, i / 5.0)
				var end_z := lerpf(-0.44, 0.44, (i + 1) / 5.0)
				var start := Vector3(0, 0.17 - start_z * start_z * 2.45, start_z)
				var end := Vector3(0, 0.17 - end_z * end_z * 2.45, end_z)
				var span := end - start
				var rotation := Basis(Quaternion(Vector3.BACK, span.normalized()))
				# Overlap the adjoining panels across each bend in the guard.
				shapes._append(surface, panel, size, (start + end) * 0.5, Vector3(0.89, 0.09, span.length() + 0.05), rotation)
			shapes._box(surface, size, Vector3(0, 0.06, -0.22), Vector3(0.28, 0.31, 0.12))
			shapes._box(surface, size, Vector3(0, -0.10, -0.29), Vector3(0.45, 0.13, 0.21))
		"bike_floor_display":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.37, -0.41, 0), Vector3(0.16, 0.13, 0.97))
				_bar(surface, size, shapes, Vector3(side * 0.37, -0.34, -0.29), Vector3(side * 0.17, 0.32, 0.20), 0.11)
				_bar(surface, size, shapes, Vector3(side * 0.17, 0.32, 0.20), Vector3(side * 0.37, -0.34, 0.31), 0.11)
			shapes._box(surface, size, Vector3(0, -0.41, 0.19), Vector3(0.75, 0.12, 0.19))
		"bike_repair_stand_model":
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.14, 0.87, 0.14), 6)
			for i in 3:
				var angle := TAU * i / 3.0
				_bar(surface, size, shapes, Vector3(0, -0.17, 0), Vector3(cos(angle) * 0.43, -0.44, sin(angle) * 0.43), 0.09)
			shapes._box(surface, size, Vector3(0.18, 0.35, 0), Vector3(0.48, 0.13, 0.14))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0.36, 0.35, side * 0.14), Vector3(0.25, 0.17, 0.09))
		"bike_tire_lever":
			shapes._box(surface, size, Vector3(-0.02, 0, 0), Vector3(0.73, 0.54, 0.68))
			shapes._box(surface, size, Vector3(0.40, 0.10, 0), Vector3(0.17, 0.38, 0.94))
			shapes._box(surface, size, Vector3(-0.40, -0.01, -0.13), Vector3(0.17, 0.50, 0.42))
			shapes._box(surface, size, Vector3(-0.45, 0, 0.13), Vector3(0.09, 0.57, 0.24))
		"bike_chain_breaker":
			shapes._box(surface, size, Vector3(-0.26, 0, 0), Vector3(0.39, 0.72, 0.79))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.04, 0, side * 0.31), Vector3(0.30, 0.70, 0.13))
			shapes._cylinder(surface, size, Vector3(0.14, 0, 0), Vector3(0.49, 0.19, 0.24), 6, true)
			shapes._cylinder(surface, size, Vector3(0.36, 0, 0), Vector3(0.15, 0.91, 0.21), 6)
		"bike_chain_whip":
			shapes._box(surface, size, Vector3(-0.22, 0, -0.11), Vector3(0.55, 0.70, 0.34))
			shapes._box(surface, size, Vector3(0.20, 0, -0.11), Vector3(0.38, 0.46, 0.21))
			for i in 5:
				var angle := i * 0.54
				var center := Vector3(0.27 + 0.12 * sin(angle), 0, 0.07 - 0.26 * cos(angle))
				shapes._box(surface, size, center, Vector3(0.06, 0.48, 0.21), angle)
		"bike_spoke_key":
			for i in 5:
				var angle := TAU * (i + 1) / 6.0
				shapes._box(surface, size, Vector3(sin(angle) * 0.33, 0, cos(angle) * 0.33), Vector3(0.33, 0.65, 0.26), angle)
			shapes._box(surface, size, Vector3(-0.18, 0, 0.33), Vector3(0.18, 0.88, 0.23))
			shapes._box(surface, size, Vector3(0.18, 0, 0.33), Vector3(0.18, 0.88, 0.23))
		"bike_spoked_wheel_model":
			_rim(surface, size, shapes, Vector3.ZERO, Vector3(0.99, 0.99, 0.91), true)
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.15, 0.15, 0.91), 8, false, true)
			for i in 8:
				var angle := TAU * i / 8.0
				_bar(surface, size, shapes, Vector3(0, 0, (-1 if i % 2 == 0 else 1) * 0.16), Vector3(cos(angle) * 0.45, sin(angle) * 0.45, 0), 0.025)
		"bike_bar_end_mirror":
			shapes._cylinder(surface, size, Vector3(-0.34, -0.30, 0), Vector3(0.28, 0.23, 0.65), 6, true)
			_bar(surface, size, shapes, Vector3(-0.22, -0.30, 0), Vector3(0.04, 0.18, 0.03), 0.08)
			shapes._cylinder(surface, size, Vector3(0.20, 0.17, 0.06), Vector3(0.57, 0.60, 0.44), 10, false, true)
			shapes._cylinder(surface, size, Vector3(0.20, 0.17, 0.27), Vector3(0.46, 0.48, 0.12), 10, false, true)
		"bike_kickstand":
			shapes._box(surface, size, Vector3(-0.11, 0.38, 0), Vector3(0.72, 0.18, 0.72))
			shapes._cylinder(surface, size, Vector3(0.02, 0.31, 0), Vector3(0.35, 0.15, 0.79), 6, false, true)
			_bar(surface, size, shapes, Vector3(0.02, 0.30, 0), Vector3(0.28, -0.40, 0.11), 0.14)
			shapes._box(surface, size, Vector3(0.28, -0.41, 0.11), Vector3(0.39, 0.18, 0.68))
		"bike_shoe_cleat":
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.91, 0.46, 0.95), 3)
			shapes._box(surface, size, Vector3(0, 0.10, 0.22), Vector3(0.64, 0.40, 0.33))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.18, 0.20, 0.03), Vector3(0.17, 0.35, 0.14), 6)
			shapes._box(surface, size, Vector3(0, 0.04, -0.39), Vector3(0.31, 0.62, 0.19))
		"bike_spoke_reflector":
			shapes._box(surface, size, Vector3(0, -0.04, 0), Vector3(0.88, 0.46, 0.79))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.39, 0.13, 0), Vector3(0.12, 0.56, 0.86))
				shapes._box(surface, size, Vector3(0, 0.14, side * 0.36), Vector3(0.73, 0.46, 0.11))
			for i in 4:
				shapes._box(surface, size, Vector3((i - 1.5) * 0.15, 0.24, 0), Vector3(0.028, 0.15, 0.61))
		"bike_suspension_fork_model":
			shapes._cylinder(surface, size, Vector3(0, 0.37, 0), Vector3(0.20, 0.25, 0.62), 6)
			shapes._box(surface, size, Vector3(0, 0.21, 0), Vector3(0.87, 0.12, 0.77))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.32, 0.05, 0), Vector3(0.15, 0.24, 0.48), 6)
				shapes._cylinder(surface, size, Vector3(side * 0.32, -0.26, 0.05), Vector3(0.24, 0.42, 0.80), 6)
			shapes._box(surface, size, Vector3(0, -0.14, -0.27), Vector3(0.58, 0.11, 0.33))
		_:
			return false
	return true

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector3, to: Vector3, width: float) -> void:
	var direction := to - from
	var basis := Basis(Quaternion(Vector3.UP, direction.normalized()))
	shapes._append(surface, BoxMesh.new(), size, (from + to) * 0.5, Vector3(width, direction.length(), width), basis)

static func _rim(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, upright: bool) -> void:
	var ring := TorusMesh.new()
	ring.inner_radius = 0.37
	ring.outer_radius = 0.5
	ring.rings = 10
	ring.ring_segments = 4
	if upright:
		shapes._append(surface, ring, size, center, Vector3(scale.x, scale.z, scale.y), Basis(Vector3.RIGHT, PI / 2))
	else:
		shapes._append(surface, ring, size, center, scale)
