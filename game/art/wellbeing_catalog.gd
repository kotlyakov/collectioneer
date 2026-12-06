extends RefCounted

const ITEMS := [
	{"type": "hinged_powder_compact", "name": "Раскрытая пудреница с откидным зеркалом", "size_m": Vector3(0.078, 0.079, 0.093), "mass_kg": 0.057},
	{"type": "twist_up_slanted_lipstick", "name": "Выдвинутая губная помада со скошенным кончиком", "size_m": Vector3(0.025, 0.073, 0.025), "mass_kg": 0.023},
	{"type": "splayed_makeup_fan_brush", "name": "Веерная кисть для косметики", "size_m": Vector3(0.075, 0.157, 0.021), "mass_kg": 0.021},
	{"type": "arched_eyelash_curler", "name": "Щипцы для завивки ресниц", "size_m": Vector3(0.052, 0.107, 0.028), "mass_kg": 0.031},
	{"type": "winged_eyebrow_stencil", "name": "Трафарет брови с двумя боковыми ручками", "size_m": Vector3(0.127, 0.007, 0.045), "mass_kg": 0.009},
	{"type": "teardrop_makeup_blender", "name": "Каплевидный аппликатор для макияжа", "size_m": Vector3(0.043, 0.064, 0.043), "mass_kg": 0.009},
	{"type": "curved_banana_nail_file", "name": "Изогнутая пилочка для ногтей", "size_m": Vector3(0.148, 0.012, 0.041), "mass_kg": 0.014},
	{"type": "scooped_cuticle_pusher", "name": "Лопаточка для кутикулы с двумя наконечниками", "size_m": Vector3(0.019, 0.012, 0.124), "mass_kg": 0.018},
	{"type": "five_slot_toe_separator", "name": "Волнистый разделитель пальцев для педикюра", "size_m": Vector3(0.092, 0.021, 0.040), "mass_kg": 0.009},
	{"type": "crescent_manicure_finger_rest", "name": "Подставка для пальца с полукруглой выемкой", "size_m": Vector3(0.048, 0.037, 0.066), "mass_kg": 0.039},
	{"type": "twin_ball_nail_art_dotter", "name": "Двусторонний дотс для рисунков на ногтях", "size_m": Vector3(0.017, 0.017, 0.128), "mass_kg": 0.018},
	{"type": "handprint_manicure_soak_dish", "name": "Ванночка для маникюра с углублениями для пальцев", "size_m": Vector3(0.125, 0.041, 0.149), "mass_kg": 0.063},
	{"type": "faceted_nail_polish_bottle", "name": "Гранёный флакон лака с высокой крышкой", "size_m": Vector3(0.039, 0.081, 0.039), "mass_kg": 0.048},
	{"type": "ridged_hair_bun_donut", "name": "Мягкий бублик для пучка волос", "size_m": Vector3(0.085, 0.027, 0.085), "mass_kg": 0.011},
	{"type": "two_prong_french_hair_fork", "name": "Двузубая шпилька-вилка для пучка", "size_m": Vector3(0.056, 0.019, 0.104), "mass_kg": 0.017},
	{"type": "spouted_hair_tint_bowl", "name": "Мисочка с носиком и ручкой для краски для волос", "size_m": Vector3(0.135, 0.054, 0.109), "mass_kg": 0.050},
	{"type": "spring_handle_manual_hair_clipper", "name": "Механическая машинка для стрижки с двумя ручками", "size_m": Vector3(0.076, 0.038, 0.136), "mass_kg": 0.098},
	{"type": "neckline_trim_guide", "name": "Дуга-шаблон для окантовки затылка", "size_m": Vector3(0.139, 0.027, 0.061), "mass_kg": 0.034},
	{"type": "foldaway_wig_stand", "name": "Складная решётчатая подставка для парика", "size_m": Vector3(0.103, 0.151, 0.105), "mass_kg": 0.049},
	{"type": "salon_backwash_basin_model", "name": "Миниатюра парикмахерской мойки с вырезом для шеи", "size_m": Vector3(0.133, 0.145, 0.161), "mass_kg": 0.107},
	{"type": "five_finger_exfoliating_glove", "name": "Пятипалая рукавичка для пилинга", "size_m": Vector3(0.10, 0.025, 0.143), "mass_kg": 0.024},
	{"type": "ribbed_heatproof_styling_mat", "name": "Жаростойкая подложка для плойки с бортиками", "size_m": Vector3(0.112, 0.024, 0.207), "mass_kg": 0.074},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"hinged_powder_compact":
			shapes._cylinder(surface, size, Vector3(0, -0.385, 0.082), Vector3(0.96, 0.196, 0.82), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.268, 0.082), Vector3(0.76, 0.071, 0.62), 10)
			shapes._box(surface, size, Vector3(0, -0.284, -0.331), Vector3(0.41, 0.14, 0.15))
			_tilt(surface, size, shapes, Vector3(0, 0.11, -0.358), Vector3(0.86, 0.73, 0.14), Vector3.RIGHT, -0.10)
			shapes._box(surface, size, Vector3(0, 0.12, -0.267), Vector3(0.72, 0.57, 0.042))
		"twist_up_slanted_lipstick":
			size *= 0.95
			shapes._cylinder(surface, size, Vector3(0, -0.29, 0), Vector3(0.91, 0.409, 0.92), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.014, 0), Vector3(0.83, 0.165, 0.83), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.192, 0), Vector3(0.57, 0.28, 0.57), 10)
			_tilt(surface, size, shapes, Vector3(0.048, 0.349, 0), Vector3(0.38, 0.167, 0.44), Vector3.BACK, -0.58)
		"splayed_makeup_fan_brush":
			shapes._cylinder(surface, size, Vector3(0, -0.25, 0), Vector3(0.16, 0.48, 0.57), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.063, 0), Vector3(0.25, 0.181, 0.74), 8)
			for index in range(5):
				var angle := (index - 2) * 0.48
				var turn := Basis(Vector3.BACK, angle)
				shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.135, 0) + turn * Vector3(0, 0.167, 0), Vector3(0.21, 0.36, 0.64), turn)
		"arched_eyelash_curler":
			for side in [-1, 1]:
				_hoop(surface, size, shapes, Vector3(side * 0.23, -0.306, 0), Vector3(0.40, 0.79, 0.35), Basis(Vector3.RIGHT, PI / 2))
				_tilt(surface, size, shapes, Vector3(side * 0.133, -0.01, 0), Vector3(0.095, 0.42, 0.46), Vector3.BACK, side * 0.34)
				shapes._box(surface, size, Vector3(side * 0.366, 0.215, 0), Vector3(0.089, 0.36, 0.36))
			_tilt(surface, size, shapes, Vector3(0, 0.415, -0.032), Vector3(0.81, 0.088, 0.44), Vector3.RIGHT, -0.19)
			_tilt(surface, size, shapes, Vector3(0, 0.272, -0.017), Vector3(0.69, 0.065, 0.57), Vector3.RIGHT, -0.26)
		"winged_eyebrow_stencil":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.362, 0, 0.03), Vector3(0.235, 0.83, 0.79))
				shapes._box(surface, size, Vector3(side * 0.17, 0, -0.168), Vector3(0.265, 0.78, 0.17), side * -0.19)
			shapes._box(surface, size, Vector3(0, 0, -0.29), Vector3(0.243, 0.78, 0.11))
			shapes._box(surface, size, Vector3(0, 0, 0.267), Vector3(0.59, 0.83, 0.13))
		"teardrop_makeup_blender":
			_oval(surface, size, shapes, Vector3(0, -0.152, 0), Vector3(0.98, 0.664, 0.98))
			shapes._cone(surface, size, Vector3(0, 0.186, 0), Vector3(0.794, 0.599, 0.80))
		"curved_banana_nail_file":
			size *= 0.94
			for index in range(5):
				var offset := index - 2
				shapes._box(surface, size, Vector3(offset * 0.166, 0, 0.04 - absf(offset) * 0.11), Vector3(0.24, 0.78, 0.44 - absf(offset) * 0.057), offset * 0.36)
			shapes._box(surface, size, Vector3(0, 0.418, 0.02), Vector3(0.21, 0.112, 0.31))
		"scooped_cuticle_pusher":
			size *= 0.98
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.45, 0.58, 0.64), 8, false, true)
			_tilt(surface, size, shapes, Vector3(0, 0.07, 0.39), Vector3(0.96, 0.34, 0.20), Vector3.RIGHT, -0.095)
			shapes._cone(surface, size, Vector3(0, 0.01, -0.362), Vector3(0.49, 0.45, 0.22), true)
		"five_slot_toe_separator":
			shapes._box(surface, size, Vector3(0, -0.06, 0.29), Vector3(0.99, 0.78, 0.31))
			for index in range(5):
				var x := 0.196 * (index - 2)
				_oval(surface, size, shapes, Vector3(x, 0.0, -0.059), Vector3(0.19, 0.91, 0.71 - index * 0.087))
		"crescent_manicure_finger_rest":
			shapes._box(surface, size, Vector3(0, -0.29, 0), Vector3(0.93, 0.40, 0.93))
			for side in [-1, 1]:
				_tilt(surface, size, shapes, Vector3(side * 0.326, 0.033, 0), Vector3(0.22, 0.62, 0.80), Vector3.BACK, side * 0.21)
			shapes._box(surface, size, Vector3(0, -0.06, -0.359), Vector3(0.65, 0.12, 0.16))
		"twin_ball_nail_art_dotter":
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.69, 0.69, 0.61), 6, false, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(0, 0, side * 0.381), Vector3(0.26, 0.26, 0.164), 5, false, true)
			_oval(surface, size, shapes, Vector3(0, 0, 0.457), Vector3(0.89, 0.89, 0.083))
			_oval(surface, size, shapes, Vector3(0, 0, -0.47), Vector3(0.45, 0.45, 0.055))
		"handprint_manicure_soak_dish":
			shapes._cylinder(surface, size, Vector3(0, -0.33, 0.06), Vector3(0.91, 0.32, 0.87), 10)
			_hoop(surface, size, shapes, Vector3(0, 0.06, 0.02), Vector3(0.97, 0.71, 0.94), Basis.IDENTITY)
			for index in range(4):
				var x := 0.202 * (index - 1.5)
				shapes._box(surface, size, Vector3(x, -0.063, -0.262), Vector3(0.058, 0.46, 0.26))
			shapes._box(surface, size, Vector3(0, 0.227, 0.371), Vector3(0.49, 0.118, 0.22))
		"faceted_nail_polish_bottle":
			shapes._cylinder(surface, size, Vector3(0, -0.297, 0), Vector3(0.91, 0.39, 0.92), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.079, 0), Vector3(0.55, 0.14, 0.55), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.208, 0), Vector3(0.57, 0.57, 0.57), 8)
		"ridged_hair_bun_donut":
			_hoop(surface, size, shapes, Vector3.ZERO, Vector3(0.99, 2.4, 0.99), Basis.IDENTITY)
			for index in range(8):
				var angle := index * TAU / 8.0
				var tip := Vector3(cos(angle) * 0.392, 0.098, sin(angle) * 0.392)
				shapes._box(surface, size, tip, Vector3(0.12, 0.72, 0.058), -angle)
		"two_prong_french_hair_fork":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.213, -0.02, 0.115), Vector3(0.123, 0.468, 0.71), side * 0.155)
			shapes._box(surface, size, Vector3(0, 0.059, -0.269), Vector3(0.67, 0.50, 0.29))
			_oval(surface, size, shapes, Vector3(0, 0.128, -0.344), Vector3(0.54, 0.60, 0.28))
		"spouted_hair_tint_bowl":
			shapes._cylinder(surface, size, Vector3(0.064, -0.23, 0), Vector3(0.77, 0.46, 0.93), 10)
			_hoop(surface, size, shapes, Vector3(0.064, 0.151, 0), Vector3(0.78, 0.81, 0.93), Basis.IDENTITY)
			shapes._box(surface, size, Vector3(-0.334, 0.014, -0.035), Vector3(0.294, 0.18, 0.304))
			_tilt(surface, size, shapes, Vector3(0.36, 0.22, 0.291), Vector3(0.186, 0.18, 0.204), Vector3.UP, -0.57)
		"spring_handle_manual_hair_clipper":
			shapes._box(surface, size, Vector3(0, 0.0, -0.323), Vector3(0.71, 0.65, 0.31))
			for x in [-0.3, -0.15, 0.0, 0.15, 0.3]:
				shapes._box(surface, size, Vector3(x, -0.19, -0.425), Vector3(0.07, 0.216, 0.15))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.231, 0.094, 0.09), Vector3(0.184, 0.412, 0.67), side * 0.42)
			shapes._cylinder(surface, size, Vector3(0, 0.356, -0.237), Vector3(0.35, 0.19, 0.19), 8)
		"neckline_trim_guide":
			size *= 0.98
			for index in range(5):
				var offset := index - 2
				shapes._box(surface, size, Vector3(0.174 * offset, 0, -0.15 + absf(offset) * 0.157), Vector3(0.228, 0.39, 0.211), -offset * 0.39)
			for side in [-1, 1]:
				_hoop(surface, size, shapes, Vector3(side * 0.347, 0.08, 0.36), Vector3(0.301, 1.78, 0.24), Basis.IDENTITY)
		"foldaway_wig_stand":
			size *= 0.81
			_hoop(surface, size, shapes, Vector3(0, -0.403, 0), Vector3(0.94, 1.54, 0.94), Basis.IDENTITY)
			_hoop(surface, size, shapes, Vector3(0, 0.205, 0), Vector3(0.84, 1.56, 0.80), Basis(Vector3.RIGHT, PI / 2))
			_hoop(surface, size, shapes, Vector3(0, 0.205, 0), Vector3(0.79, 1.52, 0.85), Basis(Vector3.BACK, PI / 2))
			for side in [-1, 1]:
				_tilt(surface, size, shapes, Vector3(side * 0.34, -0.164, 0), Vector3(0.082, 0.52, 0.08), Vector3.BACK, side * 0.12)
				_tilt(surface, size, shapes, Vector3(0, -0.164, side * 0.34), Vector3(0.082, 0.52, 0.08), Vector3.RIGHT, -side * 0.12)
		"salon_backwash_basin_model":
			shapes._box(surface, size, Vector3(0, -0.425, 0.069), Vector3(0.71, 0.14, 0.74))
			shapes._box(surface, size, Vector3(0, -0.17, 0.07), Vector3(0.40, 0.46, 0.49))
			shapes._cylinder(surface, size, Vector3(0, 0.131, 0.02), Vector3(0.88, 0.21, 0.89), 10)
			for index in range(9):
				var angle := TAU * index / 9.0
				var wall_height := 0.10 if index == 2 or index == 3 else 0.28
				shapes._box(surface, size, Vector3(cos(angle) * 0.4, 0.201 + wall_height * 0.5, 0.02 + sin(angle) * 0.4), Vector3(0.118, wall_height, 0.29), -angle)
		"five_finger_exfoliating_glove":
			_oval(surface, size, shapes, Vector3(0.05, 0, 0.042), Vector3(0.68, 0.89, 0.70))
			shapes._box(surface, size, Vector3(0.05, 0, 0.381), Vector3(0.64, 0.73, 0.22))
			for index in range(4):
				var x := -0.189 + 0.155 * index
				var length := 0.32 - absf(index - 1) * 0.054
				_oval(surface, size, shapes, Vector3(x, 0, -0.32), Vector3(0.158, 0.76, length))
			shapes._box(surface, size, Vector3(-0.319, 0, -0.006), Vector3(0.259, 0.76, 0.18), 0.45)
			for z in [-0.147, 0.015, 0.16]:
				shapes._box(surface, size, Vector3(0.05, 0.39, z), Vector3(0.44, 0.19, 0.055))
		"ribbed_heatproof_styling_mat":
			shapes._box(surface, size, Vector3(0, -0.232, 0), Vector3(0.996, 0.49, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.402, 0.058, 0), Vector3(0.18, 0.81, 0.93))
			for index in range(8):
				shapes._box(surface, size, Vector3(0, 0.129, -0.40 + index * 0.115), Vector3(0.65, 0.26, 0.032))
		_:
			return false
	return true

static func _tilt(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, axis: Vector3, angle: float) -> void:
	shapes._append(surface, BoxMesh.new(), size, center, scale, Basis(axis, angle))

static func _hoop(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, rotation: Basis) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.31
	mesh.outer_radius = 0.50
	mesh.rings = 8
	mesh.ring_segments = 4
	shapes._append(surface, mesh, size, center, scale, rotation)

static func _oval(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 2
	shapes._append(surface, mesh, size, center, scale)
