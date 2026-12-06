extends RefCounted

const ITEMS := [
	{"type": "seaside_rescue_buoy", "name": "Спасательный буй с прорезными ручками", "size_m": Vector3(0.17, 0.052, 0.075), "mass_kg": 0.094},
	{"type": "folded_beach_parasol", "name": "Сложенный пляжный зонт", "size_m": Vector3(0.064, 0.28, 0.062), "mass_kg": 0.15},
	{"type": "beach_deckchair_model", "name": "Миниатюра пляжного шезлонга", "size_m": Vector3(0.095, 0.108, 0.168), "mass_kg": 0.081},
	{"type": "sandcastle_turret_mold", "name": "Песочная формочка для башенки", "size_m": Vector3(0.083, 0.069, 0.082), "mass_kg": 0.036},
	{"type": "seaside_windscreen_model", "name": "Миниатюра пляжной ширмы от ветра", "size_m": Vector3(0.19, 0.096, 0.082), "mass_kg": 0.071},
	{"type": "bodyboard_leash_model", "name": "Миниатюра бодиборда с лишем", "size_m": Vector3(0.107, 0.036, 0.19), "mass_kg": 0.063},
	{"type": "swim_kickboard", "name": "Доска для тренировки плавания", "size_m": Vector3(0.175, 0.026, 0.23), "mass_kg": 0.10},
	{"type": "dive_mask_single_lens", "name": "Маска для ныряния с широкой линзой", "size_m": Vector3(0.15, 0.079, 0.075), "mass_kg": 0.115},
	{"type": "kayak_double_paddle", "name": "Двухлопастное весло для байдарки", "size_m": Vector3(0.29, 0.034, 0.078), "mass_kg": 0.093},
	{"type": "dinghy_grapnel_anchor", "name": "Складной якорь-кошка", "size_m": Vector3(0.114, 0.145, 0.102), "mass_kg": 0.25},
	{"type": "boat_side_fender", "name": "Бортовой кранец с петлями", "size_m": Vector3(0.063, 0.17, 0.063), "mass_kg": 0.089},
	{"type": "dock_horn_cleat", "name": "Двурогая швартовочная утка", "size_m": Vector3(0.123, 0.056, 0.047), "mass_kg": 0.17},
	{"type": "dinghy_hand_bailer", "name": "Черпак для осушения лодки", "size_m": Vector3(0.111, 0.135, 0.16), "mass_kg": 0.10},
	{"type": "outboard_propeller", "name": "Трёхлопастной гребной винт", "size_m": Vector3(0.13, 0.05, 0.13), "mass_kg": 0.23},
	{"type": "marine_oarlock", "name": "Уключина для весла", "size_m": Vector3(0.086, 0.114, 0.044), "mass_kg": 0.087},
	{"type": "roller_trailer_winch", "name": "Ручная лебёдка лодочного прицепа", "size_m": Vector3(0.17, 0.128, 0.1), "mass_kg": 0.22},
	{"type": "outboard_motor_model", "name": "Миниатюра подвесного лодочного мотора", "size_m": Vector3(0.089, 0.21, 0.125), "mass_kg": 0.19},
	{"type": "fish_spinning_reel_model", "name": "Безынерционная рыболовная катушка", "size_m": Vector3(0.117, 0.091, 0.089), "mass_kg": 0.13},
	{"type": "striped_bobber_antenna", "name": "Рыболовный поплавок с антенной", "size_m": Vector3(0.039, 0.128, 0.039), "mass_kg": 0.017},
	{"type": "coastal_crab_pot_model", "name": "Миниатюра ловушки для крабов", "size_m": Vector3(0.126, 0.083, 0.126), "mass_kg": 0.066},
	{"type": "diver_down_signal_float", "name": "Плавучий флаг водолаза с диагональной полосой", "size_m": Vector3(0.135, 0.17, 0.101), "mass_kg": 0.076},
	{"type": "drybag_rolltop", "name": "Гермомешок со скрученной застёжкой", "size_m": Vector3(0.135, 0.165, 0.095), "mass_kg": 0.091},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"seaside_rescue_buoy":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.73, 0.82, 0.55), 7, true)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.32, 0, 0), Vector3(0.31, 0.80, 0.21))
				for z in [-0.38, 0.38]:
					shapes._box(surface, size, Vector3(side * 0.29, 0, z), Vector3(0.37, 0.42, 0.13))
				shapes._box(surface, size, Vector3(side * 0.43, 0, 0), Vector3(0.11, 0.37, 0.75))
		"folded_beach_parasol":
			shapes._cylinder(surface, size, Vector3(0, -0.02, 0), Vector3(0.14, 0.92, 0.14), 6)
			shapes._cone(surface, size, Vector3(0, 0.16, 0), Vector3(0.93, 0.60, 0.94))
			shapes._cylinder(surface, size, Vector3(0, 0.04, 0), Vector3(0.73, 0.082, 0.74), 8)
			shapes._cone(surface, size, Vector3(0, -0.448, 0), Vector3(0.21, 0.08, 0.21), false, true)
		"beach_deckchair_model":
			for x in [-0.40, 0.40]:
				_beam(surface, shapes, size, Vector3(x, -0.43, -0.27), Vector3(x, 0.43, 0.39), 0.065)
				_beam(surface, shapes, size, Vector3(x, -0.43, 0.30), Vector3(x, -0.04, -0.41), 0.065)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.15, 0.18), Vector3(0.79, 0.59, 0.055), Basis(Vector3.RIGHT, 0.62))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.094, -0.18), Vector3(0.79, 0.08, 0.44), Basis(Vector3.RIGHT, 0.24))
		"sandcastle_turret_mold":
			shapes._cylinder(surface, size, Vector3(0, -0.09, 0), Vector3(0.92, 0.71, 0.92), 8)
			for corner in [Vector3(0.25, 0.36, 0.25), Vector3(-0.25, 0.36, 0.25), Vector3(-0.25, 0.36, -0.25), Vector3(0.25, 0.36, -0.25)]:
				shapes._box(surface, size, corner, Vector3(0.23, 0.26, 0.23))
		"seaside_windscreen_model":
			for x in [-0.45, 0, 0.45]:
				var z := 0.31 if x == 0 else -0.34
				shapes._cylinder(surface, size, Vector3(x, 0, z), Vector3(0.07, 0.96, 0.13), 5)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.22, 0.085, -0.015), Vector3(0.47, 0.68, 0.051), side * 0.58)
		"bodyboard_leash_model":
			shapes._cylinder(surface, size, Vector3(0, -0.16, -0.015), Vector3(0.99, 0.54, 0.97), 10)
			_loop(surface, shapes, size, Vector3(0.26, 0.24, 0.28), Vector3(0.42, 0.36, 0.37))
			shapes._box(surface, size, Vector3(0.35, 0.18, 0.05), Vector3(0.07, 0.29, 0.27))
		"swim_kickboard":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.98, 0.63, 0.95), 7)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.23, 0.34, -0.11), Vector3(0.16, 0.18, 0.44), side * 0.16)
			shapes._box(surface, size, Vector3(0, 0.35, 0.21), Vector3(0.68, 0.16, 0.12))
		"dive_mask_single_lens":
			shapes._box(surface, size, Vector3(0, 0.03, -0.10), Vector3(0.92, 0.69, 0.55))
			shapes._box(surface, size, Vector3(0, 0.09, -0.40), Vector3(0.76, 0.45, 0.14))
			shapes._cone(surface, size, Vector3(0, -0.26, -0.02), Vector3(0.27, 0.35, 0.45), false, true)
			_loop(surface, shapes, size, Vector3(0, 0.10, 0.14), Vector3(0.94, 0.25, 0.70))
		"kayak_double_paddle":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.75, 0.21, 0.105), 6, true)
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.36, 0, 0), Vector3(0.26, 0.28, 0.69), Basis(Vector3.RIGHT, side * 0.27))
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.31, 0.31, 0.16), 6, true)
		"dinghy_grapnel_anchor":
			shapes._cylinder(surface, size, Vector3(0, 0.015, 0), Vector3(0.14, 0.70, 0.14), 6)
			_loop(surface, shapes, size, Vector3(0, 0.39, 0), Vector3(0.29, 0.21, 0.14), true)
			for point in [Vector3(0.34, -0.04, 0), Vector3(-0.34, -0.04, 0), Vector3(0, -0.04, 0.34), Vector3(0, -0.04, -0.34)]:
				_beam(surface, shapes, size, Vector3.ZERO + Vector3.DOWN * 0.38, point, 0.105)
				shapes._cone(surface, size, point, Vector3(0.18, 0.23, 0.18))
		"boat_side_fender":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.91, 0.60, 0.91), 9)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(0, side * 0.30, 0), Vector3(0.75, 0.13, 0.75), 8)
				_loop(surface, shapes, size, Vector3(0, side * 0.415, 0), Vector3(0.40, 0.16, 0.28), true)
		"dock_horn_cleat":
			shapes._box(surface, size, Vector3(0, -0.34, 0), Vector3(0.62, 0.27, 0.93))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.14, -0.02, 0), Vector3(0.12, 0.49, 0.67))
			shapes._cylinder(surface, size, Vector3(0, 0.25, 0), Vector3(0.98, 0.33, 0.34), 7, true)
		"dinghy_hand_bailer":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.92, 0.20, 0.94))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.40, -0.10, 0.00), Vector3(0.11, 0.56, 0.91), Basis(Vector3.RIGHT, 0.18))
			shapes._box(surface, size, Vector3(0, -0.11, 0.39), Vector3(0.81, 0.58, 0.12))
			shapes._box(surface, size, Vector3(0, 0.40, 0.24), Vector3(0.23, 0.17, 0.46))
			shapes._box(surface, size, Vector3(0, 0.25, 0.38), Vector3(0.19, 0.34, 0.10))
		"outboard_propeller":
			_propeller(surface, shapes, size, Vector3.ZERO, 1.0)
		"marine_oarlock":
			shapes._cylinder(surface, size, Vector3(0, -0.23, 0), Vector3(0.22, 0.52, 0.45), 6)
			for side in [-1, 1]:
				_beam(surface, shapes, size, Vector3(0, -0.01, 0), Vector3(side * 0.33, 0.18, 0), 0.18)
				_beam(surface, shapes, size, Vector3(side * 0.33, 0.18, 0), Vector3(side * 0.31, 0.43, 0), 0.17)
		"roller_trailer_winch":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.94, 0.19, 0.96))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.27, -0.15, 0), Vector3(0.12, 0.57, 0.60))
			shapes._cylinder(surface, size, Vector3(0, 0.07, 0), Vector3(0.59, 0.53, 0.68), 8, true)
			shapes._box(surface, size, Vector3(0.38, 0.235, 0), Vector3(0.086, 0.42, 0.10))
			shapes._cylinder(surface, size, Vector3(0.42, 0.43, 0), Vector3(0.13, 0.105, 0.11), 6, true)
		"outboard_motor_model":
			shapes._box(surface, size, Vector3(0, 0.27, -0.04), Vector3(0.89, 0.42, 0.72))
			shapes._box(surface, size, Vector3(0, -0.12, -0.09), Vector3(0.37, 0.41, 0.30))
			shapes._box(surface, size, Vector3(0, -0.37, -0.15), Vector3(0.30, 0.21, 0.42))
			shapes._cylinder(surface, size, Vector3(0, -0.34, -0.39), Vector3(0.60, 0.27, 0.17), 6, false, true)
			shapes._box(surface, size, Vector3(0, 0.10, 0.29), Vector3(0.20, 0.11, 0.38))
		"fish_spinning_reel_model":
			shapes._cylinder(surface, size, Vector3(-0.15, 0.02, 0), Vector3(0.37, 0.72, 0.81), 8, true)
			shapes._cylinder(surface, size, Vector3(-0.32, 0.02, 0), Vector3(0.09, 0.88, 0.97), 8, true)
			shapes._box(surface, size, Vector3(0.16, -0.07, 0), Vector3(0.37, 0.47, 0.43))
			shapes._box(surface, size, Vector3(0.20, 0.21, 0), Vector3(0.18, 0.55, 0.15))
			shapes._box(surface, size, Vector3(0.20, 0.44, 0), Vector3(0.51, 0.10, 0.22))
			_loop(surface, shapes, size, Vector3(-0.18, 0.03, 0), Vector3(0.46, 0.80, 0.86), true)
		"striped_bobber_antenna":
			shapes._cone(surface, size, Vector3(0, -0.11, 0), Vector3(1, 0.43, 1), false, true)
			shapes._cone(surface, size, Vector3(0, 0.095, 0), Vector3(0.99, 0.25, 0.99))
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.17, 0.38, 0.17), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.34, 0), Vector3(0.13, 0.25, 0.13), 6)
		"coastal_crab_pot_model":
			_loop(surface, shapes, size, Vector3(0, -0.32, 0), Vector3(0.95, 0.23, 0.95))
			_loop(surface, shapes, size, Vector3(0, 0.29, 0), Vector3(0.74, 0.24, 0.74))
			for step in 6:
				var angle := step * TAU / 6.0
				var radial := Vector3(cos(angle), 0, sin(angle))
				_beam(surface, shapes, size, radial * 0.43 + Vector3.DOWN * 0.33, radial * 0.32 + Vector3.UP * 0.30, 0.055)
			_loop(surface, shapes, size, Vector3(0, 0.06, 0), Vector3(0.48, 0.26, 0.48))
		"diver_down_signal_float":
			shapes._cylinder(surface, size, Vector3(0, -0.37, 0), Vector3(0.99, 0.23, 0.97), 10)
			shapes._cylinder(surface, size, Vector3(-0.19, -0.06, 0), Vector3(0.049, 0.81, 0.054), 6)
			shapes._box(surface, size, Vector3(0.105, 0.196, 0), Vector3(0.58, 0.30, 0.05))
			_beam(surface, shapes, size, Vector3(-0.15, 0.322, 0.026), Vector3(0.36, 0.068, 0.026), 0.036)
		"drybag_rolltop":
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.92, 0.67, 0.90), 8)
			shapes._box(surface, size, Vector3(0, 0.23, 0), Vector3(0.79, 0.22, 0.41))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.32, 0.41, 0), Vector3(0.12, 0.15, 0.13))
			shapes._box(surface, size, Vector3(0, 0.445, 0), Vector3(0.69, 0.10, 0.12))
		_:
			return false
	return true

static func _beam(surface: SurfaceTool, shapes: Script, size: Vector3, from: Vector3, to: Vector3, width: float) -> void:
	var direction := to - from
	var north := direction.normalized()
	var east := north.cross(Vector3.FORWARD).normalized()
	var back := east.cross(north)
	shapes._append(surface, BoxMesh.new(), size, (from + to) / 2.0,
		Vector3(width, direction.length(), width), Basis(east, north, back))

static func _loop(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, vertical := false) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.32
	mesh.outer_radius = 0.5
	mesh.rings = 7
	mesh.ring_segments = 4
	if vertical:
		shapes._append(surface, mesh, size, center, Vector3(scale.x, scale.z, scale.y), Basis(Vector3.RIGHT, PI / 2.0))
	else:
		shapes._append(surface, mesh, size, center, scale)

static func _propeller(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: float) -> void:
	shapes._cylinder(surface, size, center, Vector3(0.23, 0.95, 0.23) * scale, 7)
	for blade in 3:
		var angle := blade * TAU / 3.0
		var point := Vector3(cos(angle), 0, sin(angle)) * 0.28 * scale
		shapes._box(surface, size, center + point, Vector3(0.34, 0.34, 0.20) * scale, -angle + 0.23)
