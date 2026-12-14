extends RefCounted

const ITEMS := [
	{"type": "pedestal_dress_form", "name": "Портновский манекен на ножке", "size_m": Vector3(0.137, 0.248, 0.107), "mass_kg": 0.135},
	{"type": "folding_iron_board_model", "name": "Миниатюра гладильной доски на складных ножках", "size_m": Vector3(0.241, 0.126, 0.083), "mass_kg": 0.095},
	{"type": "tailors_pressing_ham", "name": "Каплевидная подушка для разутюживания вытачек", "size_m": Vector3(0.173, 0.083, 0.116), "mass_kg": 0.127},
	{"type": "grooved_seam_roller", "name": "Валик для прикатывания швов", "size_m": Vector3(0.061, 0.136, 0.050), "mass_kg": 0.067},
	{"type": "triangular_tailors_chalk", "name": "Треугольный портновский мел", "size_m": Vector3(0.052, 0.010, 0.051), "mass_kg": 0.014},
	{"type": "curved_tailors_rule", "name": "Прозрачное лекало для проймы", "size_m": Vector3(0.143, 0.007, 0.173), "mass_kg": 0.031},
	{"type": "pattern_notching_pliers", "name": "Кусачки для надсечек на выкройке", "size_m": Vector3(0.081, 0.126, 0.024), "mass_kg": 0.087},
	{"type": "rotary_fabric_cutter", "name": "Дисковый нож для раскроя ткани", "size_m": Vector3(0.058, 0.172, 0.026), "mass_kg": 0.078},
	{"type": "cloth_bias_tape_folder", "name": "Воронка для складывания косой бейки", "size_m": Vector3(0.042, 0.023, 0.076), "mass_kg": 0.021},
	{"type": "walking_presser_foot", "name": "Шагающая лапка швейной машинки", "size_m": Vector3(0.055, 0.064, 0.044), "mass_kg": 0.043},
	{"type": "parted_jacket_zipper", "name": "Разъёмная молния с расстёгнутым краем", "size_m": Vector3(0.076, 0.014, 0.191), "mass_kg": 0.026},
	{"type": "sewing_button_sample_card", "name": "Картонка с образцами пуговиц", "size_m": Vector3(0.089, 0.015, 0.128), "mass_kg": 0.029},
	{"type": "fanned_fabric_swatches", "name": "Веер образцов ткани", "size_m": Vector3(0.157, 0.026, 0.137), "mass_kg": 0.047},
	{"type": "rolled_fabric_bolt", "name": "Рулон ткани со свисающим краем", "size_m": Vector3(0.102, 0.058, 0.19), "mass_kg": 0.159},
	{"type": "garment_steam_stand_model", "name": "Миниатюра напольного отпаривателя со стойкой", "size_m": Vector3(0.106, 0.206, 0.092), "mass_kg": 0.142},
	{"type": "split_toe_shoe_tree", "name": "Пружинная колодка для обуви", "size_m": Vector3(0.091, 0.068, 0.213), "mass_kg": 0.126},
	{"type": "forked_boot_jack", "name": "Деревянное приспособление для снятия сапог", "size_m": Vector3(0.128, 0.035, 0.194), "mass_kg": 0.157},
	{"type": "shirt_folding_board", "name": "Раскрытая доска для складывания рубашек", "size_m": Vector3(0.253, 0.014, 0.198), "mass_kg": 0.147},
	{"type": "drawcord_bodkin", "name": "Зажим-продеватель для резинки", "size_m": Vector3(0.035, 0.015, 0.104), "mass_kg": 0.017},
	{"type": "pleating_template_comb", "name": "Складной шаблон для встречных складок", "size_m": Vector3(0.184, 0.023, 0.115), "mass_kg": 0.054},
	{"type": "sewing_bobbin_case", "name": "Шпульный колпачок с откидной защёлкой", "size_m": Vector3(0.044, 0.027, 0.037), "mass_kg": 0.019},
	{"type": "tailoring_machine_thread_stand", "name": "Стойка с катушками для оверлока", "size_m": Vector3(0.117, 0.158, 0.062), "mass_kg": 0.091},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"pedestal_dress_form":
			shapes._cylinder(surface, size, Vector3(0, -0.44, 0), Vector3(0.86, 0.10, 0.94), 8)
			shapes._cylinder(surface, size, Vector3(0, -0.22, 0), Vector3(0.11, 0.36, 0.13), 6)
			_oval(surface, size, shapes, Vector3(0, -0.025, 0), Vector3(0.80, 0.26, 0.69))
			_oval(surface, size, shapes, Vector3(0, 0.12, 0), Vector3(0.58, 0.28, 0.56))
			_oval(surface, size, shapes, Vector3(0, 0.245, 0.025), Vector3(0.95, 0.23, 0.74))
			shapes._cylinder(surface, size, Vector3(0, 0.386, 0), Vector3(0.30, 0.13, 0.40), 8)
		"folding_iron_board_model":
			shapes._box(surface, size, Vector3(-0.15, 0.39, 0), Vector3(0.64, 0.11, 0.92))
			_oval(surface, size, shapes, Vector3(0.17, 0.39, 0), Vector3(0.61, 0.12, 0.91))
			for side in [-1, 1]:
				_tilt(surface, size, shapes, Vector3(0, -0.04, side * 0.33), Vector3(0.055, 0.79, 0.14), Vector3.BACK, side * 0.68)
				shapes._box(surface, size, Vector3(side * 0.25, -0.39, 0), Vector3(0.08, 0.1, 0.91))
		"tailors_pressing_ham":
			_oval(surface, size, shapes, Vector3(0.09, 0, 0), Vector3(0.78, 0.88, 0.96))
			_oval(surface, size, shapes, Vector3(-0.22, 0.015, 0), Vector3(0.52, 0.72, 0.64))
			shapes._box(surface, size, Vector3(0.205, -0.21, 0.36), Vector3(0.12, 0.086, 0.18))
		"grooved_seam_roller":
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.73, 0.37, 0.89), 10, true)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.414, 0.17, 0), Vector3(0.10, 0.27, 0.20))
			shapes._box(surface, size, Vector3(0, 0.025, 0), Vector3(0.85, 0.085, 0.22))
			shapes._cylinder(surface, size, Vector3(0, -0.23, 0), Vector3(0.31, 0.52, 0.40), 6)
		"triangular_tailors_chalk":
			shapes._cylinder(surface, size, Vector3(0, -0.08, 0), Vector3(0.99, 0.63, 0.99), 3)
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.86, 0.17, 0.86), 3)
			shapes._box(surface, size, Vector3(0, 0.41, 0.00), Vector3(0.24, 0.08, 0.07), -0.5)
		"curved_tailors_rule":
			_tilt(surface, size, shapes, Vector3(-0.26, 0, -0.21), Vector3(0.19, 0.66, 0.46), Vector3.UP, 0.15)
			_tilt(surface, size, shapes, Vector3(-0.15, 0, 0.12), Vector3(0.19, 0.66, 0.33), Vector3.UP, 0.59)
			_tilt(surface, size, shapes, Vector3(0.11, 0, 0.30), Vector3(0.18, 0.66, 0.39), Vector3.UP, 1.15)
			shapes._box(surface, size, Vector3(0.35, 0, 0.36), Vector3(0.27, 0.64, 0.15))
			for step in range(4):
				shapes._box(surface, size, Vector3(-0.23 + step * 0.035, 0.37, -0.33 + step * 0.105), Vector3(0.073, 0.086, 0.026))
		"pattern_notching_pliers":
			for side in [-1, 1]:
				_tilt(surface, size, shapes, Vector3(side * 0.22, -0.15, 0), Vector3(0.16, 0.66, 0.53), Vector3.BACK, side * 0.38)
			shapes._cylinder(surface, size, Vector3(0, 0.15, 0), Vector3(0.42, 0.25, 0.91), 8, false, true)
			shapes._box(surface, size, Vector3(-0.17, 0.31, 0.015), Vector3(0.27, 0.26, 0.74))
			shapes._box(surface, size, Vector3(0.12, 0.32, 0), Vector3(0.12, 0.29, 0.57))
			shapes._box(surface, size, Vector3(-0.063, 0.44, 0), Vector3(0.14, 0.08, 0.56))
		"rotary_fabric_cutter":
			shapes._cylinder(surface, size, Vector3(-0.015, 0.315, 0), Vector3(0.94, 0.35, 0.13), 12, false, true)
			shapes._cylinder(surface, size, Vector3(-0.015, 0.315, 0.033), Vector3(0.35, 0.13, 0.82), 8, false, true)
			_tilt(surface, size, shapes, Vector3(0.09, -0.16, 0), Vector3(0.42, 0.61, 0.66), Vector3.BACK, 0.19)
			shapes._box(surface, size, Vector3(0.14, -0.063, 0.32), Vector3(0.22, 0.14, 0.13))
		"cloth_bias_tape_folder":
			shapes._box(surface, size, Vector3(0, -0.32, 0), Vector3(0.69, 0.16, 0.97))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.29, -0.067, -0.074), Vector3(0.16, 0.36, 0.75), side * 0.23)
			shapes._box(surface, size, Vector3(0, 0.16, 0.205), Vector3(0.52, 0.18, 0.54))
			shapes._box(surface, size, Vector3(0, 0.34, -0.12), Vector3(0.76, 0.18, 0.11))
			shapes._box(surface, size, Vector3(0, 0.34, 0.06), Vector3(0.12, 0.18, 0.31))
		"walking_presser_foot":
			shapes._box(surface, size, Vector3(-0.35, 0.05, 0), Vector3(0.23, 0.83, 0.63))
			shapes._box(surface, size, Vector3(0.05, -0.004, -0.07), Vector3(0.63, 0.60, 0.64))
			shapes._box(surface, size, Vector3(0.32, 0.20, 0), Vector3(0.22, 0.45, 0.33))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.18, -0.4, 0.1), Vector3(0.18, 0.15, 0.76))
		"parted_jacket_zipper":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.13, -0.19, 0.22), Vector3(0.17, 0.25, 0.55))
				shapes._box(surface, size, Vector3(side * 0.21, -0.19, -0.238), Vector3(0.17, 0.25, 0.49), -side * 0.35)
				for tooth in range(5):
					shapes._box(surface, size, Vector3(side * 0.043, 0, 0.03 + tooth * 0.098), Vector3(0.082, 0.31, 0.046))
			shapes._box(surface, size, Vector3(0, 0.11, 0.015), Vector3(0.32, 0.36, 0.14))
			_tilt(surface, size, shapes, Vector3(0.08, 0.28, -0.092), Vector3(0.18, 0.2, 0.17), Vector3.UP, 0.28)
		"sewing_button_sample_card":
			shapes._box(surface, size, Vector3(0, -0.26, 0), Vector3(0.98, 0.37, 0.99))
			for x in [-0.24, 0.24]:
				for z in [-0.29, 0.03, 0.35]:
					shapes._cylinder(surface, size, Vector3(x, 0.045, z), Vector3(0.34, 0.27, 0.23), 6)
					shapes._box(surface, size, Vector3(x, 0.22, z), Vector3(0.085, 0.13, 0.028))
		"fanned_fabric_swatches":
			for index in range(5):
				var angle := -0.7 + index * 0.34
				var center := Vector3(-0.19, -0.33 + index * 0.15, -0.21) + Basis(Vector3.UP, angle) * Vector3(0.21, 0, 0.20)
				shapes._box(surface, size, center, Vector3(0.48, 0.12, 0.42), angle)
			shapes._cylinder(surface, size, Vector3(-0.13, 0.015, -0.18), Vector3(0.127, 0.85, 0.14), 6)
		"rolled_fabric_bolt":
			shapes._cylinder(surface, size, Vector3(-0.17, 0.08, 0), Vector3(0.59, 0.75, 0.96), 10, false, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(-0.17, 0.08, side * 0.44), Vector3(0.20, 0.22, 0.095), 6, false, true)
			_tilt(surface, size, shapes, Vector3(0.22, -0.18, 0), Vector3(0.50, 0.15, 0.81), Vector3.BACK, -0.31)
			shapes._box(surface, size, Vector3(0.41, -0.352, 0), Vector3(0.16, 0.09, 0.83))
		"garment_steam_stand_model":
			shapes._box(surface, size, Vector3(0, -0.396, 0), Vector3(0.93, 0.195, 0.93))
			shapes._cylinder(surface, size, Vector3(-0.17, -0.03, -0.15), Vector3(0.096, 0.65, 0.103), 6)
			shapes._cylinder(surface, size, Vector3(-0.17, 0.326, -0.15), Vector3(0.06, 0.22, 0.07), 6)
			shapes._box(surface, size, Vector3(-0.095, 0.432, -0.15), Vector3(0.59, 0.085, 0.19))
			_tilt(surface, size, shapes, Vector3(0.27, 0.22, 0.04), Vector3(0.23, 0.23, 0.31), Vector3.BACK, 0.29)
			_tilt(surface, size, shapes, Vector3(0.27, -0.028, 0.22), Vector3(0.082, 0.47, 0.093), Vector3.BACK, -0.16)
		"split_toe_shoe_tree":
			_oval(surface, size, shapes, Vector3(0, -0.08, -0.26), Vector3(0.91, 0.77, 0.44))
			_oval(surface, size, shapes, Vector3(-0.06, 0.031, 0.31), Vector3(0.55, 0.80, 0.35))
			shapes._cylinder(surface, size, Vector3(0, 0.01, 0.04), Vector3(0.22, 0.32, 0.44), 8, false, true)
			shapes._box(surface, size, Vector3(0.28, -0.17, -0.365), Vector3(0.36, 0.24, 0.16))
		"forked_boot_jack":
			shapes._box(surface, size, Vector3(0, 0.18, 0.18), Vector3(0.95, 0.55, 0.58))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.34, 0.18, -0.285), Vector3(0.25, 0.54, 0.38), side * 0.16)
			shapes._box(surface, size, Vector3(0, -0.29, 0.25), Vector3(0.82, 0.38, 0.15))
			for z in [0.1, 0.22, 0.34]:
				shapes._box(surface, size, Vector3(0, 0.455, z), Vector3(0.72, 0.078, 0.038))
		"shirt_folding_board":
			shapes._box(surface, size, Vector3(0, -0.03, -0.09), Vector3(0.36, 0.63, 0.76))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.344, -0.03, -0.068), Vector3(0.30, 0.63, 0.79))
				shapes._box(surface, size, Vector3(side * 0.185, 0.23, -0.13), Vector3(0.046, 0.32, 0.37))
			shapes._box(surface, size, Vector3(0, -0.03, 0.39), Vector3(0.36, 0.63, 0.18))
			shapes._box(surface, size, Vector3(0, 0.24, 0.30), Vector3(0.23, 0.31, 0.05))
		"drawcord_bodkin":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.19, -0.075, 0.095), Vector3(0.22, 0.5, 0.74), -side * 0.12)
				shapes._box(surface, size, Vector3(side * 0.31, -0.06, -0.365), Vector3(0.18, 0.41, 0.18))
			shapes._box(surface, size, Vector3(0, 0.25, 0.067), Vector3(0.83, 0.39, 0.14))
			shapes._box(surface, size, Vector3(0, -0.025, 0.43), Vector3(0.54, 0.41, 0.11))
		"pleating_template_comb":
			shapes._box(surface, size, Vector3(0, -0.24, 0.345), Vector3(0.99, 0.36, 0.27))
			for index in range(7):
				var x := -0.40 + index * 0.133333
				shapes._box(surface, size, Vector3(x, 0.03, 0.015), Vector3(0.08, 0.46, 0.86), 0.04 * (index - 3))
				shapes._box(surface, size, Vector3(x, 0.34, 0.18), Vector3(0.046, 0.28, 0.56))
		"sewing_bobbin_case":
			shapes._cylinder(surface, size, Vector3(-0.095, -0.19, 0), Vector3(0.76, 0.57, 0.98), 10)
			shapes._cylinder(surface, size, Vector3(-0.095, 0.11, 0), Vector3(0.54, 0.20, 0.73), 8)
			shapes._box(surface, size, Vector3(0.23, 0.18, 0), Vector3(0.50, 0.18, 0.22))
			shapes._box(surface, size, Vector3(0.43, 0.33, 0), Vector3(0.13, 0.32, 0.20))
		"tailoring_machine_thread_stand":
			shapes._box(surface, size, Vector3(0, -0.436, 0), Vector3(0.96, 0.11, 0.94))
			shapes._cylinder(surface, size, Vector3(0, -0.015, -0.275), Vector3(0.078, 0.78, 0.115), 6)
			shapes._box(surface, size, Vector3(0, 0.403, -0.19), Vector3(0.90, 0.075, 0.18))
			for side in [-1, 1]:
				shapes._cone(surface, size, Vector3(side * 0.25, -0.205, 0.10), Vector3(0.36, 0.35, 0.57))
				shapes._cylinder(surface, size, Vector3(side * 0.25, -0.052, 0.10), Vector3(0.12, 0.12, 0.15), 6)
		_:
			return false
	return true

static func _oval(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 2
	shapes._append(surface, mesh, size, center, scale)

static func _tilt(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, axis: Vector3, angle: float) -> void:
	shapes._append(surface, BoxMesh.new(), size, center, scale, Basis(axis, angle))
