extends RefCounted

const ITEMS := [
	{"type": "toy_fire_engine", "name": "Пожарная машина", "size_m": Vector3(0.171, 0.079, 0.061), "mass_kg": 0.14},
	{"type": "toy_dump_truck", "name": "Самосвал", "size_m": Vector3(0.162, 0.091, 0.069), "mass_kg": 0.14},
	{"type": "toy_forklift", "name": "Вилочный погрузчик", "size_m": Vector3(0.133, 0.099, 0.062), "mass_kg": 0.11},
	{"type": "toy_excavator", "name": "Экскаватор", "size_m": Vector3(0.16, 0.12, 0.074), "mass_kg": 0.15},
	{"type": "toy_bulldozer", "name": "Бульдозер", "size_m": Vector3(0.138, 0.078, 0.086), "mass_kg": 0.14},
	{"type": "toy_road_roller", "name": "Дорожный каток", "size_m": Vector3(0.125, 0.083, 0.064), "mass_kg": 0.12},
	{"type": "toy_cement_mixer", "name": "Бетономешалка", "size_m": Vector3(0.159, 0.084, 0.064), "mass_kg": 0.13},
	{"type": "toy_street_sweeper", "name": "Подметальная машина", "size_m": Vector3(0.127, 0.076, 0.081), "mass_kg": 0.10},
	{"type": "toy_tow_truck", "name": "Эвакуатор", "size_m": Vector3(0.158, 0.08, 0.064), "mass_kg": 0.13},
	{"type": "toy_mobile_crane", "name": "Автокран", "size_m": Vector3(0.165, 0.13, 0.069), "mass_kg": 0.14},
	{"type": "toy_garbage_truck", "name": "Мусоровоз", "size_m": Vector3(0.156, 0.087, 0.064), "mass_kg": 0.13},
	{"type": "toy_tram", "name": "Трамвай", "size_m": Vector3(0.167, 0.105, 0.056), "mass_kg": 0.12},
	{"type": "toy_rail_handcar", "name": "Ручная дрезина", "size_m": Vector3(0.108, 0.076, 0.065), "mass_kg": 0.087},
	{"type": "toy_bicycle", "name": "Игрушечный велосипед", "size_m": Vector3(0.129, 0.074, 0.043), "mass_kg": 0.056},
	{"type": "toy_kick_scooter", "name": "Игрушечный самокат", "size_m": Vector3(0.11, 0.095, 0.038), "mass_kg": 0.049},
	{"type": "toy_snowmobile", "name": "Снегоход", "size_m": Vector3(0.132, 0.065, 0.072), "mass_kg": 0.091},
	{"type": "toy_dirt_bike", "name": "Кроссовый мотоцикл", "size_m": Vector3(0.126, 0.077, 0.044), "mass_kg": 0.075},
	{"type": "toy_cable_car", "name": "Кабинка канатной дороги", "size_m": Vector3(0.074, 0.111, 0.070), "mass_kg": 0.062},
	{"type": "toy_sailing_catamaran", "name": "Парусный катамаран", "size_m": Vector3(0.131, 0.155, 0.075), "mass_kg": 0.081},
	{"type": "toy_canoe", "name": "Каноэ", "size_m": Vector3(0.162, 0.039, 0.049), "mass_kg": 0.038},
	{"type": "toy_airboat", "name": "Аэролодка", "size_m": Vector3(0.133, 0.085, 0.071), "mass_kg": 0.083},
	{"type": "toy_hot_air_balloon", "name": "Аэростат с корзиной", "size_m": Vector3(0.079, 0.131, 0.079), "mass_kg": 0.055},
	{"type": "toy_hovercraft", "name": "Катер на воздушной подушке", "size_m": Vector3(0.144, 0.068, 0.093), "mass_kg": 0.096},
	{"type": "toy_airship", "name": "Дирижабль", "size_m": Vector3(0.157, 0.075, 0.067), "mass_kg": 0.062},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"toy_fire_engine":
			_lorry(surface, size, shapes)
			shapes._box(surface, size, Vector3(-0.15, 0.02, 0), Vector3(0.65, 0.47, 0.92))
			shapes._box(surface, size, Vector3(-0.22, 0.29, 0), Vector3(0.16, 0.10, 0.30))
			for z in [-0.19, 0.19]:
				shapes._box(surface, size, Vector3(-0.14, 0.41, z), Vector3(0.69, 0.13, 0.073))
			for x in [-0.42, -0.25, -0.08, 0.09, 0.20]:
				shapes._box(surface, size, Vector3(x, 0.41, 0), Vector3(0.046, 0.096, 0.39))
			shapes._box(surface, size, Vector3(0.29, 0.35, 0), Vector3(0.08, 0.15, 0.50))
		"toy_dump_truck":
			_lorry(surface, size, shapes)
			for z in [-0.43, 0.43]:
				_prism(surface, size, [Vector2(-0.49, -0.13), Vector2(0.11, 0.15), Vector2(0.01, 0.49), Vector2(-0.47, 0.27)], z - 0.047, z + 0.047)
			_bar(surface, size, shapes, Vector3(-0.47, -0.12, 0), Vector3(0.09, 0.19, 0), 0.1, 0.86)
			shapes._box(surface, size, Vector3(-0.465, 0.065, 0), Vector3(0.052, 0.36, 0.90))
		"toy_forklift":
			_wheels(surface, size, shapes, [-0.34, 0.09], -0.34, 0.38, 0.31, 0.18)
			shapes._box(surface, size, Vector3(-0.19, -0.11, 0), Vector3(0.60, 0.36, 0.90))
			shapes._box(surface, size, Vector3(-0.22, 0.11, 0), Vector3(0.24, 0.11, 0.45))
			shapes._box(surface, size, Vector3(-0.37, 0.21, 0), Vector3(0.072, 0.26, 0.48))
			for z in [-0.29, 0.29]:
				shapes._box(surface, size, Vector3(0.18, 0.14, z), Vector3(0.058, 0.71, 0.12))
				shapes._box(surface, size, Vector3(0.33, -0.30, z), Vector3(0.34, 0.09, 0.13))
			shapes._box(surface, size, Vector3(0.18, -0.22, 0), Vector3(0.09, 0.16, 0.70))
		"toy_excavator":
			_tracks(surface, size, -0.105, 0.34, 0.78)
			shapes._box(surface, size, Vector3(-0.28, -0.04, 0), Vector3(0.44, 0.28, 0.80))
			_prism(surface, size, [Vector2(-0.43, 0.08), Vector2(-0.09, 0.08), Vector2(-0.14, 0.37), Vector2(-0.38, 0.37)], -0.30, 0.12)
			_bar(surface, size, shapes, Vector3(-0.10, -0.04, 0.20), Vector3(0.17, 0.44, 0.20), 0.10, 0.17)
			_bar(surface, size, shapes, Vector3(0.17, 0.44, 0.20), Vector3(0.37, -0.05, 0.20), 0.075, 0.15)
			_prism(surface, size, [Vector2(0.30, -0.04), Vector2(0.39, -0.04), Vector2(0.50, -0.24), Vector2(0.33, -0.24), Vector2(0.25, -0.12)], -0.10, 0.46)
		"toy_bulldozer":
			_tracks(surface, size, -0.13, 0.33, 0.71)
			shapes._box(surface, size, Vector3(-0.15, -0.09, 0), Vector3(0.62, 0.24, 0.53))
			shapes._box(surface, size, Vector3(-0.21, 0.23, 0), Vector3(0.30, 0.43, 0.54))
			for z in [-0.26, 0.26]:
				_bar(surface, size, shapes, Vector3(-0.23, -0.19, z), Vector3(0.38, -0.33, z), 0.09, 0.12)
			_prism(surface, size, [Vector2(0.32, 0.12), Vector2(0.42, 0.12), Vector2(0.40, -0.16), Vector2(0.50, -0.42), Vector2(0.40, -0.42), Vector2(0.32, -0.24)], -0.50, 0.50)
		"toy_road_roller":
			_wheels(surface, size, shapes, [-0.31], -0.31, 0.33, 0.37, 0.25)
			shapes._cylinder(surface, size, Vector3(0.27, -0.23, 0), Vector3(0.46, 0.54, 0.81), 8, false, true)
			shapes._box(surface, size, Vector3(-0.18, 0, 0), Vector3(0.63, 0.37, 0.78))
			shapes._box(surface, size, Vector3(-0.18, 0.27, 0), Vector3(0.29, 0.29, 0.66))
			for z in [-0.447, 0.447]:
				_bar(surface, size, shapes, Vector3(0.02, 0.04, z), Vector3(0.28, -0.22, z), 0.13, 0.10)
		"toy_cement_mixer":
			_lorry(surface, size, shapes)
			var drum := CylinderMesh.new()
			drum.height = 1.0
			drum.top_radius = 0.50
			drum.bottom_radius = 0.30
			drum.radial_segments = 8
			drum.rings = 0
			shapes._append(surface, drum, size, Vector3(-0.10, 0.12, 0), Vector3(0.51, 0.61, 0.91), Basis(Vector3.BACK, -1.05))
			shapes._box(surface, size, Vector3(-0.30, 0.09, 0), Vector3(0.15, 0.47, 0.45))
			_bar(surface, size, shapes, Vector3(-0.29, 0.28, 0), Vector3(-0.447, 0.01, 0), 0.10, 0.29)
		"toy_street_sweeper":
			_wheels(surface, size, shapes, [-0.29, 0.26], -0.31, 0.30, 0.36, 0.16)
			shapes._box(surface, size, Vector3(-0.20, 0.06, 0), Vector3(0.58, 0.69, 0.76))
			_prism(surface, size, [Vector2(0.09, -0.19), Vector2(0.44, -0.19), Vector2(0.44, 0.01), Vector2(0.28, 0.50), Vector2(0.09, 0.50)], -0.36, 0.36)
			for z in [-0.32, 0.32]:
				shapes._cylinder(surface, size, Vector3(0.35, -0.43, z), Vector3(0.30, 0.09, 0.36), 7)
				shapes._box(surface, size, Vector3(0.35, -0.28, z), Vector3(0.09, 0.25, 0.09))
		"toy_tow_truck":
			_lorry(surface, size, shapes)
			_bar(surface, size, shapes, Vector3(-0.46, -0.32, 0), Vector3(0.16, 0.14, 0), 0.09, 0.88)
			for z in [-0.36, 0.36]:
				_bar(surface, size, shapes, Vector3(-0.44, -0.28, z), Vector3(0.15, 0.19, z), 0.05, 0.06)
			shapes._cylinder(surface, size, Vector3(0.10, 0.22, 0), Vector3(0.12, 0.16, 0.23), 6, false, true)
		"toy_mobile_crane":
			_lorry(surface, size, shapes)
			shapes._cylinder(surface, size, Vector3(-0.18, -0.078, 0), Vector3(0.36, 0.19, 0.72), 6)
			shapes._box(surface, size, Vector3(-0.21, 0.04, 0), Vector3(0.29, 0.19, 0.47))
			_bar(surface, size, shapes, Vector3(-0.26, 0.06, 0), Vector3(0.10, 0.30, 0), 0.11, 0.19)
			_bar(surface, size, shapes, Vector3(0.08, 0.29, 0), Vector3(0.36, 0.47, 0), 0.06, 0.12)
			shapes._box(surface, size, Vector3(0.36, 0.28, 0), Vector3(0.024, 0.34, 0.039))
			shapes._box(surface, size, Vector3(0.38, 0.10, 0), Vector3(0.074, 0.05, 0.09))
		"toy_garbage_truck":
			_lorry(surface, size, shapes)
			_prism(surface, size, [Vector2(-0.47, -0.22), Vector2(0.16, -0.22), Vector2(0.15, 0.48), Vector2(-0.33, 0.45), Vector2(-0.49, 0.12)], -0.42, 0.42)
			for z in [-0.43, 0.43]:
				_bar(surface, size, shapes, Vector3(-0.44, -0.11, z), Vector3(-0.28, 0.30, z), 0.058, 0.12)
			shapes._box(surface, size, Vector3(-0.438, -0.05, 0), Vector3(0.12, 0.10, 0.57))
		"toy_tram":
			_wheels(surface, size, shapes, [-0.28, 0.28], -0.37, 0.32, 0.26, 0.22)
			shapes._box(surface, size, Vector3(0, -0.22, 0), Vector3(0.98, 0.22, 0.99))
			_prism(surface, size, [Vector2(-0.48, 0.07), Vector2(0.48, 0.07), Vector2(0.41, 0.22), Vector2(-0.41, 0.22)], -0.50, 0.50)
			for x in [-0.43, 0.0, 0.43]:
				for z in [-0.42, 0.42]:
					shapes._box(surface, size, Vector3(x, -0.012, z), Vector3(0.049, 0.194, 0.13))
			_bar(surface, size, shapes, Vector3(-0.11, 0.22, 0), Vector3(0.08, 0.34, 0), 0.036, 0.18)
			_bar(surface, size, shapes, Vector3(0.08, 0.34, 0), Vector3(-0.07, 0.465, 0), 0.036, 0.18)
			shapes._box(surface, size, Vector3(-0.07, 0.475, 0), Vector3(0.10, 0.05, 0.55))
		"toy_rail_handcar":
			_wheels(surface, size, shapes, [-0.30, 0.30], -0.33, 0.38, 0.34, 0.22)
			shapes._box(surface, size, Vector3(0, -0.15, 0), Vector3(0.96, 0.13, 0.94))
			_prism(surface, size, [Vector2(-0.20, -0.09), Vector2(0.22, -0.09), Vector2(0.08, 0.32), Vector2(-0.07, 0.32)], -0.13, 0.13)
			_bar(surface, size, shapes, Vector3(-0.40, 0.17, 0), Vector3(0.39, 0.43, 0), 0.071, 0.16)
			for x in [-0.40, 0.39]:
				var y := 0.43 if x > 0 else 0.17
				shapes._box(surface, size, Vector3(x, y, 0), Vector3(0.07, 0.10, 0.68))
		"toy_bicycle":
			_spoked_wheel(surface, size, shapes, -0.31)
			_spoked_wheel(surface, size, shapes, 0.31)
			_bar(surface, size, shapes, Vector3(-0.31, -0.20, 0), Vector3(-0.10, 0.26, 0), 0.051, 0.14)
			_bar(surface, size, shapes, Vector3(-0.31, -0.20, 0), Vector3(0.03, -0.22, 0), 0.050, 0.14)
			_bar(surface, size, shapes, Vector3(-0.10, 0.26, 0), Vector3(0.03, -0.22, 0), 0.051, 0.13)
			_bar(surface, size, shapes, Vector3(0.03, -0.22, 0), Vector3(0.20, 0.23, 0), 0.055, 0.14)
			_bar(surface, size, shapes, Vector3(-0.10, 0.24, 0), Vector3(0.21, 0.24, 0), 0.048, 0.14)
			_bar(surface, size, shapes, Vector3(0.31, -0.20, 0), Vector3(0.17, 0.41, 0), 0.052, 0.16)
			shapes._box(surface, size, Vector3(-0.12, 0.33, 0), Vector3(0.23, 0.09, 0.52))
			shapes._box(surface, size, Vector3(0.17, 0.43, 0), Vector3(0.075, 0.07, 0.96))
		"toy_kick_scooter":
			for x in [-0.39, 0.38]:
				shapes._cylinder(surface, size, Vector3(x, -0.39, 0), Vector3(0.18, 0.22, 0.40), 8, false, true)
			shapes._box(surface, size, Vector3(-0.12, -0.29, 0), Vector3(0.65, 0.075, 0.68))
			_bar(surface, size, shapes, Vector3(0.19, -0.29, 0), Vector3(0.36, -0.14, 0), 0.083, 0.33)
			_bar(surface, size, shapes, Vector3(0.38, -0.39, 0), Vector3(0.29, 0.44, 0), 0.06, 0.25)
			shapes._box(surface, size, Vector3(0.29, 0.44, 0), Vector3(0.09, 0.11, 0.98))
		"toy_snowmobile":
			_prism(surface, size, [Vector2(-0.49, -0.25), Vector2(-0.43, -0.43), Vector2(0.06, -0.43), Vector2(0.19, -0.24), Vector2(0.10, -0.08), Vector2(-0.42, -0.08)], -0.29, 0.29)
			_prism(surface, size, [Vector2(-0.48, -0.08), Vector2(0.45, -0.10), Vector2(0.48, 0.16), Vector2(0.19, 0.32), Vector2(-0.14, 0.09), Vector2(-0.42, 0.09)], -0.31, 0.31)
			_bar(surface, size, shapes, Vector3(0.19, 0.28, 0), Vector3(0.11, 0.46, 0), 0.067, 0.58)
			for z in [-0.38, 0.38]:
				shapes._box(surface, size, Vector3(0.17, -0.45, z), Vector3(0.48, 0.10, 0.21))
				_bar(surface, size, shapes, Vector3(0.40, -0.45, z), Vector3(0.467, -0.37, z), 0.079, 0.21)
				_bar(surface, size, shapes, Vector3(0.25, -0.09, z * 0.60), Vector3(0.30, -0.43, z), 0.075, 0.11)
		"toy_dirt_bike":
			for x in [-0.32, 0.31]:
				shapes._cylinder(surface, size, Vector3(x, -0.28, 0), Vector3(0.34, 0.44, 0.48), 8, false, true)
			_prism(surface, size, [Vector2(-0.28, -0.21), Vector2(0.10, -0.23), Vector2(0.24, 0.17), Vector2(0.02, 0.28), Vector2(-0.30, 0.12)], -0.25, 0.25)
			_bar(surface, size, shapes, Vector3(-0.45, 0.10, 0), Vector3(0.01, 0.22, 0), 0.081, 0.54)
			_bar(surface, size, shapes, Vector3(0.31, -0.28, 0), Vector3(0.17, 0.38, 0), 0.084, 0.27)
			shapes._box(surface, size, Vector3(0.17, 0.42, 0), Vector3(0.092, 0.13, 0.96))
			shapes._box(surface, size, Vector3(0.34, 0.02, 0), Vector3(0.29, 0.064, 0.51))
		"toy_cable_car":
			shapes._cylinder(surface, size, Vector3(0, -0.37, 0), Vector3(0.96, 0.26, 0.94), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.12, 0), Vector3(0.96, 0.16, 0.94), 8)
			for x in [-0.32, 0.32]:
				for z in [-0.32, 0.32]:
					shapes._box(surface, size, Vector3(x, -0.10, z), Vector3(0.12, 0.34, 0.12))
			_bar(surface, size, shapes, Vector3(-0.11, 0.20, 0), Vector3(0.10, 0.43, 0), 0.09, 0.18)
			shapes._box(surface, size, Vector3(0.10, 0.45, 0), Vector3(0.46, 0.10, 0.16))
		"toy_sailing_catamaran":
			for z in [-0.33, 0.33]:
				_prism(surface, size, [Vector2(-0.48, -0.28), Vector2(0.49, -0.21), Vector2(0.36, -0.45), Vector2(-0.42, -0.48)], z - 0.16, z + 0.16)
			for x in [-0.27, 0.25]:
				shapes._box(surface, size, Vector3(x, -0.25, 0), Vector3(0.10, 0.095, 0.90))
			shapes._box(surface, size, Vector3(-0.07, 0.105, 0), Vector3(0.037, 0.78, 0.069))
			_prism(surface, size, [Vector2(-0.04, -0.18), Vector2(0.43, -0.14), Vector2(-0.04, 0.46)], -0.034, 0.036)
			_prism(surface, size, [Vector2(-0.44, -0.19), Vector2(-0.10, -0.15), Vector2(-0.10, 0.25)], -0.055, 0.055)
		"toy_canoe":
			_canoe(surface, size)
			for x in [-0.20, 0.19]:
				shapes._box(surface, size, Vector3(x, 0.12, 0), Vector3(0.091, 0.16, 0.77))
		"toy_airboat":
			_prism(surface, size, [Vector2(-0.49, -0.43), Vector2(0.29, -0.43), Vector2(0.49, -0.24), Vector2(0.31, -0.13), Vector2(-0.49, -0.13)], -0.49, 0.49)
			shapes._box(surface, size, Vector3(0.13, -0.09, 0), Vector3(0.27, 0.11, 0.50))
			shapes._box(surface, size, Vector3(0.015, 0.07, 0), Vector3(0.072, 0.35, 0.43))
			_fan(surface, size, shapes, Vector3(-0.27, 0.21, 0), Vector3(0.18, 0.57, 0.91))
		"toy_hot_air_balloon":
			_balloon(surface, size, shapes, Vector3(0, 0.16, 0), Vector3(1.0, 0.68, 1.0))
			shapes._box(surface, size, Vector3(0, -0.405, 0), Vector3(0.40, 0.19, 0.38))
			for x in [-0.15, 0.15]:
				for z in [-0.14, 0.14]:
					_bar(surface, size, shapes, Vector3(x, -0.34, z), Vector3(x * 0.47, -0.12, z * 0.47), 0.047, 0.043)
		"toy_hovercraft":
			shapes._cylinder(surface, size, Vector3(0, -0.34, 0), Vector3(0.99, 0.32, 0.99), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.16, 0), Vector3(0.95, 0.14, 0.94), 8)
			_prism(surface, size, [Vector2(-0.06, -0.15), Vector2(0.32, -0.15), Vector2(0.25, 0.10), Vector2(0.01, 0.10)], -0.30, 0.30)
			for z in [-0.24, 0.24]:
				_fan(surface, size, shapes, Vector3(-0.24, 0.19, z), Vector3(0.18, 0.59, 0.43))
		"toy_airship":
			_balloon(surface, size, shapes, Vector3(0, 0.13, 0), Vector3(1.0, 0.74, 0.90))
			_prism(surface, size, [Vector2(-0.44, 0.27), Vector2(-0.41, 0.48), Vector2(-0.29, 0.43), Vector2(-0.21, 0.23)], -0.053, 0.053)
			shapes._box(surface, size, Vector3(-0.33, 0.10, 0), Vector3(0.19, 0.11, 0.98))
			_prism(surface, size, [Vector2(-0.17, -0.47), Vector2(0.16, -0.47), Vector2(0.23, -0.19), Vector2(-0.18, -0.19)], -0.19, 0.19)
		_:
			return false
	return true

