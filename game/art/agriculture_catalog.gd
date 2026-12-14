extends RefCounted

const ITEMS := [
	{"type": "crank_seed_broadcaster", "name": "Ручной разбрасыватель семян с рукояткой", "size_m": Vector3(0.134, 0.151, 0.103), "mass_kg": 0.19},
	{"type": "walk_behind_cultivator_model", "name": "Миниатюра культиватора с фрезами", "size_m": Vector3(0.179, 0.144, 0.170), "mass_kg": 0.21},
	{"type": "mini_moldboard_plow", "name": "Миниатюра однокорпусного отвального плуга", "size_m": Vector3(0.166, 0.102, 0.099), "mass_kg": 0.23},
	{"type": "dairy_milking_cluster_model", "name": "Модель доильного коллектора с четырьмя стаканами", "size_m": Vector3(0.113, 0.116, 0.101), "mass_kg": 0.13},
	{"type": "milk_transport_churn", "name": "Молочный бидон с двумя боковыми ручками", "size_m": Vector3(0.121, 0.182, 0.093), "mass_kg": 0.19},
	{"type": "hand_crank_cream_separator_model", "name": "Миниатюра сепаратора для сливок", "size_m": Vector3(0.143, 0.171, 0.104), "mass_kg": 0.21},
	{"type": "egg_candler_model", "name": "Миниатюра овоскопа с подсвечиваемым яйцом", "size_m": Vector3(0.116, 0.121, 0.081), "mass_kg": 0.12},
	{"type": "livestock_trough_model", "name": "Макет длинной поилки-корыта на ножках", "size_m": Vector3(0.185, 0.089, 0.085), "mass_kg": 0.112},
	{"type": "three_tine_hay_pitchfork", "name": "Сенные вилы с тремя зубьями", "size_m": Vector3(0.094, 0.268, 0.039), "mass_kg": 0.107},
	{"type": "hay_bale_model", "name": "Модель рулона сена с перевязью", "size_m": Vector3(0.106, 0.089, 0.107), "mass_kg": 0.084},
	{"type": "beekeeping_smoker", "name": "Пчеловодный дымарь с мехами", "size_m": Vector3(0.115, 0.138, 0.085), "mass_kg": 0.125},
	{"type": "hive_comb_frame_model", "name": "Модель ульевой рамки с сотами", "size_m": Vector3(0.141, 0.116, 0.036), "mass_kg": 0.08},
	{"type": "honey_extractor_model", "name": "Миниатюра медогонки на ножках", "size_m": Vector3(0.109, 0.154, 0.104), "mass_kg": 0.12},
	{"type": "greenhouse_vent_opener_model", "name": "Модель рычажного открывателя тепличной форточки", "size_m": Vector3(0.16, 0.109, 0.088), "mass_kg": 0.091},
	{"type": "roller_soil_block_maker", "name": "Пресс для кубиков грунта под рассаду", "size_m": Vector3(0.116, 0.127, 0.048), "mass_kg": 0.161},
	{"type": "grafting_tool_model", "name": "Прививочный нож с лопаткой для коры", "size_m": Vector3(0.139, 0.028, 0.049), "mass_kg": 0.061},
	{"type": "stacked_field_grain_silo_model", "name": "Миниатюра зернового силоса с коническим выпуском", "size_m": Vector3(0.107, 0.188, 0.107), "mass_kg": 0.14},
	{"type": "farm_cattle_grid_model", "name": "Миниатюра дорожной решётки для скота", "size_m": Vector3(0.177, 0.041, 0.117), "mass_kg": 0.10},
	{"type": "fruit_picking_bag_model", "name": "Плодосъёмная сумка с раскрывающимся дном", "size_m": Vector3(0.129, 0.151, 0.106), "mass_kg": 0.097},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"crank_seed_broadcaster":
			shapes._box(surface, size, Vector3(0, -0.33, 0), Vector3(0.72, 0.22, 0.74))
			shapes._cone(surface, size, Vector3(0, 0.10, 0), Vector3(0.82, 0.65, 0.82), false, true)
			shapes._cylinder(surface, size, Vector3(0, 0.40, 0), Vector3(0.89, 0.11, 0.87), 8)
			shapes._box(surface, size, Vector3(0.39, -0.14, 0), Vector3(0.13, 0.10, 0.10))
			shapes._box(surface, size, Vector3(0.426, -0.067, 0.05), Vector3(0.089, 0.29, 0.12))
			shapes._cylinder(surface, size, Vector3(0.426, 0.078, 0.12), Vector3(0.13, 0.104, 0.21), 6, false, true)
		"walk_behind_cultivator_model":
			shapes._box(surface, size, Vector3(0, -0.01, -0.08), Vector3(0.58, 0.48, 0.48))
			shapes._box(surface, size, Vector3(0, 0.25, -0.12), Vector3(0.42, 0.14, 0.35))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.35, -0.23, -0.06), Vector3(0.19, 0.41, 0.34), 8, true)
				_brace(surface, shapes, size, Vector3(side * 0.20, 0.02, 0.13), Vector3(side * 0.28, 0.41, 0.40), 0.066)
				shapes._box(surface, size, Vector3(side * 0.29, 0.416, 0.39), Vector3(0.15, 0.085, 0.14))
				shapes._box(surface, size, Vector3(side * 0.35, -0.40, -0.29), Vector3(0.13, 0.12, 0.31))
		"mini_moldboard_plow":
			_brace(surface, shapes, size, Vector3(-0.43, 0.35, 0), Vector3(0.38, 0.21, 0), 0.093)
			_brace(surface, shapes, size, Vector3(-0.17, 0.31, 0), Vector3(0.23, -0.35, 0.05), 0.105)
			shapes._box(surface, size, Vector3(0.19, -0.38, 0.16), Vector3(0.49, 0.12, 0.49), -0.23)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.23, -0.20, 0.13), Vector3(0.45, 0.29, 0.09), Basis(Vector3.RIGHT, -0.39))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.27, -0.055, 0.23), Vector3(0.37, 0.16, 0.112), Basis(Vector3.RIGHT, -0.71))
		"dairy_milking_cluster_model":
			shapes._cylinder(surface, size, Vector3(0, -0.28, 0), Vector3(0.46, 0.29, 0.45), 8)
			for x in [-0.28, 0.28]:
				for z in [-0.27, 0.27]:
					shapes._cylinder(surface, size, Vector3(x, 0.09, z), Vector3(0.20, 0.55, 0.19), 7)
					shapes._cylinder(surface, size, Vector3(x, 0.395, z), Vector3(0.24, 0.134, 0.23), 7)
					_brace(surface, shapes, size, Vector3(x, -0.16, z), Vector3(0, -0.26, 0), 0.069)
		"milk_transport_churn":
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.69, 0.69, 0.91), 10)
			shapes._cone(surface, size, Vector3(0, 0.225, 0), Vector3(0.69, 0.19, 0.91))
			shapes._cylinder(surface, size, Vector3(0, 0.37, 0), Vector3(0.43, 0.12, 0.51), 8)
			shapes._box(surface, size, Vector3(0, 0.44, 0), Vector3(0.32, 0.09, 0.20))
			for side in [-1, 1]:
				for y in [0.07, 0.23]:
					shapes._box(surface, size, Vector3(side * 0.387, y, 0), Vector3(0.16, 0.06, 0.18))
				shapes._box(surface, size, Vector3(side * 0.448, 0.15, 0), Vector3(0.06, 0.18, 0.18))
		"hand_crank_cream_separator_model":
			shapes._cylinder(surface, size, Vector3(0, -0.37, 0), Vector3(0.69, 0.23, 0.91), 8)
			shapes._cylinder(surface, size, Vector3(0, -0.07, 0), Vector3(0.42, 0.50, 0.51), 8)
			shapes._cone(surface, size, Vector3(0, 0.29, 0), Vector3(0.75, 0.39, 0.91), false, true)
			shapes._box(surface, size, Vector3(0.28, 0.085, -0.14), Vector3(0.35, 0.095, 0.20))
			shapes._box(surface, size, Vector3(-0.10, 0.14, 0.29), Vector3(0.29, 0.08, 0.30))
			shapes._box(surface, size, Vector3(0.34, -0.13, 0), Vector3(0.27, 0.075, 0.10))
			shapes._box(surface, size, Vector3(0.443, -0.035, 0.04), Vector3(0.10, 0.21, 0.12))
		"egg_candler_model":
			shapes._box(surface, size, Vector3(0, -0.29, 0), Vector3(0.94, 0.35, 0.85))
			shapes._cylinder(surface, size, Vector3(0.13, -0.063, 0), Vector3(0.50, 0.19, 0.63), 9)
			var egg := SphereMesh.new()
			egg.radial_segments = 8
			egg.rings = 2
			shapes._append(surface, egg, size, Vector3(0.13, 0.209, 0), Vector3(0.37, 0.55, 0.54))
			shapes._box(surface, size, Vector3(-0.30, -0.105, 0.06), Vector3(0.13, 0.08, 0.20))
		"livestock_trough_model":
			shapes._box(surface, size, Vector3(0, -0.04, 0), Vector3(0.94, 0.14, 0.70))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.45, 0.14, 0), Vector3(0.09, 0.38, 0.87))
				shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.165, side * 0.36), Vector3(0.86, 0.38, 0.095), Basis(Vector3.RIGHT, -side * 0.25))
				shapes._box(surface, size, Vector3(side * 0.32, -0.27, 0), Vector3(0.11, 0.42, 0.66))
		"three_tine_hay_pitchfork":
			shapes._cylinder(surface, size, Vector3(0, 0.15, 0), Vector3(0.18, 0.66, 0.44), 7)
			shapes._box(surface, size, Vector3(0, -0.21, -0.038), Vector3(0.77, 0.076, 0.38))
			for tine in [-1, 0, 1]:
				var x: float = tine * 0.315
				_brace(surface, shapes, size, Vector3(x, -0.22, 0), Vector3(x * 1.12, -0.38, 0.22), 0.088)
				_brace(surface, shapes, size, Vector3(x * 1.12, -0.38, 0.22), Vector3(x * 1.22, -0.465, 0.10), 0.057)
		"hay_bale_model":
			shapes._cylinder(surface, size, Vector3(0, -0.018, 0), Vector3(0.83, 0.94, 0.94), 11, true)
			for x in [-0.25, 0.25]:
				shapes._cylinder(surface, size, Vector3(x, -0.018, 0), Vector3(0.065, 0.97, 0.98), 11, true)
			shapes._cylinder(surface, size, Vector3(0.420, -0.018, 0), Vector3(0.047, 0.71, 0.73), 9, true)
			shapes._cylinder(surface, size, Vector3(0.448, -0.018, 0), Vector3(0.041, 0.46, 0.47), 8, true)
			shapes._cylinder(surface, size, Vector3(0.472, -0.018, 0), Vector3(0.033, 0.22, 0.23), 7, true)
		"beekeeping_smoker":
			shapes._cylinder(surface, size, Vector3(-0.17, -0.12, 0), Vector3(0.60, 0.72, 0.91), 9)
			shapes._cone(surface, size, Vector3(-0.17, 0.32, 0), Vector3(0.57, 0.35, 0.85))
			shapes._box(surface, size, Vector3(0.19, -0.13, 0), Vector3(0.19, 0.55, 0.55))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.34, -0.09, 0), Vector3(0.09, 0.62, 0.64), Basis(Vector3.BACK, 0.24))
			shapes._box(surface, size, Vector3(0.305, -0.25, 0), Vector3(0.23, 0.13, 0.55))
		"hive_comb_frame_model":
			shapes._box(surface, size, Vector3(0, 0.44, 0), Vector3(0.98, 0.10, 0.90))
			shapes._box(surface, size, Vector3(0, -0.42, 0), Vector3(0.80, 0.11, 0.67))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.38, 0, 0), Vector3(0.078, 0.83, 0.71))
			shapes._box(surface, size, Vector3(0, 0.04, 0), Vector3(0.68, 0.62, 0.42))
			for row in range(3):
				for col in range(4):
					shapes._cylinder(surface, size, Vector3((col - 1.5) * 0.145 + (row % 2) * 0.052, (row - 1) * 0.17, 0.217), Vector3(0.113, 0.137, 0.069), 6, false, true)
		"honey_extractor_model":
			shapes._cylinder(surface, size, Vector3(0, 0.05, 0), Vector3(0.93, 0.56, 0.93), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.363, 0), Vector3(0.97, 0.115, 0.98), 10)
			shapes._box(surface, size, Vector3(0.15, 0.452, 0), Vector3(0.41, 0.075, 0.13))
			shapes._box(surface, size, Vector3(0.36, 0.438, 0), Vector3(0.12, 0.10, 0.17))
			for leg in [Vector3(0, 0, -0.34), Vector3(-0.3, 0, 0.165), Vector3(0.3, 0, 0.165)]:
				_brace(surface, shapes, size, leg + Vector3.DOWN * 0.20, leg * 1.21 + Vector3.DOWN * 0.46, 0.09)
		"greenhouse_vent_opener_model":
			for x in [-0.40, 0.40]:
				shapes._box(surface, size, Vector3(x, -0.34, 0), Vector3(0.10, 0.20, 0.92))
				_brace(surface, shapes, size, Vector3(x, -0.27, -0.41), Vector3(x, 0.43, 0.30), 0.081)
			shapes._box(surface, size, Vector3(0, 0.43, 0.30), Vector3(0.82, 0.087, 0.079))
			shapes._box(surface, size, Vector3(0, -0.34, -0.42), Vector3(0.82, 0.09, 0.086))
			_brace(surface, shapes, size, Vector3(0, -0.27, -0.21), Vector3(0, 0.41, 0.29), 0.092)
			_brace(surface, shapes, size, Vector3(0, -0.24, -0.14), Vector3(0, 0.08, 0.067), 0.18)
		"roller_soil_block_maker":
			shapes._box(surface, size, Vector3(0, -0.10, 0), Vector3(0.94, 0.13, 0.93))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.275, -0.33, 0), Vector3(0.14, 0.32, 0.88))
				shapes._box(surface, size, Vector3(side * 0.20, 0.17, 0), Vector3(0.08, 0.48, 0.29))
			shapes._box(surface, size, Vector3(0, 0.42, 0), Vector3(0.62, 0.13, 0.36))
			shapes._box(surface, size, Vector3(0, -0.34, 0), Vector3(0.13, 0.29, 0.88))
		"grafting_tool_model":
			shapes._cylinder(surface, size, Vector3(-0.17, 0, 0), Vector3(0.61, 0.76, 0.44), 8, true)
			shapes._box(surface, size, Vector3(0.316, 0.041, 0.075), Vector3(0.35, 0.21, 0.36))
			shapes._box(surface, size, Vector3(-0.324, -0.02, -0.300), Vector3(0.25, 0.26, 0.35), -0.21)
			shapes._box(surface, size, Vector3(0.045, 0, 0), Vector3(0.077, 0.89, 0.53))
		"stacked_field_grain_silo_model":
			shapes._cylinder(surface, size, Vector3(0, 0.15, 0), Vector3(0.93, 0.52, 0.94), 11)
			shapes._cone(surface, size, Vector3(0, 0.413, 0), Vector3(0.94, 0.169, 0.94))
			shapes._cone(surface, size, Vector3(0, -0.245, 0), Vector3(0.91, 0.31, 0.92), false, true)
			for leg in [Vector3(0, 0, -0.303), Vector3(-0.26, 0, 0.151), Vector3(0.26, 0, 0.151)]:
				_brace(surface, shapes, size, leg + Vector3.UP * 0.035, leg * 1.22 + Vector3.DOWN * 0.45, 0.086)
			shapes._cylinder(surface, size, Vector3(0, -0.427, 0), Vector3(0.23, 0.114, 0.23), 7)
		"farm_cattle_grid_model":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0, -0.26, side * 0.42), Vector3(0.98, 0.43, 0.15))
			for step in range(7):
				shapes._cylinder(surface, size, Vector3((step - 3) * 0.136, 0.151, 0), Vector3(0.061, 0.54, 0.91), 6, false, true)
		"fruit_picking_bag_model":
			shapes._cylinder(surface, size, Vector3(0, -0.12, 0), Vector3(0.90, 0.70, 0.91), 9)
			shapes._cylinder(surface, size, Vector3(0, 0.248, 0), Vector3(0.96, 0.117, 0.96), 10)
			_brace(surface, shapes, size, Vector3(-0.35, 0.27, 0), Vector3(-0.18, 0.43, 0.03), 0.081)
			_brace(surface, shapes, size, Vector3(0.35, 0.27, 0), Vector3(0.18, 0.43, 0.03), 0.081)
			shapes._box(surface, size, Vector3(0, 0.43, 0.031), Vector3(0.41, 0.092, 0.081))
			shapes._box(surface, size, Vector3(0.15, -0.34, 0.41), Vector3(0.17, 0.19, 0.11))
		_:
			return false
	return true

static func _brace(surface: SurfaceTool, shapes: Script, size: Vector3, from: Vector3, to: Vector3, width: float) -> void:
	var direction := to - from
	var north := direction.normalized()
	var east := north.cross(Vector3.FORWARD).normalized()
	shapes._append(surface, BoxMesh.new(), size, (from + to) / 2.0,
		Vector3(width, direction.length(), width), Basis(east, north, east.cross(north)))
