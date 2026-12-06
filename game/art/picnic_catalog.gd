extends RefCounted

const ITEMS := [
	{"type": "hinged_picnic_basket", "name": "Корзина для пикника с двумя крышками", "size_m": Vector3(0.30, 0.21, 0.19), "mass_kg": 0.42},
	{"type": "portable_cooler", "name": "Переносной ящик-холодильник", "size_m": Vector3(0.32, 0.23, 0.20), "mass_kg": 1.15},
	{"type": "handled_serving_tray", "name": "Сервировочный поднос с ручками", "size_m": Vector3(0.32, 0.047, 0.22), "mass_kg": 0.31},
	{"type": "lemonade_dispenser", "name": "Лимонадница с краном", "size_m": Vector3(0.17, 0.25, 0.21), "mass_kg": 0.52},
	{"type": "kettle_grill_model", "name": "Миниатюра круглого гриля", "size_m": Vector3(0.15, 0.23, 0.16), "mass_kg": 0.15},
	{"type": "barbecue_tongs", "name": "Щипцы для гриля с зубцами", "size_m": Vector3(0.23, 0.042, 0.087), "mass_kg": 0.13},
	{"type": "picnic_food_dome", "name": "Купольная крышка для блюд", "size_m": Vector3(0.24, 0.14, 0.24), "mass_kg": 0.12},
	{"type": "bento_lunch_box", "name": "Двухъярусный ланч-бокс", "size_m": Vector3(0.17, 0.09, 0.105), "mass_kg": 0.21},
	{"type": "folding_picnic_table_model", "name": "Миниатюра складного стола для пикника", "size_m": Vector3(0.19, 0.12, 0.14), "mass_kg": 0.14},
	{"type": "rolled_picnic_mat", "name": "Свёрнутый коврик для пикника", "size_m": Vector3(0.25, 0.11, 0.11), "mass_kg": 0.22},
	{"type": "insulated_flask", "name": "Термос с крышкой-кружкой", "size_m": Vector3(0.087, 0.24, 0.087), "mass_kg": 0.34},
	{"type": "notched_barbecue_skewer_rack", "name": "Складная стойка с шампурами", "size_m": Vector3(0.224, 0.075, 0.165), "mass_kg": 0.155},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"hinged_picnic_basket":
			shapes._box(surface, size, Vector3(0, -0.23, 0), Vector3(0.92, 0.51, 0.88))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.241, 0.06, 0), Vector3(0.475, 0.09, 0.92))
				shapes._box(surface, size, Vector3(side * 0.24, 0.13, 0), Vector3(0.105, 0.06, 0.21))
				shapes._box(surface, size, Vector3(0, 0.24, side * 0.35), Vector3(0.072, 0.42, 0.069))
			shapes._box(surface, size, Vector3(0, 0.435, 0), Vector3(0.10, 0.075, 0.73))
			for height in [-0.37, -0.16]:
				shapes._box(surface, size, Vector3(0, height, 0), Vector3(0.98, 0.047, 0.94))
		"portable_cooler":
			shapes._box(surface, size, Vector3(0, -0.16, 0), Vector3(0.86, 0.65, 0.95))
			shapes._box(surface, size, Vector3(0, 0.22, 0), Vector3(0.90, 0.15, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.446, 0.04, 0), Vector3(0.095, 0.16, 0.29))
				shapes._box(surface, size, Vector3(side * 0.20, 0.32, 0), Vector3(0.075, 0.13, 0.13))
			shapes._box(surface, size, Vector3(0, 0.39, 0), Vector3(0.46, 0.058, 0.16))
		"handled_serving_tray":
			shapes._box(surface, size, Vector3(0, -0.30, 0), Vector3(0.78, 0.35, 0.87))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0, -0.08, side * 0.44), Vector3(0.79, 0.55, 0.065))
				for end in [-1, 1]:
					shapes._box(surface, size, Vector3(side * 0.429, 0.08, end * 0.35), Vector3(0.14, 0.40, 0.125))
				shapes._box(surface, size, Vector3(side * 0.465, 0.23, 0), Vector3(0.07, 0.24, 0.69))
		"lemonade_dispenser":
			shapes._cylinder(surface, size, Vector3(0, -0.04, -0.115), Vector3(0.94, 0.69, 0.70), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.335, -0.115), Vector3(0.98, 0.10, 0.72), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.43, -0.115), Vector3(0.31, 0.10, 0.22), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.24, 0.29), Vector3(0.16, 0.065, 0.31), 6, false, true)
			shapes._cylinder(surface, size, Vector3(0, -0.30, 0.423), Vector3(0.16, 0.16, 0.127), 6)
			shapes._box(surface, size, Vector3(0, -0.15, 0.40), Vector3(0.25, 0.045, 0.082))
			shapes._cylinder(surface, size, Vector3(0, -0.438, -0.11), Vector3(0.77, 0.11, 0.58), 8)
		"kettle_grill_model":
			shapes._append(surface, _dome(), size, Vector3(0, 0.17, 0), Vector3(0.96, 0.24, 0.96))
			shapes._append(surface, _dome(), size, Vector3(0, 0.17, 0), Vector3(0.89, 0.40, 0.89), Basis(Vector3.RIGHT, PI))
			shapes._box(surface, size, Vector3(0, 0.449, 0), Vector3(0.24, 0.094, 0.085))
			for index in range(3):
				var spin := Basis(Vector3.UP, TAU * index / 3.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.23, -0.27, 0), Vector3(0.043, 0.42, 0.047), spin * Basis(Vector3.BACK, 0.47))
		"barbecue_tongs":
			shapes._cylinder(surface, size, Vector3(-0.394, 0, 0), Vector3(0.18, 0.50, 0.46), 8)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.052, 0, side * 0.204), Vector3(0.67, 0.28, 0.11), -side * 0.38)
				shapes._box(surface, size, Vector3(0.319, -0.055, side * 0.333), Vector3(0.29, 0.17, 0.22))
				for x in [0.24, 0.33, 0.42]:
					shapes._box(surface, size, Vector3(x, -0.15, side * 0.223), Vector3(0.048, 0.14, 0.10))
		"picnic_food_dome":
			shapes._append(surface, _dome(), size, Vector3(0, -0.39, 0), Vector3(0.98, 0.75, 0.98))
			shapes._ring(surface, size, Vector3(0, -0.37, 0), Vector3(0.99, 0.23, 0.99))
			shapes._cylinder(surface, size, Vector3(0, 0.394, 0), Vector3(0.23, 0.17, 0.23), 8)
		"bento_lunch_box":
			shapes._box(surface, size, Vector3(0, -0.26, 0), Vector3(0.95, 0.39, 0.96))
			shapes._box(surface, size, Vector3(0, 0.13, 0), Vector3(0.95, 0.36, 0.96))
			shapes._box(surface, size, Vector3(0, 0.359, 0), Vector3(0.98, 0.143, 0.99))
			shapes._box(surface, size, Vector3(0, 0.02, 0), Vector3(0.19, 0.90, 0.996))
		"folding_picnic_table_model":
			shapes._box(surface, size, Vector3(0, 0.40, 0), Vector3(0.99, 0.17, 0.98))
			for side in [-1, 1]:
				for diagonal in [-1, 1]:
					shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.035, side * 0.35), Vector3(0.065, 0.87, 0.092), Basis(Vector3.BACK, diagonal * 0.61))
				shapes._box(surface, size, Vector3(0, -0.405, side * 0.35), Vector3(0.56, 0.077, 0.115))
		"rolled_picnic_mat":
			shapes._cylinder(surface, size, Vector3(-0.02, -0.01, 0), Vector3(0.93, 0.72, 0.78), 10, true)
			shapes._cylinder(surface, size, Vector3(0.451, -0.01, 0), Vector3(0.074, 0.40, 0.44), 8, true)
			for x in [-0.26, 0.26]:
				shapes._cylinder(surface, size, Vector3(x, -0.01, 0), Vector3(0.075, 0.79, 0.83), 10, true)
			shapes._box(surface, size, Vector3(0, -0.379, 0.31), Vector3(0.85, 0.065, 0.34))
		"insulated_flask":
			shapes._cylinder(surface, size, Vector3(0, -0.20, 0), Vector3(0.90, 0.56, 0.90), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.106, 0), Vector3(0.63, 0.16, 0.63), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.308, 0), Vector3(0.99, 0.327, 0.99), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.12, 0), Vector3(0.99, 0.058, 0.99), 10)
		"notched_barbecue_skewer_rack":
			for x in [-0.29, 0.29]:
				shapes._box(surface, size, Vector3(x, -0.21, 0), Vector3(0.067, 0.45, 0.78))
				for z in [-0.37, 0.37]:
					shapes._box(surface, size, Vector3(x, -0.41, z), Vector3(0.25, 0.16, 0.093))
				for z in [-0.33, -0.081, 0.163, 0.38]:
					shapes._box(surface, size, Vector3(x, 0.075, z), Vector3(0.067, 0.12, 0.08))
			for index in range(3):
				var z := -0.212 + index * 0.246
				shapes._box(surface, size, Vector3(-0.02, 0.104, z), Vector3(0.79, 0.046, 0.034))
				shapes._box(surface, size, Vector3(0.394, 0.104, z), Vector3(0.186, 0.13, 0.116))
		_:
			return false
	return true


static func _dome() -> SphereMesh:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 10
	mesh.rings = 4
	mesh.is_hemisphere = true
	return mesh