static func _lorry(surface: SurfaceTool, size: Vector3, shapes: Script) -> void:
	_wheels(surface, size, shapes, [-0.33, 0.34], -0.34, 0.39, 0.31, 0.22)
	shapes._box(surface, size, Vector3(0, -0.23, 0), Vector3(0.98, 0.18, 0.65))
	_prism(surface, size, [Vector2(0.18, -0.23), Vector2(0.49, -0.23), Vector2(0.49, 0.12), Vector2(0.39, 0.31), Vector2(0.18, 0.31)], -0.43, 0.43)

static func _wheels(surface: SurfaceTool, size: Vector3, shapes: Script, axles: Array[float], y: float, z_offset: float, diameter: float, width: float) -> void:
	for x in axles:
		for side in [-1, 1]:
			shapes._cylinder(surface, size, Vector3(x, y, side * z_offset), Vector3(diameter, diameter, width), 6, false, true)

static func _tracks(surface: SurfaceTool, size: Vector3, x: float, z: float, length: float) -> void:
	var profile: Array[Vector2] = []
	for point in [Vector2(-0.50, -0.25), Vector2(-0.39, -0.47), Vector2(0.35, -0.47), Vector2(0.50, -0.24), Vector2(0.36, -0.12), Vector2(-0.40, -0.12)]:
		profile.append(Vector2(x + point.x * length, point.y))
	for side in [-1, 1]:
		_prism(surface, size, profile, side * z - 0.155, side * z + 0.155)

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, start: Vector3, end: Vector3, height: float, width: float) -> void:
	var span := end - start
	var rotation := Basis(Quaternion(Vector3.RIGHT, span.normalized()))
	shapes._append(surface, BoxMesh.new(), size, (start + end) * 0.5, Vector3(span.length(), height, width), rotation)

