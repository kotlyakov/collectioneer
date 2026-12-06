extends RefCounted

const ITEMS := [
	{"type": "weaving_loom", "name": "Ручной ткацкий станок", "size_m": Vector3(0.23, 0.18, 0.07), "mass_kg": 0.19},
	{"type": "drop_spindle", "name": "Веретено с пряслицем", "size_m": Vector3(0.078, 0.22, 0.077), "mass_kg": 0.047},
	{"type": "tomato_pincushion", "name": "Игольница-помидор", "size_m": Vector3(0.08, 0.072, 0.077), "mass_kg": 0.029},
	{"type": "embroidery_hoop", "name": "Пяльцы с винтовым зажимом", "size_m": Vector3(0.15, 0.16, 0.026), "mass_kg": 0.043},
	{"type": "seam_ripper", "name": "Распарыватель швов", "size_m": Vector3(0.033, 0.13, 0.024), "mass_kg": 0.023},
	{"type": "knitting_needle_gauge", "name": "Калибр вязальных спиц", "size_m": Vector3(0.085, 0.12, 0.016), "mass_kg": 0.021},
	{"type": "jewelry_beading_layout_tray", "name": "Раскладочный лоток для сборки бус", "size_m": Vector3(0.226, 0.044, 0.171), "mass_kg": 0.09},
	{"type": "open_ink_pad", "name": "Открытая штемпельная подушка", "size_m": Vector3(0.109, 0.021, 0.128), "mass_kg": 0.058},
	{"type": "paper_scoring_board", "name": "Доска для биговки бумаги", "size_m": Vector3(0.29, 0.023, 0.26), "mass_kg": 0.32},
	{"type": "paper_guillotine_trimmer", "name": "Сабельный резак для бумаги", "size_m": Vector3(0.25, 0.16, 0.29), "mass_kg": 0.69},
	{"type": "lucet_fork", "name": "Вилка для плетения шнура", "size_m": Vector3(0.083, 0.145, 0.027), "mass_kg": 0.039},
	{"type": "darning_mushroom", "name": "Грибок для штопки", "size_m": Vector3(0.076, 0.11, 0.077), "mass_kg": 0.054},
	{"type": "knitting_dolly", "name": "Куколка для кругового вязания", "size_m": Vector3(0.047, 0.101, 0.047), "mass_kg": 0.038},
	{"type": "sock_blocker", "name": "Форма для сушки носка", "size_m": Vector3(0.141, 0.22, 0.014), "mass_kg": 0.053},
	{"type": "yarn_swift_model", "name": "Миниатюра зонта для пряжи", "size_m": Vector3(0.159, 0.175, 0.152), "mass_kg": 0.09},
	{"type": "pom_pom_maker", "name": "Устройство для намотки помпонов", "size_m": Vector3(0.115, 0.093, 0.029), "mass_kg": 0.029},
	{"type": "pottery_turntable", "name": "Поворотный столик для лепки", "size_m": Vector3(0.19, 0.075, 0.19), "mass_kg": 0.66},
	{"type": "sponge_on_handle", "name": "Губка на ручке для лепки", "size_m": Vector3(0.055, 0.18, 0.037), "mass_kg": 0.027},
	{"type": "clay_texture_comb", "name": "Фактурный гребень для глины", "size_m": Vector3(0.102, 0.086, 0.014), "mass_kg": 0.028},
	{"type": "binder_clip_press", "name": "Мини-пресс для книжного переплёта", "size_m": Vector3(0.147, 0.18, 0.055), "mass_kg": 0.18},
	{"type": "screen_print_frame", "name": "Рама для трафаретной печати", "size_m": Vector3(0.29, 0.23, 0.035), "mass_kg": 0.27},
	{"type": "clay_extruder", "name": "Ручной экструдер для глины", "size_m": Vector3(0.071, 0.192, 0.053), "mass_kg": 0.23},
	{"type": "wire_clay_cutter", "name": "Струна с ручками для резки глины", "size_m": Vector3(0.22, 0.045, 0.034), "mass_kg": 0.051},
	{"type": "loop_sculpture_tool", "name": "Петлевая стека", "size_m": Vector3(0.052, 0.165, 0.029), "mass_kg": 0.031},
	{"type": "pottery_rib", "name": "Скребок-почка для гончарного круга", "size_m": Vector3(0.122, 0.073, 0.018), "mass_kg": 0.032},
	{"type": "ceramic_kiln_model", "name": "Миниатюра муфельной печи", "size_m": Vector3(0.23, 0.21, 0.20), "mass_kg": 0.71},
	{"type": "adjustable_clay_caliper", "name": "Гончарный кронциркуль", "size_m": Vector3(0.145, 0.22, 0.028), "mass_kg": 0.089},
	{"type": "texture_stamp", "name": "Штамп с крестовым рельефом для глины", "size_m": Vector3(0.075, 0.085, 0.077), "mass_kg": 0.054},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	var sphere := SphereMesh.new()
	sphere.radial_segments = 8
	sphere.rings = 4
	match type:
		"weaving_loom":
			shapes._box(surface, size, Vector3(-0.43, 0, 0), Vector3(0.14, 1, 0.62))
			shapes._box(surface, size, Vector3(0.43, 0, 0), Vector3(0.14, 1, 0.62))
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.95, 0.18, 0.67))
			shapes._box(surface, size, Vector3(0, 0.39, 0), Vector3(0.95, 0.19, 0.61))
			for x in [-0.27, -0.16, -0.05, 0.06, 0.17, 0.28]:
				shapes._box(surface, size, Vector3(x, 0, 0), Vector3(0.025, 0.75, 0.19))
			shapes._box(surface, size, Vector3(0, -0.17, 0.23), Vector3(0.72, 0.19, 0.24))
		"drop_spindle":
			shapes._cylinder(surface, size, Vector3(0, -0.03, 0), Vector3(0.16, 0.84, 0.16), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.29, 0), Vector3(1, 0.13, 1), 10)
			shapes._cone(surface, size, Vector3(0, 0.45, 0), Vector3(0.16, 0.1, 0.16))
			shapes._cylinder(surface, size, Vector3(0, 0.35, 0), Vector3(0.31, 0.1, 0.31), 8)
		"tomato_pincushion":
			shapes._append(surface, sphere, size, Vector3(0, -0.11, 0), Vector3(0.96, 0.64, 1))
			shapes._cone(surface, size, Vector3(0, 0.25, 0), Vector3(0.57, 0.15, 0.57))
			shapes._cylinder(surface, size, Vector3(0, 0.32, 0), Vector3(0.14, 0.28, 0.14), 5)
			shapes._cylinder(surface, size, Vector3(-0.22, 0.25, 0.19), Vector3(0.03, 0.38, 0.03), 5)
			shapes._append(surface, sphere, size, Vector3(-0.22, 0.46, 0.19), Vector3(0.13, 0.08, 0.13))
		"embroidery_hoop":
			_upright_ring(surface, size, shapes, Vector3(0, -0.055, 0), Vector3(1, 0.78, 0.62))
			shapes._box(surface, size, Vector3(-0.1, 0.42, 0), Vector3(0.1, 0.16, 0.7))
			shapes._box(surface, size, Vector3(0.1, 0.42, 0), Vector3(0.1, 0.16, 0.7))
			shapes._cylinder(surface, size, Vector3(0, 0.45, 0), Vector3(0.32, 0.08, 0.51), 6, true)
		"seam_ripper":
			shapes._cylinder(surface, size, Vector3(0, -0.24, 0), Vector3(0.89, 0.49, 0.93), 8)
			shapes._cone(surface, size, Vector3(0, 0.06, 0), Vector3(0.89, 0.12, 0.93))
			shapes._box(surface, size, Vector3(0, 0.19, 0), Vector3(0.27, 0.2, 0.33))
			shapes._box(surface, size, Vector3(-0.15, 0.33, 0), Vector3(0.17, 0.34, 0.23))
			shapes._box(surface, size, Vector3(0.17, 0.27, 0), Vector3(0.18, 0.22, 0.23))
			shapes._append(surface, sphere, size, Vector3(0.18, 0.39, 0), Vector3(0.23, 0.12, 0.34))
		"knitting_needle_gauge":
			shapes._box(surface, size, Vector3(-0.44, 0, 0), Vector3(0.12, 1, 1))
			shapes._box(surface, size, Vector3(0.44, 0, 0), Vector3(0.12, 1, 1))
			shapes._box(surface, size, Vector3(0, 0.44, 0), Vector3(0.8, 0.12, 1))
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.8, 0.12, 1))
			_upright_ring(surface, size, shapes, Vector3(-0.21, 0.19, 0), Vector3(0.34, 0.26, 0.88))
			_upright_ring(surface, size, shapes, Vector3(0.17, 0.14, 0), Vector3(0.4, 0.31, 0.89))
			_upright_ring(surface, size, shapes, Vector3(0, -0.22, 0), Vector3(0.55, 0.34, 0.92))
		"jewelry_beading_layout_tray":
			shapes._box(surface, size, Vector3(0, -0.32, 0), Vector3(0.99, 0.31, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.47, 0.05, 0), Vector3(0.055, 0.61, 0.98))
			for edge in [-0.46, 0.46]:
				shapes._box(surface, size, Vector3(0, 0.05, edge), Vector3(0.89, 0.61, 0.057))
			for channel in [0.20, 0.31]:
				for index in 5:
					var angle := PI * index / 4.0
					var rail := Vector3(cos(angle) * channel, 0.04, 0.08 + sin(angle) * channel)
					shapes._box(surface, size, rail, Vector3(0.19, 0.44, 0.030), PI / 2.0 - angle)
			shapes._box(surface, size, Vector3(0, 0.04, -0.18), Vector3(0.89, 0.54, 0.034))
			for x in [-0.22, 0.04, 0.26]:
				shapes._box(surface, size, Vector3(x, 0.04, -0.32), Vector3(0.034, 0.54, 0.28))
		"open_ink_pad":
			shapes._box(surface, size, Vector3(0, -0.26, -0.24), Vector3(1, 0.44, 0.5))
			shapes._box(surface, size, Vector3(0, 0.02, -0.24), Vector3(0.86, 0.34, 0.4))
			shapes._box(surface, size, Vector3(0, -0.32, 0.27), Vector3(1, 0.29, 0.46))
			shapes._box(surface, size, Vector3(0, -0.17, 0), Vector3(0.45, 0.29, 0.08))
			shapes._box(surface, size, Vector3(0, -0.09, 0.45), Vector3(0.9, 0.19, 0.09))
		"paper_scoring_board":
			shapes._box(surface, size, Vector3(0, -0.29, 0), Vector3(1, 0.4, 1))
			shapes._box(surface, size, Vector3(0, 0.01, -0.43), Vector3(1, 0.45, 0.14))
			for index in range(12):
				shapes._box(surface, size, Vector3(-0.45 + index * 0.075, -0.04, 0.06), Vector3(0.027, 0.13, 0.81))
			shapes._box(surface, size, Vector3(0.45, 0.14, 0.15), Vector3(0.07, 0.43, 0.53))
		"paper_guillotine_trimmer":
			shapes._box(surface, size, Vector3(-0.075, -0.38, 0), Vector3(0.85, 0.2, 1))
			shapes._box(surface, size, Vector3(0.33, -0.19, 0.36), Vector3(0.17, 0.22, 0.19))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.38, 0.06, 0), Vector3(0.07, 0.13, 0.79), Basis(Vector3.RIGHT, 0.64))
			shapes._box(surface, size, Vector3(0.38, 0.36, -0.38), Vector3(0.2, 0.17, 0.21))
			shapes._box(surface, size, Vector3(-0.09, -0.24, 0.39), Vector3(0.75, 0.08, 0.11))
		"lucet_fork":
			shapes._box(surface, size, Vector3(0, -0.27, 0), Vector3(0.28, 0.45, 0.64))
			shapes._box(surface, size, Vector3(0, -0.02, 0), Vector3(0.68, 0.15, 0.67))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.32, 0.23, 0), Vector3(0.21, 0.46, 0.7), Basis(Vector3.BACK, -side * 0.23))
		"darning_mushroom":
			shapes._cylinder(surface, size, Vector3(0, -0.20, 0), Vector3(0.28, 0.56, 0.28), 8)
			shapes._append(surface, sphere, size, Vector3(0, 0.29, 0), Vector3(0.98, 0.36, 0.98))
			shapes._cylinder(surface, size, Vector3(0, 0.13, 0), Vector3(0.86, 0.09, 0.86), 10)
		"knitting_dolly":
			shapes._cylinder(surface, size, Vector3(0, -0.14, 0), Vector3(0.71, 0.69, 0.71), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.20, 0), Vector3(0.95, 0.18, 0.95), 8)
			for index in range(4):
				var angle := index * PI / 2.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.34, 0.36, sin(angle) * 0.34), Vector3(0.11, 0.25, 0.11))
		"sock_blocker":
			shapes._box(surface, size, Vector3(-0.19, 0.08, 0), Vector3(0.49, 0.65, 0.65))
			shapes._box(surface, size, Vector3(0.02, -0.30, 0), Vector3(0.82, 0.32, 0.65))
			shapes._append(surface, sphere, size, Vector3(0.33, -0.30, 0), Vector3(0.32, 0.32, 0.65))
			_upright_ring(surface, size, shapes, Vector3(-0.19, 0.37, 0), Vector3(0.35, 0.23, 0.65))
		"yarn_swift_model":
			shapes._cylinder(surface, size, Vector3(0, -0.43, 0), Vector3(0.59, 0.12, 0.59), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.01, 0), Vector3(0.11, 0.85, 0.11), 6)
			for index in range(4):
				var angle := index * PI / 2.0
				var spin := Basis(Vector3.UP, angle)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.22, 0.16, 0), Vector3(0.045, 0.54, 0.045), spin * Basis(Vector3.BACK, -0.87))
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.39, 0.17, 0), Vector3(0.054, 0.27, 0.054), spin)
		"pom_pom_maker":
			_upright_ring(surface, size, shapes, Vector3(-0.04, 0.01, -0.135), Vector3(0.79, 0.91, 0.40))
			_upright_ring(surface, size, shapes, Vector3(-0.04, 0.01, 0.135), Vector3(0.79, 0.91, 0.40))
			shapes._box(surface, size, Vector3(0.37, 0.01, 0), Vector3(0.25, 0.23, 0.83))
		"pottery_turntable":
			shapes._cylinder(surface, size, Vector3(0, -0.37, 0), Vector3(0.69, 0.24, 0.69), 12)
			shapes._cylinder(surface, size, Vector3(0, -0.04, 0), Vector3(0.44, 0.57, 0.44), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.30, 0), Vector3(1, 0.23, 1), 16)
			shapes._cylinder(surface, size, Vector3(0, 0.43, 0), Vector3(0.82, 0.08, 0.82), 16)
		"sponge_on_handle":
			shapes._cylinder(surface, size, Vector3(0, -0.16, 0), Vector3(0.19, 0.65, 0.24), 8)
			shapes._append(surface, sphere, size, Vector3(0, 0.26, 0), Vector3(1, 0.43, 0.94))
		"clay_texture_comb":
			shapes._append(surface, sphere, size, Vector3(0, 0.13, 0), Vector3(0.98, 0.68, 0.94))
			shapes._box(surface, size, Vector3(0, -0.16, 0), Vector3(0.87, 0.22, 0.83))
			for index in range(7):
				shapes._box(surface, size, Vector3(-0.39 + 0.13 * index, -0.36, 0), Vector3(0.059, 0.23, 0.67))
		"binder_clip_press":
			shapes._box(surface, size, Vector3(0, -0.37, 0), Vector3(1, 0.21, 0.96))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.43, -0.14, 0), Vector3(0.13, 0.35, 0.68))
			shapes._box(surface, size, Vector3(0, -0.04, 0), Vector3(0.73, 0.12, 0.67))
			shapes._cylinder(surface, size, Vector3(0, 0.20, 0), Vector3(0.19, 0.44, 0.30), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.43, 0), Vector3(0.57, 0.12, 0.83), 10)
		"screen_print_frame":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, 0, 0), Vector3(0.12, 1, 0.84))
				shapes._box(surface, size, Vector3(0, side * 0.43, 0), Vector3(0.80, 0.14, 0.84))
			shapes._box(surface, size, Vector3(0, 0, -0.17), Vector3(0.81, 0.74, 0.10))
			shapes._box(surface, size, Vector3(0, -0.28, 0.13), Vector3(0.71, 0.07, 0.28))
		"clay_extruder":
			shapes._cylinder(surface, size, Vector3(0, -0.12, 0), Vector3(0.67, 0.56, 0.95), 10)
			shapes._cone(surface, size, Vector3(0, -0.42, 0), Vector3(0.51, 0.12, 0.75))
			shapes._cylinder(surface, size, Vector3(0, 0.24, 0), Vector3(0.14, 0.24, 0.21), 6)
			shapes._box(surface, size, Vector3(0, 0.39, 0), Vector3(0.94, 0.11, 0.35))
		"wire_clay_cutter":
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.43, 0, 0), Vector3(0.13, 0.94, 0.92), 8)
			shapes._box(surface, size, Vector3(0, -0.07, 0), Vector3(0.86, 0.04, 0.04))
		"loop_sculpture_tool":
			shapes._cylinder(surface, size, Vector3(0, -0.23, 0), Vector3(0.36, 0.50, 0.83), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.06, 0), Vector3(0.15, 0.15, 0.22), 6)
			_upright_ring(surface, size, shapes, Vector3(0, 0.30, 0), Vector3(0.92, 0.39, 0.21))
		"pottery_rib":
			shapes._append(surface, sphere, size, Vector3(-0.15, -0.04, 0), Vector3(0.68, 0.85, 0.76))
			shapes._append(surface, sphere, size, Vector3(0.15, 0.06, 0), Vector3(0.68, 0.69, 0.76))
			shapes._box(surface, size, Vector3(0.02, -0.12, 0), Vector3(0.58, 0.35, 0.68))
		"ceramic_kiln_model":
			shapes._box(surface, size, Vector3(0, -0.02, -0.18), Vector3(0.95, 0.79, 0.62))
			shapes._box(surface, size, Vector3(0, -0.32, 0.10), Vector3(0.95, 0.21, 0.61))
			shapes._box(surface, size, Vector3(0, 0.29, 0.10), Vector3(0.95, 0.20, 0.61))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.37, 0, 0.10), Vector3(0.20, 0.57, 0.61))
			shapes._box(surface, size, Vector3(0.35, 0.06, 0.45), Vector3(0.22, 0.24, 0.09))
		"adjustable_clay_caliper":
			_upright_ring(surface, size, shapes, Vector3(0, 0.37, 0), Vector3(0.30, 0.23, 0.71))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.23, 0.13, 0), Vector3(0.075, 0.50, 0.43), Basis(Vector3.BACK, side * 0.30))
				shapes._box(surface, size, Vector3(side * 0.32, -0.16, 0), Vector3(0.081, 0.23, 0.43))
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.24, -0.35, 0), Vector3(0.076, 0.25, 0.43), Basis(Vector3.BACK, -side * 0.53))
		"texture_stamp":
			shapes._cylinder(surface, size, Vector3(0, 0.25, 0), Vector3(0.48, 0.43, 0.48), 8)
			shapes._box(surface, size, Vector3(0, -0.16, 0), Vector3(0.88, 0.36, 0.88))
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.72, 0.15, 0.21))
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.21, 0.15, 0.72))
		_:
			return false
	return true


static func _upright_ring(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.32
	mesh.outer_radius = 0.5
	mesh.rings = 12
	mesh.ring_segments = 5
	shapes._append(surface, mesh, size, center, Vector3(scale.x, scale.z, scale.y), Basis(Vector3.RIGHT, PI / 2))
