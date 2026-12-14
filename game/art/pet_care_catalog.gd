extends RefCounted

const ITEMS := [
	{"type": "ventilated_pet_carrier", "name": "Переноска для питомца с решёткой", "size_m": Vector3(0.31, 0.235, 0.21), "mass_kg": 0.49},
	{"type": "sliding_treat_puzzle", "name": "Головоломка с ячейками для лакомств", "size_m": Vector3(0.18, 0.034, 0.175), "mass_kg": 0.18},
	{"type": "sisal_cat_scratcher", "name": "Столбик-когтеточка с площадкой", "size_m": Vector3(0.14, 0.216, 0.14), "mass_kg": 0.25},
	{"type": "hamster_running_wheel", "name": "Беговое колесо для хомяка", "size_m": Vector3(0.14, 0.16, 0.083), "mass_kg": 0.095},
	{"type": "parrot_perch_stand", "name": "Настольная жердочка для попугая", "size_m": Vector3(0.15, 0.15, 0.092), "mass_kg": 0.12},
	{"type": "rodent_drinking_bottle", "name": "Подвесная поилка с металлическим носиком", "size_m": Vector3(0.061, 0.19, 0.075), "mass_kg": 0.083},
	{"type": "grooming_undercoat_rake", "name": "Гребень с загнутыми зубцами для подшёрстка", "size_m": Vector3(0.082, 0.176, 0.032), "mass_kg": 0.069},
	{"type": "three_way_cat_tunnel_model", "name": "Миниатюра тройного кошачьего тоннеля", "size_m": Vector3(0.20, 0.079, 0.16), "mass_kg": 0.071},
	{"type": "padded_pet_harness", "name": "Мягкая шлейка с нагрудником", "size_m": Vector3(0.16, 0.043, 0.175), "mass_kg": 0.10},
	{"type": "rabbit_hay_rack", "name": "Решётчатая сенница для кролика", "size_m": Vector3(0.155, 0.136, 0.098), "mass_kg": 0.13},
	{"type": "programmable_kibble_feeder", "name": "Автоматическая кормушка с бункером", "size_m": Vector3(0.162, 0.21, 0.175), "mass_kg": 0.27},
	{"type": "rubber_chew_bone", "name": "Резиновая косточка с рельефом", "size_m": Vector3(0.135, 0.044, 0.074), "mass_kg": 0.09},
	{"type": "high_rim_litter_box", "name": "Кошачий лоток с высоким бортиком", "size_m": Vector3(0.28, 0.11, 0.20), "mass_kg": 0.31},
	{"type": "padded_pet_donut_bed", "name": "Круглая лежанка с мягким валиком", "size_m": Vector3(0.25, 0.075, 0.23), "mass_kg": 0.14},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"ventilated_pet_carrier":
			shapes._box(surface, size, Vector3(0, -0.379, 0), Vector3(0.95, 0.19, 0.97))
			shapes._box(surface, size, Vector3(0, -0.02, -0.41), Vector3(0.93, 0.61, 0.14))
			shapes._box(surface, size, Vector3(0, 0.32, 0), Vector3(0.91, 0.12, 0.96))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.42, -0.18, 0), Vector3(0.10, 0.27, 0.94))
				for index in range(4):
					shapes._box(surface, size, Vector3(side * 0.42, 0.122, -0.32 + index * 0.24), Vector3(0.11, 0.30, 0.072))
			for x in [-0.32, -0.16, 0.0, 0.16, 0.32]:
				shapes._box(surface, size, Vector3(x, -0.005, 0.455), Vector3(0.037, 0.57, 0.043))
			shapes._box(surface, size, Vector3(0, 0.44, 0), Vector3(0.39, 0.10, 0.083))
		"sliding_treat_puzzle":
			shapes._cylinder(surface, size, Vector3(0, -0.30, 0), Vector3(0.98, 0.37, 0.98), 10)
			for index in range(4):
				var angle := index * TAU / 4.0
				var spin := Basis(Vector3.UP, angle)
				shapes._ring(surface, size, spin * Vector3(0.297, -0.005, 0), Vector3(0.31, 0.74, 0.31))
				shapes._box(surface, size, spin * Vector3(0.26, 0.22, 0.042), Vector3(0.26, 0.50, 0.134), angle + 0.36)
		"sisal_cat_scratcher":
			shapes._cylinder(surface, size, Vector3(0, -0.422, 0), Vector3(0.97, 0.13, 0.97), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.04, 0), Vector3(0.36, 0.73, 0.36), 8)
			for height in [-0.245, -0.12, 0.005, 0.13]:
				shapes._cylinder(surface, size, Vector3(0, height, 0), Vector3(0.413, 0.025, 0.413), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.329, 0), Vector3(0.82, 0.11, 0.82), 10)
			shapes._ring(surface, size, Vector3(0, 0.399, 0), Vector3(0.81, 0.29, 0.81))
		"hamster_running_wheel":
			var drum := _open_tube(10)
			shapes._append(surface, drum, size, Vector3(0, 0.07, 0.13), Vector3(0.93, 0.66, 0.78), Basis(Vector3.RIGHT, PI / 2))
			shapes._box(surface, size, Vector3(0, -0.423, -0.035), Vector3(0.65, 0.137, 0.89))
			shapes._box(surface, size, Vector3(0, -0.156, -0.306), Vector3(0.16, 0.50, 0.14))
			shapes._cylinder(surface, size, Vector3(0, 0.071, -0.255), Vector3(0.18, 0.15, 0.24), 6, false, true)
			for angle in [0.0, PI / 3.0, PI * 2.0 / 3.0]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.07, -0.205), Vector3(0.74, 0.037, 0.057), Basis(Vector3.BACK, angle))
		"parrot_perch_stand":
			shapes._box(surface, size, Vector3(0, -0.42, 0), Vector3(0.95, 0.14, 0.93))
			shapes._cylinder(surface, size, Vector3(-0.15, -0.05, 0), Vector3(0.15, 0.69, 0.28), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.305, 0), Vector3(0.95, 0.13, 0.27), 8, true)
			shapes._cylinder(surface, size, Vector3(0.32, 0.183, 0.22), Vector3(0.25, 0.13, 0.42), 8)
			shapes._box(surface, size, Vector3(0.32, 0.183, 0.09), Vector3(0.08, 0.09, 0.25))
		"rodent_drinking_bottle":
			shapes._cylinder(surface, size, Vector3(0, 0.161, -0.11), Vector3(0.86, 0.65, 0.69), 8)
			shapes._cylinder(surface, size, Vector3(0, -0.168, -0.11), Vector3(0.63, 0.16, 0.56), 8)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.31, 0.053), Vector3(0.20, 0.33, 0.16), Basis(Vector3.RIGHT, -0.60))
			shapes._cylinder(surface, size, Vector3(0, 0.157, -0.11), Vector3(0.94, 0.075, 0.76), 8)
			shapes._box(surface, size, Vector3(0, 0.17, -0.426), Vector3(0.286, 0.21, 0.134))
		"grooming_undercoat_rake":
			shapes._cylinder(surface, size, Vector3(0, -0.219, 0), Vector3(0.34, 0.51, 0.62), 8)
			shapes._box(surface, size, Vector3(0, 0.10, 0), Vector3(0.18, 0.18, 0.37))
			shapes._box(surface, size, Vector3(0, 0.216, 0), Vector3(0.92, 0.10, 0.48))
			for index in range(7):
				var x := -0.40 + index * 0.133
				shapes._append(surface, BoxMesh.new(), size, Vector3(x, 0.35, 0.07), Vector3(0.039, 0.21, 0.15), Basis(Vector3.RIGHT, 0.33))
				shapes._box(surface, size, Vector3(x, 0.439, 0.147), Vector3(0.039, 0.044, 0.13))
		"three_way_cat_tunnel_model":
			var tube := _open_tube(8)
			shapes._append(surface, tube, size, Vector3(0, 0, -0.15), Vector3(0.86, 0.97, 0.57), Basis(Vector3.BACK, PI / 2))
			shapes._append(surface, tube, size, Vector3(0, 0, 0.14), Vector3(0.37, 0.58, 0.86), Basis(Vector3.RIGHT, PI / 2))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.446, -0.35, -0.15), Vector3(0.096, 0.11, 0.47), 6, true)
		"padded_pet_harness":
			shapes._box(surface, size, Vector3(0, -0.12, -0.13), Vector3(0.46, 0.55, 0.46))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.29, -0.03, -0.24), Vector3(0.30, 0.33, 0.10), side * 0.56)
				shapes._box(surface, size, Vector3(side * 0.36, 0.011, 0.10), Vector3(0.12, 0.43, 0.57), side * 0.20)
			shapes._box(surface, size, Vector3(0, 0.056, 0.378), Vector3(0.68, 0.35, 0.16))
			shapes._box(surface, size, Vector3(0.168, 0.296, 0.378), Vector3(0.18, 0.34, 0.19))
		"rabbit_hay_rack":
			shapes._box(surface, size, Vector3(0, 0.024, -0.408), Vector3(0.97, 0.88, 0.15))
			shapes._box(surface, size, Vector3(0, -0.42, -0.20), Vector3(0.97, 0.12, 0.52))
			shapes._box(surface, size, Vector3(0, 0.443, 0.364), Vector3(0.97, 0.10, 0.22))
			for index in range(7):
				shapes._append(surface, BoxMesh.new(), size, Vector3(-0.43 + index * 0.143, 0.012, 0.149), Vector3(0.042, 0.91, 0.092), Basis(Vector3.RIGHT, 0.49))
		"programmable_kibble_feeder":
			shapes._box(surface, size, Vector3(0, -0.39, -0.073), Vector3(0.73, 0.16, 0.62))
			shapes._cylinder(surface, size, Vector3(0, 0.052, -0.20), Vector3(0.88, 0.77, 0.58), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.438, -0.20), Vector3(0.94, 0.10, 0.60), 10)
			shapes._box(surface, size, Vector3(0, -0.09, 0.105), Vector3(0.42, 0.20, 0.31))
			shapes._cylinder(surface, size, Vector3(0, -0.399, 0.21), Vector3(0.81, 0.14, 0.55), 10)
			shapes._ring(surface, size, Vector3(0, -0.299, 0.21), Vector3(0.85, 0.53, 0.57))
		"rubber_chew_bone":
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.79, 0.68, 0.41), 8, true)
			var bulb := SphereMesh.new()
			bulb.radial_segments = 8
			bulb.rings = 3
			for side in [-1, 1]:
				for end in [-1, 1]:
					shapes._append(surface, bulb, size, Vector3(side * 0.342, 0, end * 0.22), Vector3(0.292, 0.92, 0.46))
				shapes._cylinder(surface, size, Vector3(side * 0.143, 0, 0), Vector3(0.043, 0.81, 0.46), 8, true)
		"high_rim_litter_box":
			shapes._box(surface, size, Vector3(0, -0.386, 0), Vector3(0.94, 0.215, 0.93))
			shapes._box(surface, size, Vector3(0, 0.025, -0.427), Vector3(0.96, 0.90, 0.13))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.43, -0.02, -0.015), Vector3(0.11, 0.77, 0.78), Basis(Vector3.RIGHT, -0.24))
			shapes._box(surface, size, Vector3(0, -0.233, 0.428), Vector3(0.95, 0.28, 0.13))
		"padded_pet_donut_bed":
			shapes._cylinder(surface, size, Vector3(0, -0.265, 0), Vector3(0.90, 0.39, 0.90), 10)
			shapes._ring(surface, size, Vector3(0, 0.06, 0), Vector3(0.98, 1.13, 0.98))
			shapes._cylinder(surface, size, Vector3(0, -0.01, 0), Vector3(0.62, 0.11, 0.62), 10)
		_:
			return false
	return true


static func _open_tube(sides: int) -> CylinderMesh:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = 0.5
	mesh.bottom_radius = 0.5
	mesh.radial_segments = sides
	mesh.cap_top = false
	mesh.cap_bottom = false
	return mesh