static func _prism(surface: SurfaceTool, size: Vector3, profile: Array[Vector2], z_min: float, z_max: float) -> void:
	# Extrude the outline with separate flat side and cap normals.
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	var points := profile.duplicate()
	if not Geometry2D.is_polygon_clockwise(points):
		points.reverse()
	for edge in points.size():
		var a: Vector2 = points[edge]
		var b: Vector2 = points[(edge + 1) % points.size()]
		_triangle(part, size, Vector3(a.x, a.y, z_min), Vector3(b.x, b.y, z_max), Vector3(a.x, a.y, z_max))
		_triangle(part, size, Vector3(a.x, a.y, z_min), Vector3(b.x, b.y, z_min), Vector3(b.x, b.y, z_max))
	var cap := Geometry2D.triangulate_polygon(points)
	for index in range(0, cap.size(), 3):
		var a: Vector2 = points[cap[index]]
		var b: Vector2 = points[cap[index + 1]]
		var c: Vector2 = points[cap[index + 2]]
		_triangle(part, size, Vector3(a.x, a.y, z_max), Vector3(c.x, c.y, z_max), Vector3(b.x, b.y, z_max))
		_triangle(part, size, Vector3(a.x, a.y, z_min), Vector3(b.x, b.y, z_min), Vector3(c.x, c.y, z_min))
	part.index()
	surface.append_from(part.commit(), 0, Transform3D.IDENTITY)

