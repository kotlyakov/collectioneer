extends RefCounted

const ITEMS := [
	{"type": "winter_runner_sled_model", "name": "Миниатюра санок на двух полозьях", "size_m": Vector3(0.13, 0.095, 0.225), "mass_kg": 0.11},
	{"type": "winter_snow_tube_model", "name": "Миниатюра тюбинга с ручками", "size_m": Vector3(0.16, 0.046, 0.16), "mass_kg": 0.068},
	{"type": "winter_snowball_maker", "name": "Щипцы-снежколеп", "size_m": Vector3(0.104, 0.073, 0.21), "mass_kg": 0.11},
	{"type": "winter_snow_brick_mold", "name": "Форма для снежного кирпича", "size_m": Vector3(0.21, 0.108, 0.12), "mass_kg": 0.13},
	{"type": "winter_cross_country_ski_model", "name": "Миниатюра беговой лыжи с креплением", "size_m": Vector3(0.043, 0.039, 0.255), "mass_kg": 0.06},
	{"type": "winter_ski_pole_model", "name": "Миниатюра лыжной палки с кольцом", "size_m": Vector3(0.041, 0.23, 0.043), "mass_kg": 0.031},
	{"type": "winter_alpine_binding_model", "name": "Модель горнолыжного крепления с пяткой", "size_m": Vector3(0.079, 0.045, 0.17), "mass_kg": 0.09},
	{"type": "winter_ski_goggles", "name": "Горнолыжная маска с ремешком", "size_m": Vector3(0.17, 0.084, 0.107), "mass_kg": 0.089},
	{"type": "winter_curling_broom_model", "name": "Миниатюра щётки для кёрлинга", "size_m": Vector3(0.104, 0.24, 0.045), "mass_kg": 0.039},
	{"type": "winter_windshield_brush", "name": "Автомобильная щётка со скребком для льда", "size_m": Vector3(0.235, 0.041, 0.071), "mass_kg": 0.101},
	{"type": "winter_roof_snow_rake_model", "name": "Миниатюра снежного скребка для крыши", "size_m": Vector3(0.13, 0.21, 0.055), "mass_kg": 0.072},
	{"type": "winter_snow_pusher_model", "name": "Миниатюра движка с П-образной ручкой", "size_m": Vector3(0.16, 0.18, 0.13), "mass_kg": 0.085},
	{"type": "winter_boot_dryer", "name": "Сушилка для обуви с двумя трубками", "size_m": Vector3(0.15, 0.18, 0.108), "mass_kg": 0.24},
	{"type": "winter_boot_drip_tray", "name": "Поддон для талого снега с рёбрами", "size_m": Vector3(0.25, 0.028, 0.146), "mass_kg": 0.17},
	{"type": "winter_ski_tuning_vise", "name": "Тиски для подготовки лыж", "size_m": Vector3(0.12, 0.135, 0.082), "mass_kg": 0.37},
	{"type": "winter_fishing_tipup_model", "name": "Модель зимней жерлицы с флажком", "size_m": Vector3(0.13, 0.20, 0.13), "mass_kg": 0.073},
	{"type": "winter_boot_ice_cleat", "name": "Съёмный ледоступ с четырьмя шипами", "size_m": Vector3(0.088, 0.027, 0.113), "mass_kg": 0.068},
	{"type": "winter_reusable_hand_warmer", "name": "Многоразовая грелка с пусковым диском", "size_m": Vector3(0.086, 0.015, 0.11), "mass_kg": 0.082},
	{"type": "winter_snowblower_model", "name": "Миниатюра шнекового снегоуборщика", "size_m": Vector3(0.161, 0.136, 0.158), "mass_kg": 0.136},
	{"type": "winter_ice_resurfacer_model", "name": "Миниатюра ледозаливочной машины", "size_m": Vector3(0.122, 0.112, 0.19), "mass_kg": 0.175},
	{"type": "winter_ice_auger_model", "name": "Миниатюра ручного ледобура", "size_m": Vector3(0.091, 0.235, 0.072), "mass_kg": 0.095},
	{"type": "winter_ice_shavings_skimmer", "name": "Шумовка для ледяной крошки в лунке", "size_m": Vector3(0.091, 0.027, 0.174), "mass_kg": 0.062},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"winter_runner_sled_model":
			for side in [-1, 1]:
				var x: float = side * 0.37
				_bar(surface, size, shapes, Vector3(x, -0.37, -0.25), Vector3(x, -0.37, 0.44), 0.07)
				_bar(surface, size, shapes, Vector3(x, -0.37, -0.25), Vector3(x, -0.16, -0.43), 0.07)
				_bar(surface, size, shapes, Vector3(x, -0.16, -0.43), Vector3(x, 0.06, -0.40), 0.07)
				for z in [-0.20, 0.23]:
					_bar(surface, size, shapes, Vector3(x, -0.35, z), Vector3(x, 0.25, z), 0.08)
			for i in 4:
				shapes._box(surface, size, Vector3((i - 1.5) * 0.205, 0.28, 0.09), Vector3(0.17, 0.16, 0.75))
		"winter_snow_tube_model":
			_rim(surface, size, shapes, Vector3(0, 0.02, 0), Vector3(1, 1.85, 1))
			shapes._cylinder(surface, size, Vector3(0, -0.27, 0), Vector3(0.66, 0.17, 0.66), 8)
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.34, 0.23, -0.15), Vector3(side * 0.38, 0.35, -0.10), 0.085)
				_bar(surface, size, shapes, Vector3(side * 0.38, 0.35, -0.10), Vector3(side * 0.38, 0.35, 0.10), 0.085)
				_bar(surface, size, shapes, Vector3(side * 0.38, 0.35, 0.10), Vector3(side * 0.34, 0.23, 0.15), 0.085)
		"winter_snowball_maker":
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.25, 0.47, 0.17), 6)
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.05, 0, 0), Vector3(side * 0.28, 0, 0.44), 0.12)
				_bar(surface, size, shapes, Vector3(side * 0.05, 0, 0), Vector3(side * 0.25, 0, -0.27), 0.13)
				var cup := SphereMesh.new()
				cup.radial_segments = 8
				cup.rings = 2
				cup.is_hemisphere = true
				shapes._append(surface, cup, size, Vector3(side * 0.25, 0, -0.31), Vector3(0.35, 0.38, 0.31), Basis(Vector3.BACK, side * PI / 2))
		"winter_snow_brick_mold":
			shapes._box(surface, size, Vector3(0, 0.25, 0), Vector3(0.97, 0.15, 0.93))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.421, -0.09, 0), Vector3(0.07, 0.57, 0.94), Basis(Vector3.BACK, side * 0.08))
				shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.09, side * 0.422), Vector3(0.79, 0.57, 0.09), Basis(Vector3.RIGHT, -side * 0.06))
			for x in [-0.28, 0, 0.28]:
				shapes._box(surface, size, Vector3(x, 0.36, 0), Vector3(0.076, 0.15, 0.70))
		"winter_cross_country_ski_model":
			shapes._box(surface, size, Vector3(0, -0.34, 0.05), Vector3(0.92, 0.15, 0.85))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.20, -0.40), Vector3(0.79, 0.078, 0.30), Basis(Vector3.RIGHT, 1.19))
			shapes._box(surface, size, Vector3(0, -0.15, 0.05), Vector3(0.72, 0.20, 0.32))
			shapes._box(surface, size, Vector3(0, 0.14, -0.052), Vector3(0.62, 0.39, 0.13))
		"winter_ski_pole_model":
			shapes._cylinder(surface, size, Vector3(0, -0.09, 0), Vector3(0.19, 0.75, 0.19), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.34, 0), Vector3(0.39, 0.26, 0.35), 6)
			_rim(surface, size, shapes, Vector3(0, -0.34, 0), Vector3(0.99, 0.30, 0.99))
			_bar(surface, size, shapes, Vector3(0, -0.34, 0), Vector3(0.42, -0.34, 0), 0.05)
			_bar(surface, size, shapes, Vector3(0, -0.34, 0), Vector3(-0.42, -0.34, 0), 0.05)
		"winter_alpine_binding_model":
			shapes._box(surface, size, Vector3(0, -0.35, 0), Vector3(0.92, 0.18, 0.98))
			shapes._box(surface, size, Vector3(0, 0.14, 0.28), Vector3(0.53, 0.62, 0.33))
			shapes._box(surface, size, Vector3(0, 0.22, -0.29), Vector3(0.72, 0.43, 0.26))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.35, 0.04, -0.22), Vector3(0.21, 0.36, 0.24))
		"winter_ski_goggles":
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.217, 0.13, -0.29), Vector3(0.43, 0.55, 0.22), Basis(Vector3.UP, side * 0.28) * Basis(Vector3.BACK, side * 0.14))
				_bar(surface, size, shapes, Vector3(side * 0.41, 0, -0.24), Vector3(side * 0.43, -0.08, 0.27), 0.06)
				_bar(surface, size, shapes, Vector3(side * 0.43, -0.08, 0.27), Vector3(side * 0.30, -0.11, 0.40), 0.06)
			shapes._box(surface, size, Vector3(0, 0.15, -0.28), Vector3(0.20, 0.35, 0.21))
			shapes._box(surface, size, Vector3(0, -0.11, 0.40), Vector3(0.63, 0.23, 0.08))
		"winter_curling_broom_model":
			_bar(surface, size, shapes, Vector3(-0.27, -0.27, 0), Vector3(0.26, 0.44, 0), 0.085)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.34, 0), Vector3(0.91, 0.16, 0.83), Basis(Vector3.BACK, 0.13))
			shapes._box(surface, size, Vector3(0, -0.44, 0.03), Vector3(0.79, 0.085, 0.83))
		"winter_windshield_brush":
			shapes._box(surface, size, Vector3(0, 0.13, 0), Vector3(0.89, 0.31, 0.25))
			shapes._box(surface, size, Vector3(-0.24, -0.05, -0.035), Vector3(0.44, 0.29, 0.71))
			for i in 6:
				shapes._box(surface, size, Vector3(-0.40 + i * 0.061, -0.32, 0), Vector3(0.026, 0.31, 0.68))
			shapes._box(surface, size, Vector3(0.403, 0.07, 0), Vector3(0.17, 0.25, 0.90))
		"winter_roof_snow_rake_model":
			_bar(surface, size, shapes, Vector3(0, -0.44, 0.22), Vector3(0, 0.33, -0.24), 0.09)
			shapes._box(surface, size, Vector3(0, 0.36, -0.22), Vector3(0.97, 0.22, 0.18))
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(0, 0.11, -0.11), Vector3(side * 0.34, 0.31, -0.21), 0.06)
		"winter_snow_pusher_model":
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.35, -0.10), Vector3(0.99, 0.09, 0.69), Basis(Vector3.RIGHT, 0.17))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.24, 0.17), Vector3(0.99, 0.18, 0.19), Basis(Vector3.RIGHT, -0.36))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.45, -0.26, 0), Vector3(0.07, 0.20, 0.62))
				_bar(surface, size, shapes, Vector3(side * 0.32, -0.15, 0.22), Vector3(side * 0.32, 0.42, 0.37), 0.07)
			_bar(surface, size, shapes, Vector3(-0.32, 0.42, 0.37), Vector3(0.32, 0.42, 0.37), 0.07)
		"winter_boot_dryer":
			shapes._box(surface, size, Vector3(0, -0.36, 0), Vector3(0.97, 0.25, 0.89))
			shapes._box(surface, size, Vector3(0.23, -0.20, 0.21), Vector3(0.18, 0.11, 0.23))
			for side in [-1, 1]:
				_bar(surface, size, shapes, Vector3(side * 0.24, -0.24, -0.18), Vector3(side * 0.24, 0.25, -0.18), 0.14)
				_bar(surface, size, shapes, Vector3(side * 0.24, 0.25, -0.18), Vector3(side * 0.24, 0.40, 0.16), 0.14)
		"winter_boot_drip_tray":
			shapes._box(surface, size, Vector3(0, -0.36, 0), Vector3(0.98, 0.24, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.46, 0.035, 0), Vector3(0.07, 0.59, 0.98))
				shapes._box(surface, size, Vector3(0, 0.035, side * 0.46), Vector3(0.86, 0.59, 0.07))
			for i in 5:
				shapes._box(surface, size, Vector3(0, -0.16, (i - 2) * 0.15), Vector3(0.77, 0.19, 0.045))
		"winter_ski_tuning_vise":
			shapes._box(surface, size, Vector3(0, 0.08, 0), Vector3(0.92, 0.19, 0.64))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.36, 0.28, 0), Vector3(0.19, 0.37, 0.78))
			shapes._box(surface, size, Vector3(-0.36, -0.16, 0), Vector3(0.18, 0.46, 0.72))
			shapes._box(surface, size, Vector3(-0.19, -0.36, 0), Vector3(0.53, 0.15, 0.66))
			shapes._cylinder(surface, size, Vector3(0.05, -0.19, 0), Vector3(0.12, 0.52, 0.16), 6)
			shapes._cylinder(surface, size, Vector3(0.05, -0.40, 0), Vector3(0.09, 0.11, 0.83), 6, false, true)
		"winter_fishing_tipup_model":
			shapes._cylinder(surface, size, Vector3(0, -0.41, 0), Vector3(0.95, 0.13, 0.95), 10)
			_bar(surface, size, shapes, Vector3(-0.11, -0.35, 0), Vector3(-0.11, 0.42, 0), 0.07)
			shapes._cylinder(surface, size, Vector3(0.10, -0.17, 0.07), Vector3(0.38, 0.27, 0.26), 8, false, true)
			shapes._box(surface, size, Vector3(0.085, 0.35, 0), Vector3(0.37, 0.22, 0.07))
		"winter_boot_ice_cleat":
			_rim(surface, size, shapes, Vector3(0, 0.15, 0), Vector3(0.97, 1, 0.97))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0, -0.03, side * 0.21), Vector3(0.79, 0.23, 0.17))
				for end in [-1, 1]:
					shapes._cone(surface, size, Vector3(end * 0.28, -0.28, side * 0.21), Vector3(0.16, 0.39, 0.18), false, true)
		"winter_reusable_hand_warmer":
			var pad := SphereMesh.new()
			pad.radial_segments = 8
			pad.rings = 2
			shapes._append(surface, pad, size, Vector3(0, -0.09, 0), Vector3(0.99, 0.77, 0.99))
			shapes._cylinder(surface, size, Vector3(0.11, 0.34, -0.17), Vector3(0.30, 0.20, 0.29), 8)
			shapes._box(surface, size, Vector3(0, -0.05, -0.43), Vector3(0.17, 0.25, 0.13))
		"winter_snowblower_model":
			shapes._box(surface, size, Vector3(0, -0.08, -0.31), Vector3(0.98, 0.51, 0.32))
			shapes._cylinder(surface, size, Vector3(0, -0.12, -0.43), Vector3(0.81, 0.34, 0.13), 8, true)
			shapes._box(surface, size, Vector3(0, -0.04, 0.01), Vector3(0.57, 0.48, 0.48))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.34, -0.28, 0.14), Vector3(0.23, 0.39, 0.35), 8, true)
				_bar(surface, size, shapes, Vector3(side * 0.19, 0.13, 0.18), Vector3(side * 0.28, 0.42, 0.43), 0.075)
			_bar(surface, size, shapes, Vector3(-0.28, 0.42, 0.43), Vector3(0.28, 0.42, 0.43), 0.075)
			shapes._box(surface, size, Vector3(0, 0.31, -0.23), Vector3(0.24, 0.33, 0.14))
		"winter_ice_resurfacer_model":
			shapes._box(surface, size, Vector3(0, -0.11, 0), Vector3(0.83, 0.46, 0.90))
			shapes._box(surface, size, Vector3(0, 0.18, -0.20), Vector3(0.74, 0.55, 0.45))
			shapes._box(surface, size, Vector3(0, 0.25, 0.22), Vector3(0.57, 0.25, 0.36))
			shapes._box(surface, size, Vector3(0, -0.34, 0.33), Vector3(0.96, 0.17, 0.30))
			for side in [-1, 1]:
				for z in [-0.23, 0.22]:
					shapes._cylinder(surface, size, Vector3(side * 0.37, -0.31, z), Vector3(0.24, 0.33, 0.25), 6, true)
		"winter_ice_auger_model":
			shapes._cylinder(surface, size, Vector3(0, -0.12, 0), Vector3(0.12, 0.67, 0.14), 6)
			for i in 10:
				var turn := Basis(Vector3.UP, i * TAU / 5.0)
				var center := Vector3(0, -0.40 + i * 0.047, 0) + turn * Vector3(0.20, 0, 0)
				shapes._append(surface, BoxMesh.new(), size, center, Vector3(0.42, 0.028, 0.25), turn * Basis(Vector3.RIGHT, 0.25))
			_bar(surface, size, shapes, Vector3(0, 0.21, 0), Vector3(-0.30, 0.30, 0), 0.072)
			_bar(surface, size, shapes, Vector3(-0.30, 0.30, 0), Vector3(-0.30, 0.44, 0), 0.105)
			_bar(surface, size, shapes, Vector3(-0.30, 0.44, 0), Vector3(0.03, 0.44, 0), 0.072)
		"winter_ice_shavings_skimmer":
			_rim(surface, size, shapes, Vector3(0, 0.02, -0.22), Vector3(0.98, 1.31, 0.56))
			for i in 3:
				shapes._box(surface, size, Vector3((i - 1) * 0.18, 0.04, -0.22), Vector3(0.055, 0.22, 0.40))
			shapes._box(surface, size, Vector3(0, 0.08, 0.25), Vector3(0.14, 0.27, 0.45))
			shapes._box(surface, size, Vector3(0, 0.10, 0.41), Vector3(0.25, 0.49, 0.17))
		_:
			return false
	return true

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector3, to: Vector3, width: float) -> void:
	var direction := to - from
	var basis := Basis(Quaternion(Vector3.UP, direction.normalized()))
	shapes._append(surface, BoxMesh.new(), size, (from + to) * 0.5, Vector3(width, direction.length(), width), basis)

static func _rim(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var ring := TorusMesh.new()
	ring.inner_radius = 0.33
	ring.outer_radius = 0.5
	ring.rings = 10
	ring.ring_segments = 4
	shapes._append(surface, ring, size, center, scale)
