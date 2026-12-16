extends RefCounted

const ITEMS := [
	{"type": "manual_typewriter_model", "name": "Миниатюра пишущей машинки с кареткой", "size_m": Vector3(0.19, 0.091, 0.16), "mass_kg": 0.24},
	{"type": "employee_time_clock_model", "name": "Миниатюра табельных часов с прорезью для карты", "size_m": Vector3(0.09, 0.146, 0.071), "mass_kg": 0.14},
	{"type": "mechanical_check_protector", "name": "Механический чекопротектор с рычагом", "size_m": Vector3(0.144, 0.107, 0.074), "mass_kg": 0.22},
	{"type": "hand_crank_mimeograph_model", "name": "Миниатюра мимеографа с ручным приводом", "size_m": Vector3(0.172, 0.123, 0.116), "mass_kg": 0.26},
	{"type": "upright_paper_shredder_model", "name": "Миниатюра шредера с выдвижной корзиной", "size_m": Vector3(0.115, 0.16, 0.10), "mass_kg": 0.19},
	{"type": "pouch_laminator", "name": "Пакетный ламинатор с выходным лотком", "size_m": Vector3(0.231, 0.048, 0.101), "mass_kg": 0.29},
	{"type": "comb_binding_machine_model", "name": "Миниатюра брошюратора для пластиковой пружины", "size_m": Vector3(0.164, 0.093, 0.111), "mass_kg": 0.18},
	{"type": "gravity_coin_sorter_model", "name": "Монетосортировщик с открытыми трубками", "size_m": Vector3(0.136, 0.106, 0.093), "mass_kg": 0.16},
	{"type": "banknote_counter_model", "name": "Миниатюра счётчика банкнот с двумя карманами", "size_m": Vector3(0.159, 0.106, 0.129), "mass_kg": 0.22},
	{"type": "queue_ticket_dispenser", "name": "Диспенсер номерков электронной очереди", "size_m": Vector3(0.082, 0.094, 0.096), "mass_kg": 0.13},
	{"type": "safe_with_open_door_model", "name": "Миниатюра сейфа с открытой дверцей", "size_m": Vector3(0.15, 0.144, 0.116), "mass_kg": 0.28},
	{"type": "rack_key_custody", "name": "Настенная ключница с крючками", "size_m": Vector3(0.173, 0.113, 0.063), "mass_kg": 0.15},
	{"type": "receipt_spindle", "name": "Настольный штырь для чеков", "size_m": Vector3(0.073, 0.133, 0.071), "mass_kg": 0.089},
	{"type": "desktop_rubber_stamp_stand", "name": "Карусель для хранения печатей", "size_m": Vector3(0.103, 0.137, 0.099), "mass_kg": 0.16},
	{"type": "desk_business_card_holder", "name": "Открытая подставка для визиток", "size_m": Vector3(0.106, 0.068, 0.052), "mass_kg": 0.062},
	{"type": "acrylic_counter_pass_through_tray", "name": "Кассовый лоток для передачи денег", "size_m": Vector3(0.162, 0.044, 0.111), "mass_kg": 0.093},
	{"type": "mechanical_tally_counter", "name": "Ручной счётчик посетителей с кольцом", "size_m": Vector3(0.063, 0.084, 0.041), "mass_kg": 0.07},
	{"type": "desk_telephone_switchboard_model", "name": "Миниатюра ручного телефонного коммутатора", "size_m": Vector3(0.155, 0.149, 0.092), "mass_kg": 0.20},
	{"type": "executive_desk_pen_socket", "name": "Прибор с двумя закреплёнными ручками", "size_m": Vector3(0.132, 0.126, 0.073), "mass_kg": 0.14},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"manual_typewriter_model":
			shapes._box(surface, size, Vector3(0, -0.29, 0), Vector3(0.96, 0.32, 0.95))
			_tilt(surface, shapes, size, Vector3(0, -0.11, 0.13), Vector3(0.83, 0.18, 0.64), 0.16)
			for row in 3:
				for key in 6:
					shapes._box(surface, size, Vector3((key - 2.5) * 0.12, -0.023 + row * 0.026, 0.31 - row * 0.13), Vector3(0.088, 0.08, 0.103))
			shapes._box(surface, size, Vector3(0, 0.055, -0.29), Vector3(0.78, 0.44, 0.28))
			_roller(surface, shapes, size, Vector3(0, 0.32, -0.29), 0.86, 0.22, 0.23)
			_tilt(surface, shapes, size, Vector3(0, 0.31, -0.41), Vector3(0.67, 0.34, 0.06), 0.11)
			shapes._box(surface, size, Vector3(0.445, 0.38, -0.22), Vector3(0.10, 0.08, 0.28))
		"employee_time_clock_model":
			shapes._box(surface, size, Vector3(0, -0.10, 0), Vector3(0.96, 0.78, 0.89))
			shapes._cylinder(surface, size, Vector3(0, 0.07, 0.45), Vector3(0.60, 0.42, 0.09), 10, false, true)
			shapes._box(surface, size, Vector3(0.03, 0.09, 0.48), Vector3(0.19, 0.049, 0.025))
			shapes._box(surface, size, Vector3(0, 0.364, -0.10), Vector3(0.53, 0.25, 0.09))
		"mechanical_check_protector":
			shapes._box(surface, size, Vector3(0, -0.36, 0), Vector3(0.92, 0.24, 0.96))
			shapes._box(surface, size, Vector3(-0.15, -0.03, -0.09), Vector3(0.63, 0.44, 0.68))
			_roller(surface, shapes, size, Vector3(-0.08, 0.12, 0.19), 0.45, 0.19, 0.20)
			shapes._box(surface, size, Vector3(0.32, 0.23, -0.03), Vector3(0.12, 0.49, 0.13))
			shapes._box(surface, size, Vector3(0.27, 0.44, 0.12), Vector3(0.22, 0.10, 0.36))
		"hand_crank_mimeograph_model":
			shapes._box(surface, size, Vector3(0, -0.36, 0.04), Vector3(0.94, 0.25, 0.88))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.35, -0.03, -0.05), Vector3(0.13, 0.54, 0.59))
			_roller(surface, shapes, size, Vector3(0, 0.15, -0.16), 0.67, 0.66, 0.62)
			_tilt(surface, shapes, size, Vector3(0, -0.12, 0.28), Vector3(0.57, 0.069, 0.43), 0.12)
			shapes._box(surface, size, Vector3(0.45, 0.18, 0.02), Vector3(0.069, 0.16, 0.30))
			shapes._box(surface, size, Vector3(0.43, 0.20, 0.18), Vector3(0.13, 0.20, 0.09))
		"upright_paper_shredder_model":
			_back_case(surface, shapes, size)
			shapes._box(surface, size, Vector3(0, 0.35, -0.07), Vector3(0.94, 0.22, 0.79))
			shapes._box(surface, size, Vector3(0, -0.32, 0.21), Vector3(0.71, 0.25, 0.53))
			shapes._box(surface, size, Vector3(0.26, 0.468, 0.08), Vector3(0.13, 0.049, 0.14))
			shapes._box(surface, size, Vector3(-0.10, 0.413, 0.36), Vector3(0.59, 0.07, 0.12))
		"pouch_laminator":
			shapes._box(surface, size, Vector3(0, -0.26, 0.04), Vector3(0.93, 0.35, 0.82))
			shapes._box(surface, size, Vector3(0, 0.16, -0.17), Vector3(0.95, 0.46, 0.57))
			shapes._box(surface, size, Vector3(0, 0.13, 0.30), Vector3(0.95, 0.17, 0.29))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.43, 0.10, 0.12), Vector3(0.09, 0.47, 0.39))
			shapes._box(surface, size, Vector3(0.34, 0.42, -0.09), Vector3(0.1, 0.13, 0.14))
		"comb_binding_machine_model":
			shapes._box(surface, size, Vector3(0, -0.32, 0.04), Vector3(0.95, 0.28, 0.87))
			shapes._box(surface, size, Vector3(0, 0.03, -0.25), Vector3(0.88, 0.53, 0.39))
			for tooth in range(7):
				shapes._box(surface, size, Vector3((tooth - 3) * 0.11, 0.034, 0.05), Vector3(0.043, 0.25, 0.24))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.39, 0.23, -0.21), Vector3(0.093, 0.28, 0.19))
			_roller(surface, shapes, size, Vector3(0, 0.39, -0.19), 0.88, 0.14, 0.15)
		"gravity_coin_sorter_model":
			shapes._box(surface, size, Vector3(0, -0.34, 0), Vector3(0.97, 0.21, 0.95))
			_tilt(surface, shapes, size, Vector3(0, 0.29, -0.16), Vector3(0.93, 0.17, 0.61), -0.27)
			for index in range(4):
				var center := Vector3((index - 1.5) * 0.208, -0.04, 0.16)
				shapes._cylinder(surface, size, center, Vector3(0.15 + index * 0.017, 0.56, 0.43), 7)
				shapes._box(surface, size, center + Vector3(0, 0.038, 0.204), Vector3(0.086, 0.38, 0.030))
		"banknote_counter_model":
			shapes._box(surface, size, Vector3(0, -0.32, 0.02), Vector3(0.95, 0.26, 0.91))
			shapes._box(surface, size, Vector3(0, 0.03, -0.18), Vector3(0.89, 0.53, 0.55))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.398, -0.052, 0.20), Vector3(0.16, 0.51, 0.46))
			_tilt(surface, shapes, size, Vector3(0, 0.335, -0.28), Vector3(0.83, 0.09, 0.34), 0.29)
			shapes._box(surface, size, Vector3(0.17, 0.174, 0.113), Vector3(0.26, 0.105, 0.084))
		"queue_ticket_dispenser":
			shapes._cylinder(surface, size, Vector3(0, 0.05, 0), Vector3(0.94, 0.83, 0.91), 10, true)
			shapes._box(surface, size, Vector3(0, -0.38, 0.10), Vector3(0.86, 0.21, 0.63))
			shapes._box(surface, size, Vector3(0, -0.17, 0.37), Vector3(0.44, 0.081, 0.23))
			shapes._box(surface, size, Vector3(0, -0.25, 0.433), Vector3(0.31, 0.15, 0.11))
		"safe_with_open_door_model":
			_back_case(surface, shapes, size)
			shapes._box(surface, size, Vector3(0, 0.38, -0.12), Vector3(0.95, 0.20, 0.70))
			shapes._box(surface, size, Vector3(0, -0.38, -0.12), Vector3(0.95, 0.20, 0.70))
			shapes._box(surface, size, Vector3(0.281, 0, 0.280), Vector3(0.105, 0.78, 0.40), 0.38)
			shapes._cylinder(surface, size, Vector3(0.210, 0.06, 0.35), Vector3(0.125, 0.15, 0.20), 8, true)
		"rack_key_custody":
			shapes._box(surface, size, Vector3(0, 0.03, -0.32), Vector3(0.93, 0.79, 0.21))
			shapes._box(surface, size, Vector3(0, 0.39, -0.06), Vector3(0.98, 0.13, 0.73))
			for column in range(4):
				var x := (column - 1.5) * 0.22
				shapes._box(surface, size, Vector3(x, 0.13, -0.04), Vector3(0.056, 0.055, 0.35))
				shapes._box(surface, size, Vector3(x, 0.19, 0.12), Vector3(0.065, 0.14, 0.055))
		"receipt_spindle":
			shapes._cylinder(surface, size, Vector3(0, -0.37, 0), Vector3(0.98, 0.23, 0.96), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.07, 0), Vector3(0.115, 0.72, 0.115), 6)
			shapes._cone(surface, size, Vector3(0, 0.435, 0), Vector3(0.12, 0.11, 0.12))
			shapes._box(surface, size, Vector3(0.05, -0.16, 0.035), Vector3(0.72, 0.045, 0.62), 0.29)
		"desktop_rubber_stamp_stand":
			shapes._cylinder(surface, size, Vector3(0, -0.40, 0), Vector3(0.88, 0.16, 0.86), 9)
			shapes._cylinder(surface, size, Vector3(0, 0.015, 0), Vector3(0.14, 0.82, 0.13), 7)
			shapes._cylinder(surface, size, Vector3(0, 0.27, 0), Vector3(0.90, 0.14, 0.89), 10)
			for angle in [0.0, TAU / 3.0, TAU * 2.0 / 3.0]:
				var center := Vector3(cos(angle) * 0.31, 0.082, sin(angle) * 0.31)
				shapes._cylinder(surface, size, center, Vector3(0.137, 0.47, 0.137), 6)
		"desk_business_card_holder":
			shapes._box(surface, size, Vector3(0, -0.34, 0), Vector3(0.98, 0.20, 0.95))
			_tilt(surface, shapes, size, Vector3(0, 0.10, -0.25), Vector3(0.91, 0.73, 0.10), -0.24)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.37, -0.18, 0.20), Vector3(0.23, 0.21, 0.14))
			_tilt(surface, shapes, size, Vector3(0, 0.038, -0.105), Vector3(0.72, 0.66, 0.093), -0.24)
		"acrylic_counter_pass_through_tray":
			shapes._box(surface, size, Vector3(0, -0.365, 0), Vector3(0.98, 0.22, 0.96))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.425, 0.03, 0), Vector3(0.13, 0.70, 0.95))
				_tilt(surface, shapes, size, Vector3(0, 0.037, side * 0.265), Vector3(0.80, 0.11, 0.41), side * -0.29)
			shapes._box(surface, size, Vector3(0, -0.18, 0), Vector3(0.76, 0.13, 0.17))
		"mechanical_tally_counter":
			shapes._cylinder(surface, size, Vector3(0, -0.08, 0), Vector3(0.93, 0.73, 0.80), 9, false, true)
			shapes._box(surface, size, Vector3(0, 0.02, 0.37), Vector3(0.63, 0.31, 0.18))
			shapes._box(surface, size, Vector3(0.26, 0.35, 0), Vector3(0.28, 0.16, 0.33))
			var finger_ring := TorusMesh.new()
			finger_ring.inner_radius = 0.32
			finger_ring.outer_radius = 0.50
			finger_ring.rings = 7
			finger_ring.ring_segments = 4
			shapes._append(surface, finger_ring, size, Vector3(-0.16, 0.34, 0), Vector3(0.36, 0.23, 0.32), Basis(Vector3.RIGHT, PI / 2.0))
		"desk_telephone_switchboard_model":
			shapes._box(surface, size, Vector3(0, -0.34, 0), Vector3(0.95, 0.24, 0.95))
			shapes._box(surface, size, Vector3(0, 0.07, -0.24), Vector3(0.92, 0.76, 0.42))
			for col in range(4):
				for row in range(3):
					shapes._cylinder(surface, size, Vector3((col - 1.5) * 0.18, row * 0.14 - 0.08, -0.013), Vector3(0.072, 0.073, 0.076), 5, false, true)
				shapes._box(surface, size, Vector3((col - 1.5) * 0.18, -0.141, 0.24), Vector3(0.073, 0.15, 0.16))
		"executive_desk_pen_socket":
			shapes._box(surface, size, Vector3(0, -0.36, 0), Vector3(0.97, 0.25, 0.90))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.25, -0.18, 0.08), Vector3(0.25, 0.25, 0.34), 7)
				var pen := CylinderMesh.new()
				pen.radial_segments = 6
				pen.rings = 0
				pen.height = 1.0
				shapes._append(surface, pen, size, Vector3(side * 0.295, 0.145, -0.05), Vector3(0.075, 0.66, 0.11), Basis(Vector3.BACK, -side * 0.24) * Basis(Vector3.RIGHT, -0.39))
			shapes._box(surface, size, Vector3(0, -0.20, 0.25), Vector3(0.30, 0.071, 0.19))
		_:
			return false
	return true

static func _tilt(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, tilt: float) -> void:
	shapes._append(surface, BoxMesh.new(), size, center, scale, Basis(Vector3.RIGHT, tilt))

static func _roller(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, length: float, height: float, depth: float) -> void:
	shapes._cylinder(surface, size, center, Vector3(length, height, depth), 8, true)

static func _back_case(surface: SurfaceTool, shapes: Script, size: Vector3) -> void:
	shapes._box(surface, size, Vector3(0, 0, -0.38), Vector3(0.94, 0.96, 0.17))
	for side in [-1, 1]:
		shapes._box(surface, size, Vector3(side * 0.402, 0, -0.13), Vector3(0.135, 0.94, 0.62))