static func _triangle(surface: SurfaceTool, size: Vector3, a: Vector3, b: Vector3, c: Vector3) -> void:
	var normal := ((c - a) * size).cross((b - a) * size).normalized()
	surface.set_normal(normal)
	surface.add_vertex(a * size)
	surface.add_vertex(b * size)
	surface.add_vertex(c * size)

static func _spoked_wheel(surface: SurfaceTool, size: Vector3, shapes: Script, x: float) -> void:
	_fan_ring(surface, size, shapes, Vector3(x, -0.20, 0), Vector3(0.38, 0.59, 0.30), Basis(Vector3.RIGHT, PI / 2.0))
	shapes._box(surface, size, Vector3(x, -0.20, 0), Vector3(0.028, 0.51, 0.19))
	shapes._box(surface, size, Vector3(x, -0.20, 0), Vector3(0.33, 0.043, 0.19))

static func _fan(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, envelope: Vector3) -> void:
	_fan_ring(surface, size, shapes, center, envelope, Basis(Vector3.BACK, PI / 2.0))
	shapes._box(surface, size, center, envelope * Vector3(0.35, 0.75, 0.12))
	shapes._box(surface, size, center, envelope * Vector3(0.35, 0.12, 0.75))

static func _fan_ring(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, envelope: Vector3, rotation: Basis) -> void:
	var ring := TorusMesh.new()
	ring.rings = 8
	ring.ring_segments = 3
	ring.inner_radius = 0.39
	ring.outer_radius = 0.50
	shapes._append(surface, ring, size, center, (rotation.inverse() * envelope).abs(), rotation)

