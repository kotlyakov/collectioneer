extends RefCounted

const ITEMS := [
	{"type": "rotary_phone", "name": "Дисковый телефон", "size_m": Vector3(0.20, 0.12, 0.19), "mass_kg": 0.72, "color": Color("#bf5d4f")},
	{"type": "flip_phone", "name": "Телефон-раскладушка", "size_m": Vector3(0.051, 0.11, 0.095), "mass_kg": 0.092, "color": Color("#8eb2c1")},
	{"type": "handheld_console", "name": "Карманная игровая приставка", "size_m": Vector3(0.148, 0.029, 0.079), "mass_kg": 0.16, "color": Color("#79a16b")},
	{"type": "gamepad", "name": "Геймпад", "size_m": Vector3(0.155, 0.047, 0.099), "mass_kg": 0.19, "color": Color("#8a86b5")},
	{"type": "flight_joystick", "name": "Авиационный джойстик", "size_m": Vector3(0.12, 0.16, 0.11), "mass_kg": 0.26, "color": Color("#597e9b")},
	{"type": "mini_laptop", "name": "Мини-ноутбук", "size_m": Vector3(0.24, 0.15, 0.17), "mass_kg": 0.68, "color": Color("#8bacc1")},
	{"type": "compact_keyboard", "name": "Компактная клавиатура", "size_m": Vector3(0.29, 0.026, 0.11), "mass_kg": 0.36, "color": Color("#c7b695")},
	{"type": "crt_tv_model", "name": "Мини-модель кинескопного телевизора", "size_m": Vector3(0.17, 0.18, 0.12), "mass_kg": 0.28, "color": Color("#bb8961")},
	{"type": "wifi_router", "name": "Роутер с антеннами", "size_m": Vector3(0.15, 0.13, 0.087), "mass_kg": 0.23, "color": Color("#688493")},
	{"type": "usb_flash_drive", "name": "USB-флешка", "size_m": Vector3(0.061, 0.014, 0.021), "mass_kg": 0.012, "color": Color("#eb875c")},
	{"type": "floppy_disk", "name": "Дискета", "size_m": Vector3(0.09, 0.006, 0.094), "mass_kg": 0.018, "color": Color("#7994c0")},
	{"type": "power_strip", "name": "Сетевой удлинитель", "size_m": Vector3(0.24, 0.041, 0.063), "mass_kg": 0.23, "color": Color("#d0bd9b")},
	{"type": "aa_cell", "name": "Пальчиковая батарейка", "size_m": Vector3(0.052, 0.0145, 0.0145), "mass_kg": 0.023, "color": Color("#c18b53")},
	{"type": "mini_projector", "name": "Мини-проектор", "size_m": Vector3(0.13, 0.07, 0.10), "mass_kg": 0.28, "color": Color("#d7cfa9")},
	{"type": "flatbed_scanner_model", "name": "Мини-модель планшетного сканера", "size_m": Vector3(0.19, 0.12, 0.15), "mass_kg": 0.21, "color": Color("#92ad9e")},
	{"type": "label_printer", "name": "Принтер этикеток", "size_m": Vector3(0.13, 0.067, 0.11), "mass_kg": 0.25, "color": Color("#a79ac6")},
	{"type": "desk_fan", "name": "Настольный вентилятор", "size_m": Vector3(0.15, 0.20, 0.10), "mass_kg": 0.38, "color": Color("#88b5ab")},
	{"type": "robot_vacuum_model", "name": "Мини-модель робота-пылесоса", "size_m": Vector3(0.14, 0.039, 0.14), "mass_kg": 0.19, "color": Color("#a4b9bf")},
	{"type": "sewing_machine_model", "name": "Мини-модель швейной машинки", "size_m": Vector3(0.17, 0.16, 0.088), "mass_kg": 0.23, "color": Color("#d49c9e")},
	{"type": "desk_lamp", "name": "Настольная лампа", "size_m": Vector3(0.14, 0.23, 0.09), "mass_kg": 0.38, "color": Color("#d3a656")},
	{"type": "clip_webcam", "name": "Веб-камера с прищепкой", "size_m": Vector3(0.08, 0.057, 0.054), "mass_kg": 0.073, "color": Color("#6a839d")},
	{"type": "digital_multimeter", "name": "Цифровой мультиметр", "size_m": Vector3(0.079, 0.035, 0.149), "mass_kg": 0.18, "color": Color("#d79b45")},
	{"type": "game_cartridge", "name": "Картридж для приставки", "size_m": Vector3(0.106, 0.018, 0.077), "mass_kg": 0.037, "color": Color("#8e7770")},
	{"type": "hard_disk", "name": "Открытый жёсткий диск", "size_m": Vector3(0.070, 0.013, 0.099), "mass_kg": 0.089, "color": Color("#9eaeb7")},
	{"type": "belt_pager", "name": "Пейджер с поясным зажимом", "size_m": Vector3(0.075, 0.049, 0.025), "mass_kg": 0.052, "color": Color("#737e86")},
	{"type": "desktop_trackball", "name": "Настольный трекбол", "size_m": Vector3(0.128, 0.057, 0.101), "mass_kg": 0.143, "color": Color("#857c9f")},
	{"type": "toy_cash_register", "name": "Игрушечный кассовый аппарат", "size_m": Vector3(0.159, 0.119, 0.145), "mass_kg": 0.21, "color": Color("#a77d57")},
	{"type": "handheld_barcode_reader", "name": "Ручной сканер штрихкодов", "size_m": Vector3(0.081, 0.153, 0.094), "mass_kg": 0.11, "color": Color("#60597b")},
	{"type": "desktop_card_terminal", "name": "Платёжный терминал", "size_m": Vector3(0.078, 0.042, 0.154), "mass_kg": 0.123, "color": Color("#697b83")},
	{"type": "memory_module", "name": "Планка оперативной памяти", "size_m": Vector3(0.133, 0.036, 0.009), "mass_kg": 0.029, "color": Color("#73926c")},
	{"type": "dip_integrated_circuit", "name": "Микросхема с выводами", "size_m": Vector3(0.044, 0.012, 0.024), "mass_kg": 0.01, "color": Color("#87766b")},
	{"type": "rotary_resistance_decade_box", "name": "Магазин сопротивлений с поворотными ручками", "size_m": Vector3(0.178, 0.072, 0.115), "mass_kg": 0.24, "color": Color("#ad875d")},
	{"type": "mini_satellite_dish", "name": "Модель спутниковой тарелки", "size_m": Vector3(0.123, 0.16, 0.131), "mass_kg": 0.12, "color": Color("#9ca4b4")},
	{"type": "telephone_splitter", "name": "Телефонный разветвитель", "size_m": Vector3(0.052, 0.025, 0.049), "mass_kg": 0.022, "color": Color("#b4a58c")},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"rotary_phone":
			shapes._box(surface, size, Vector3(0, -0.31, 0), Vector3(0.92, 0.37, 0.98))
			shapes._cylinder(surface, size, Vector3(0, -0.09, 0.20), Vector3(0.49, 0.23, 0.48), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.038, 0.20), Vector3(0.22, 0.08, 0.22), 6)
			shapes._box(surface, size, Vector3(0, 0.31, -0.25), Vector3(0.67, 0.15, 0.19))
			for x in [-0.32, 0.32]:
				shapes._box(surface, size, Vector3(x, 0.18, -0.25), Vector3(0.34, 0.62, 0.37), x * -0.16)
			shapes._box(surface, size, Vector3(-0.15, 0.055, 0.30), Vector3(0.10, 0.13, 0.06))
		"flip_phone":
			shapes._box(surface, size, Vector3(0, -0.33, 0.02), Vector3(0.99, 0.32, 0.94))
			shapes._cylinder(surface, size, Vector3(0, -0.24, -0.44), Vector3(0.96, 0.27, 0.11), 6, true)
			_tilted_box(surface, size, shapes, Vector3(0, 0.12, -0.37), Vector3(0.96, 0.73, 0.15), -0.13)
			_tilted_box(surface, size, shapes, Vector3(0, 0.16, -0.29), Vector3(0.76, 0.47, 0.045), -0.13)
			for z in [-0.15, 0.02, 0.19, 0.36]:
				shapes._box(surface, size, Vector3(0, -0.15, z), Vector3(0.74, 0.08, 0.07))
		"handheld_console":
			shapes._box(surface, size, Vector3(0, -0.12, 0), Vector3(0.99, 0.74, 0.98))
			shapes._box(surface, size, Vector3(0, 0.31, -0.05), Vector3(0.50, 0.18, 0.77))
			shapes._box(surface, size, Vector3(-0.365, 0.35, 0.02), Vector3(0.16, 0.26, 0.08))
			shapes._box(surface, size, Vector3(-0.365, 0.35, 0.02), Vector3(0.047, 0.28, 0.28))
			shapes._cylinder(surface, size, Vector3(0.35, 0.36, 0.16), Vector3(0.093, 0.26, 0.16), 6)
			shapes._cylinder(surface, size, Vector3(0.43, 0.36, -0.045), Vector3(0.093, 0.26, 0.16), 6)
		"gamepad":
			shapes._box(surface, size, Vector3(0, -0.04, -0.15), Vector3(0.87, 0.74, 0.67))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.31, -0.09, 0.19), Vector3(0.21, 0.81, 0.57), side * 0.23)
			shapes._box(surface, size, Vector3(-0.29, 0.37, -0.23), Vector3(0.17, 0.23, 0.087))
			shapes._box(surface, size, Vector3(-0.29, 0.37, -0.23), Vector3(0.056, 0.25, 0.26))
			shapes._cylinder(surface, size, Vector3(0.25, 0.38, -0.25), Vector3(0.20, 0.23, 0.30), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.37, 0.07), Vector3(0.15, 0.24, 0.23), 8)
		"flight_joystick":
			shapes._box(surface, size, Vector3(0, -0.415, 0), Vector3(0.98, 0.16, 0.98))
			shapes._cylinder(surface, size, Vector3(0, -0.27, 0), Vector3(0.52, 0.17, 0.57), 8)
			_tilted_box(surface, size, shapes, Vector3(0, 0.06, 0.05), Vector3(0.27, 0.62, 0.29), -0.15)
			shapes._box(surface, size, Vector3(-0.01, 0.38, 0.04), Vector3(0.35, 0.23, 0.31))
			shapes._box(surface, size, Vector3(0, 0.23, 0.24), Vector3(0.12, 0.18, 0.13))
			shapes._cylinder(surface, size, Vector3(-0.32, -0.29, 0.28), Vector3(0.18, 0.10, 0.18), 6)
		"mini_laptop":
			shapes._box(surface, size, Vector3(0, -0.40, 0), Vector3(0.99, 0.19, 0.99))
			_tilted_box(surface, size, shapes, Vector3(0, 0.065, -0.37), Vector3(0.99, 0.84, 0.12), -0.15)
			_tilted_box(surface, size, shapes, Vector3(0, 0.075, -0.308), Vector3(0.86, 0.65, 0.025), -0.15)
			for z in [-0.22, -0.10, 0.02]:
				shapes._box(surface, size, Vector3(0, -0.28, z), Vector3(0.82, 0.075, 0.08))
			shapes._box(surface, size, Vector3(0, -0.296, 0.29), Vector3(0.34, 0.038, 0.25))
		"compact_keyboard":
			_tilted_box(surface, size, shapes, Vector3(0, -0.123, 0), Vector3(0.99, 0.64, 0.91), -0.12)
			for z in [-0.33, -0.15, 0.03, 0.21]:
				shapes._box(surface, size, Vector3(-0.12, 0.28 + z * 0.12, z), Vector3(0.67, 0.37, 0.11))
				shapes._box(surface, size, Vector3(0.35, 0.28 + z * 0.12, z), Vector3(0.18, 0.37, 0.11))
			shapes._box(surface, size, Vector3(-0.09, 0.26, 0.37), Vector3(0.43, 0.46, 0.13))
		"crt_tv_model":
			shapes._box(surface, size, Vector3(0, -0.08, -0.08), Vector3(0.99, 0.69, 0.78))
			shapes._box(surface, size, Vector3(0, -0.11, -0.40), Vector3(0.72, 0.56, 0.19))
			shapes._box(surface, size, Vector3(-0.12, -0.08, 0.33), Vector3(0.69, 0.59, 0.20))
			shapes._box(surface, size, Vector3(-0.12, -0.08, 0.43), Vector3(0.60, 0.49, 0.13))
			shapes._cylinder(surface, size, Vector3(0.34, 0.05, 0.36), Vector3(0.12, 0.13, 0.16), 6, false, true)
			shapes._box(surface, size, Vector3(0.34, -0.17, 0.34), Vector3(0.12, 0.16, 0.11))
			for x in [-0.30, 0.30]:
				shapes._box(surface, size, Vector3(x, -0.45, 0), Vector3(0.15, 0.09, 0.57))
			_beam(surface, size, shapes, Vector3(-0.05, 0.24, -0.20), Vector3(-0.27, 0.485, -0.20), 0.025, 0.04)
			_beam(surface, size, shapes, Vector3(0.05, 0.24, -0.20), Vector3(0.22, 0.46, -0.20), 0.025, 0.04)
		"wifi_router":
			shapes._box(surface, size, Vector3(0, -0.34, 0), Vector3(0.99, 0.31, 0.98))
			shapes._box(surface, size, Vector3(0, -0.16, -0.02), Vector3(0.86, 0.10, 0.87))
			for side in [-1, 1]:
				_beam(surface, size, shapes, Vector3(side * 0.36, -0.23, -0.33), Vector3(side * 0.45, 0.47, -0.33), 0.069, 0.14)
			for x in [-0.20, 0, 0.20]:
				shapes._box(surface, size, Vector3(x, -0.30, 0.46), Vector3(0.071, 0.068, 0.075))
		"usb_flash_drive":
			shapes._box(surface, size, Vector3(-0.155, -0.01, 0), Vector3(0.68, 0.96, 0.98))
			shapes._box(surface, size, Vector3(0.32, 0.02, 0), Vector3(0.35, 0.64, 0.65))
			for z in [-0.16, 0.16]:
				shapes._box(surface, size, Vector3(0.36, 0.34, z), Vector3(0.075, 0.11, 0.10))
			shapes._box(surface, size, Vector3(-0.22, 0.45, 0), Vector3(0.18, 0.092, 0.43))
		"floppy_disk":
			shapes._box(surface, size, Vector3(-0.052, -0.10, 0), Vector3(0.89, 0.78, 0.99))
			shapes._box(surface, size, Vector3(0.43, -0.10, 0.067), Vector3(0.13, 0.78, 0.85))
			shapes._box(surface, size, Vector3(0, 0.37, -0.32), Vector3(0.59, 0.24, 0.33))
			shapes._box(surface, size, Vector3(-0.13, 0.44, -0.31), Vector3(0.14, 0.11, 0.20))
			shapes._box(surface, size, Vector3(-0.04, 0.31, 0.19), Vector3(0.72, 0.13, 0.38))
		"power_strip":
			shapes._box(surface, size, Vector3(0.105, -0.09, 0), Vector3(0.78, 0.62, 0.99))
			shapes._box(surface, size, Vector3(-0.385, -0.19, -0.26), Vector3(0.22, 0.23, 0.17))
			shapes._box(surface, size, Vector3(-0.275, -0.19, -0.12), Vector3(0.043, 0.23, 0.40))
			shapes._box(surface, size, Vector3(0.39, 0.30, 0), Vector3(0.12, 0.33, 0.42))
			var rim := TorusMesh.new()
			rim.inner_radius = 0.31
			rim.outer_radius = 0.5
			rim.rings = 6
			rim.ring_segments = 3
			for x in [-0.17, -0.004, 0.16]:
				shapes._append(surface, rim, size, Vector3(x, 0.23, 0), Vector3(0.15, 0.83, 0.78))
		"aa_cell":
			shapes._cylinder(surface, size, Vector3(-0.05, 0, 0), Vector3(0.89, 0.99, 0.99), 10, true)
			shapes._cylinder(surface, size, Vector3(0.32, 0, 0), Vector3(0.18, 0.87, 0.87), 8, true)
			shapes._cylinder(surface, size, Vector3(0.44, 0, 0), Vector3(0.11, 0.47, 0.47), 8, true)
		"mini_projector":
			shapes._box(surface, size, Vector3(0, -0.06, -0.09), Vector3(0.97, 0.79, 0.79))
			shapes._cylinder(surface, size, Vector3(-0.22, -0.02, 0.35), Vector3(0.44, 0.68, 0.23), 10, false, true)
			shapes._cylinder(surface, size, Vector3(-0.22, -0.02, 0.46), Vector3(0.29, 0.49, 0.067), 8, false, true)
			for y in [-0.25, -0.09, 0.07]:
				shapes._box(surface, size, Vector3(0.26, y, 0.33), Vector3(0.28, 0.05, 0.14))
			shapes._box(surface, size, Vector3(0.28, 0.39, -0.15), Vector3(0.18, 0.21, 0.24))
		"flatbed_scanner_model":
			shapes._box(surface, size, Vector3(0, -0.385, 0), Vector3(0.99, 0.21, 0.99))
			shapes._box(surface, size, Vector3(0, -0.26, -0.075), Vector3(0.85, 0.08, 0.73))
			shapes._box(surface, size, Vector3(0, -0.213, -0.12), Vector3(0.82, 0.032, 0.085))
			_tilted_box(surface, size, shapes, Vector3(0, 0.087, -0.28), Vector3(0.97, 0.79, 0.095), 0.40)
			shapes._box(surface, size, Vector3(0.36, -0.263, 0.38), Vector3(0.13, 0.064, 0.10))
		"label_printer":
			shapes._box(surface, size, Vector3(0, -0.20, -0.08), Vector3(0.99, 0.58, 0.82))
			shapes._cylinder(surface, size, Vector3(0, 0.15, -0.10), Vector3(0.85, 0.62, 0.78), 8, true)
			shapes._box(surface, size, Vector3(0, -0.04, 0.35), Vector3(0.73, 0.15, 0.18))
			shapes._box(surface, size, Vector3(0, -0.11, 0.43), Vector3(0.40, 0.08, 0.13))
			shapes._box(surface, size, Vector3(0.31, 0.025, 0.36), Vector3(0.10, 0.075, 0.10))
		"desk_fan":
			shapes._cylinder(surface, size, Vector3(0, -0.43, 0), Vector3(0.67, 0.13, 0.97), 8)
			shapes._box(surface, size, Vector3(0, -0.22, -0.14), Vector3(0.13, 0.41, 0.22))
			shapes._cylinder(surface, size, Vector3(0, 0.12, 0.06), Vector3(0.40, 0.29, 0.56), 6, false, true)
			var guard := TorusMesh.new()
			guard.inner_radius = 0.43
			guard.outer_radius = 0.5
			guard.rings = 10
			guard.ring_segments = 3
			shapes._append(surface, guard, size, Vector3(0, 0.12, 0.36), Vector3(0.98, 1.25, 0.72), Basis(Vector3.RIGHT, PI / 2))
			var hub := Vector3(0, 0.12, 0.36)
			for angle in [0, TAU / 3, 2 * TAU / 3]:
				var direction := Vector3(cos(angle) * 0.46, sin(angle) * 0.32, 0)
				_beam(surface, size, shapes, hub + direction * 0.15, hub + direction, 0.12, 0.11)
		"robot_vacuum_model":
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.98, 0.73, 0.98), 14)
			shapes._cylinder(surface, size, Vector3(0, 0.31, -0.14), Vector3(0.31, 0.34, 0.31), 10)
			shapes._box(surface, size, Vector3(0, 0.29, 0.26), Vector3(0.26, 0.16, 0.11))
			shapes._box(surface, size, Vector3(0.27, -0.40, 0.30), Vector3(0.33, 0.14, 0.035), 0.55)
		"sewing_machine_model":
			shapes._box(surface, size, Vector3(0, -0.40, 0), Vector3(0.98, 0.18, 0.98))
			shapes._box(surface, size, Vector3(0.32, -0.095, 0), Vector3(0.28, 0.53, 0.74))
			shapes._box(surface, size, Vector3(0.025, 0.25, 0), Vector3(0.89, 0.31, 0.73))
			shapes._box(surface, size, Vector3(-0.32, 0.045, 0), Vector3(0.19, 0.27, 0.58))
			shapes._box(surface, size, Vector3(-0.32, -0.194, 0.13), Vector3(0.04, 0.23, 0.08))
			shapes._box(surface, size, Vector3(-0.32, -0.28, 0.13), Vector3(0.16, 0.050, 0.32))
			shapes._cylinder(surface, size, Vector3(0.42, 0.19, 0), Vector3(0.15, 0.30, 0.67), 8, true)
			shapes._cylinder(surface, size, Vector3(0.22, 0.45, -0.05), Vector3(0.11, 0.09, 0.23), 6)
		"desk_lamp":
			shapes._cylinder(surface, size, Vector3(-0.18, -0.42, 0), Vector3(0.61, 0.14, 0.99), 10)
			_beam(surface, size, shapes, Vector3(-0.23, -0.36, 0), Vector3(-0.21, 0.19, 0), 0.076, 0.13)
			_beam(surface, size, shapes, Vector3(-0.21, 0.19, 0), Vector3(0.19, 0.42, 0), 0.076, 0.13)
			shapes._cone(surface, size, Vector3(0.20, 0.30, 0), Vector3(0.59, 0.39, 0.88))
			shapes._cylinder(surface, size, Vector3(0.20, 0.11, 0), Vector3(0.59, 0.067, 0.88), 8)
		"clip_webcam":
			shapes._cylinder(surface, size, Vector3(0, 0.17, -0.03), Vector3(0.98, 0.63, 0.64), 8, true)
			shapes._cylinder(surface, size, Vector3(0, 0.17, 0.34), Vector3(0.44, 0.50, 0.31), 8, false, true)
			shapes._box(surface, size, Vector3(0, -0.20, 0.13), Vector3(0.67, 0.15, 0.57))
			shapes._box(surface, size, Vector3(0, -0.40, -0.18), Vector3(0.67, 0.14, 0.46))
			shapes._box(surface, size, Vector3(0, -0.25, -0.255), Vector3(0.54, 0.37, 0.24))
		"digital_multimeter":
			shapes._box(surface, size, Vector3(0, -0.10, 0), Vector3(0.99, 0.78, 0.98))
			shapes._box(surface, size, Vector3(0, 0.33, -0.28), Vector3(0.77, 0.21, 0.26))
			shapes._cylinder(surface, size, Vector3(0, 0.365, 0.08), Vector3(0.61, 0.22, 0.40), 10)
			shapes._box(surface, size, Vector3(0.12, 0.453, 0.02), Vector3(0.26, 0.07, 0.057), 0.26)
			for x in [-0.26, 0, 0.26]:
				shapes._box(surface, size, Vector3(x, 0.33, 0.39), Vector3(0.11, 0.13, 0.086))
		"game_cartridge":
			shapes._box(surface, size, Vector3(0, -0.06, -0.14), Vector3(0.99, 0.87, 0.70))
			shapes._box(surface, size, Vector3(0, -0.11, 0.30), Vector3(0.88, 0.72, 0.38))
			shapes._box(surface, size, Vector3(0, 0.42, -0.15), Vector3(0.72, 0.15, 0.46))
			shapes._box(surface, size, Vector3(0, -0.12, 0.465), Vector3(0.73, 0.35, 0.064))
			for x in [-0.29, -0.15, 0, 0.15, 0.29]:
				shapes._box(surface, size, Vector3(x, 0.065, 0.42), Vector3(0.05, 0.08, 0.14))
		"hard_disk":
			shapes._box(surface, size, Vector3(0, -0.24, 0), Vector3(0.99, 0.51, 0.99))
			shapes._cylinder(surface, size, Vector3(0, 0.08, -0.14), Vector3(0.88, 0.27, 0.66), 12)
			shapes._cylinder(surface, size, Vector3(0, 0.27, -0.14), Vector3(0.25, 0.23, 0.19), 8)
			shapes._cylinder(surface, size, Vector3(0.33, 0.17, 0.34), Vector3(0.25, 0.36, 0.18), 6)
			shapes._box(surface, size, Vector3(0.24, 0.30, 0.23), Vector3(0.09, 0.19, 0.32), 0.65)
			shapes._box(surface, size, Vector3(-0.26, 0.05, 0.47), Vector3(0.33, 0.20, 0.054))
		"belt_pager":
			shapes._box(surface, size, Vector3(0, 0, 0.08), Vector3(0.99, 0.85, 0.71))
			shapes._box(surface, size, Vector3(-0.02, 0.12, 0.445), Vector3(0.69, 0.26, 0.10))
			shapes._box(surface, size, Vector3(0.24, -0.22, 0.43), Vector3(0.21, 0.18, 0.13))
			shapes._box(surface, size, Vector3(0, -0.04, -0.37), Vector3(0.55, 0.67, 0.18))
			shapes._box(surface, size, Vector3(0.27, 0.44, 0.12), Vector3(0.24, 0.08, 0.43))
		"desktop_trackball":
			shapes._box(surface, size, Vector3(0, -0.28, 0), Vector3(0.96, 0.42, 0.98))
			var ball := SphereMesh.new()
			ball.radial_segments = 8
			ball.rings = 3
			shapes._append(surface, ball, size, Vector3(-0.14, 0.11, 0.02), Vector3(0.61, 0.76, 0.77))
			shapes._box(surface, size, Vector3(0.36, 0.01, 0.22), Vector3(0.21, 0.17, 0.38))
			shapes._box(surface, size, Vector3(0.36, 0.02, -0.23), Vector3(0.21, 0.19, 0.35))
		"toy_cash_register":
			shapes._box(surface, size, Vector3(0, -0.31, 0), Vector3(1, 0.35, 0.98))
			shapes._box(surface, size, Vector3(0, -0.29, 0.455), Vector3(0.76, 0.20, 0.08))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.05, 0.06), Vector3(0.91, 0.30, 0.74), Basis(Vector3.RIGHT, 0.18))
			shapes._box(surface, size, Vector3(0.24, 0.16, -0.27), Vector3(0.09, 0.37, 0.13))
			shapes._box(surface, size, Vector3(0.20, 0.37, -0.25), Vector3(0.57, 0.23, 0.24))
			shapes._box(surface, size, Vector3(-0.22, 0.09, 0.22), Vector3(0.30, 0.08, 0.31))
		"handheld_barcode_reader":
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.10, -0.04), Vector3(0.43, 0.73, 0.39), Basis(Vector3.RIGHT, 0.29))
			shapes._box(surface, size, Vector3(0, 0.29, 0.07), Vector3(0.97, 0.38, 0.84))
			shapes._box(surface, size, Vector3(0, 0.32, 0.44), Vector3(0.77, 0.24, 0.085))
			shapes._box(surface, size, Vector3(0, 0.03, 0.22), Vector3(0.25, 0.16, 0.14))
		"desktop_card_terminal":
			shapes._box(surface, size, Vector3(0, -0.13, 0), Vector3(0.98, 0.61, 1))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.11, -0.13), Vector3(0.92, 0.48, 0.63), Basis(Vector3.RIGHT, 0.20))
			shapes._box(surface, size, Vector3(0, 0.37, -0.24), Vector3(0.72, 0.08, 0.29))
			for x in [-0.24, 0.0, 0.24]:
				shapes._box(surface, size, Vector3(x, 0.195, 0.26), Vector3(0.18, 0.1, 0.22))
		"memory_module":
			shapes._box(surface, size, Vector3(0, 0.03, 0), Vector3(0.99, 0.80, 0.45))
			for x in [-0.32, -0.11, 0.11, 0.32]:
				shapes._box(surface, size, Vector3(x, 0.08, 0.29), Vector3(0.17, 0.45, 0.40))
			shapes._box(surface, size, Vector3(-0.277, -0.40, 0), Vector3(0.44, 0.15, 0.39))
			shapes._box(surface, size, Vector3(0.245, -0.40, 0), Vector3(0.49, 0.15, 0.39))
		"dip_integrated_circuit":
			shapes._box(surface, size, Vector3(0, 0.16, 0), Vector3(0.97, 0.60, 0.59))
			for side in [-1, 1]:
				for x in [-0.38, -0.19, 0, 0.19, 0.38]:
					shapes._append(surface, BoxMesh.new(), size, Vector3(x, -0.08, side * 0.36), Vector3(0.043, 0.64, 0.22), Basis(Vector3.RIGHT, side * 0.22))
		"rotary_resistance_decade_box":
			shapes._box(surface, size, Vector3(0, -0.22, 0), Vector3(0.99, 0.55, 0.99))
			shapes._box(surface, size, Vector3(0, 0.08, 0), Vector3(0.91, 0.12, 0.91))
			for x in [-0.34, -0.115, 0.115, 0.34]:
				shapes._cylinder(surface, size, Vector3(x, 0.21, 0.09), Vector3(0.16, 0.20, 0.27), 8)
				shapes._box(surface, size, Vector3(x, 0.37, 0.09), Vector3(0.08, 0.14, 0.21), x * 2.8)
			for x in [-0.31, 0.31]:
				shapes._cylinder(surface, size, Vector3(x, 0.26, -0.30), Vector3(0.103, 0.29, 0.16), 6)
		"mini_satellite_dish":
			shapes._box(surface, size, Vector3(0, -0.43, 0), Vector3(0.83, 0.12, 0.93))
			shapes._cylinder(surface, size, Vector3(0, -0.18, -0.11), Vector3(0.15, 0.52, 0.15), 6)
			var dish := CylinderMesh.new()
			dish.height = 1.0
			dish.top_radius = 0.50
			dish.bottom_radius = 0.31
			dish.radial_segments = 9
			dish.rings = 0
			shapes._append(surface, dish, size, Vector3(0, 0.12, -0.14), Vector3(1, 0.21, 0.8), Basis(Vector3.RIGHT, 0.93))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.12, 0.23), Vector3(0.063, 0.076, 0.44), Basis(Vector3.RIGHT, -0.36))
			shapes._box(surface, size, Vector3(0, 0.23, 0.39), Vector3(0.18, 0.16, 0.18))
		"telephone_splitter":
			shapes._box(surface, size, Vector3(0, -0.02, -0.07), Vector3(0.96, 0.86, 0.84))
			shapes._box(surface, size, Vector3(0, 0.07, 0.43), Vector3(0.057, 0.70, 0.13))
			for x in [-0.26, 0.26]:
				shapes._box(surface, size, Vector3(x, 0.34, 0.41), Vector3(0.35, 0.19, 0.17))
			shapes._box(surface, size, Vector3(0, 0.10, -0.44), Vector3(0.33, 0.41, 0.11))
		_:
			return false
	return true

static func _tilted_box(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, pitch: float) -> void:
	shapes._append(surface, BoxMesh.new(), size, center, scale, Basis(Vector3.RIGHT, pitch))

static func _beam(surface: SurfaceTool, size: Vector3, shapes: Script, start: Vector3, end: Vector3, width: float, depth: float) -> void:
	var direction := end - start
	var along := direction.normalized()
	var across := along.cross(Vector3.BACK)
	shapes._append(surface, BoxMesh.new(), size, (start + end) * 0.5, Vector3(width, direction.length(), depth), Basis(across, along, Vector3.BACK))