static func _balloon(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, envelope: Vector3) -> void:
	var balloon := SphereMesh.new()
	balloon.radial_segments = 8
	balloon.rings = 3
	shapes._append(surface, balloon, size, center, envelope)

static func _canoe(surface: SurfaceTool, size: Vector3) -> void:
	var hull := SurfaceTool.new()
	hull.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rim := PackedVector2Array([Vector2(0.50, 0), Vector2(0.31, -0.38), Vector2(0.02, -0.49), Vector2(-0.28, -0.41), Vector2(-0.50, 0), Vector2(-0.28, 0.41), Vector2(0.02, 0.49), Vector2(0.31, 0.38)])
	for index in rim.size():
		var p := rim[index]
		var q := rim[(index + 1) % rim.size()]
		var a := Vector3(p.x, 0.38 + abs(p.x) * 0.22, p.y)
		var b := Vector3(q.x, 0.38 + abs(q.x) * 0.22, q.y)
		var c := Vector3(q.x * 0.75, -0.49, q.y * 0.62)
		var d := Vector3(p.x * 0.75, -0.49, p.y * 0.62)
		var inner_a := Vector3(a.x * 0.94, a.y, a.z * 0.84)
		var inner_b := Vector3(b.x * 0.94, b.y, b.z * 0.84)
		var inner_c := Vector3(c.x * 0.86, -0.34, c.z * 0.79)
		var inner_d := Vector3(d.x * 0.86, -0.34, d.z * 0.79)
		_triangle(hull, size, a, b, d)
		_triangle(hull, size, b, c, d)
		_triangle(hull, size, a, inner_a, b)
		_triangle(hull, size, b, inner_a, inner_b)
		_triangle(hull, size, inner_a, inner_d, inner_b)
		_triangle(hull, size, inner_b, inner_d, inner_c)
		_triangle(hull, size, Vector3(0, -0.34, 0), inner_c, inner_d)
		_triangle(hull, size, Vector3(0, -0.49, 0), d, c)
	hull.index()
	surface.append_from(hull.commit(), 0, Transform3D.IDENTITY)
