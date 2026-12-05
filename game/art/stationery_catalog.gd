extends RefCounted

const ITEMS := [
	{"type": "spiral_notebook", "name": "Блокнот на спирали", "size_m": Vector3(0.17, 0.016, 0.11), "mass_kg": 0.13},
	{"type": "clipboard", "name": "Планшет с зажимом", "size_m": Vector3(0.22, 0.023, 0.16), "mass_kg": 0.16},
	{"type": "ring_binder", "name": "Папка на кольцах", "size_m": Vector3(0.23, 0.047, 0.17), "mass_kg": 0.24},
	{"type": "envelope", "name": "Почтовый конверт", "size_m": Vector3(0.16, 0.007, 0.11), "mass_kg": 0.007},
	{"type": "index_card_box", "name": "Коробка для карточек", "size_m": Vector3(0.142, 0.104, 0.115), "mass_kg": 0.25},
	{"type": "desk_calendar", "name": "Настольный календарь", "size_m": Vector3(0.17, 0.11, 0.064), "mass_kg": 0.082},
	{"type": "tape_dispenser", "name": "Диспенсер скотча", "size_m": Vector3(0.147, 0.076, 0.05), "mass_kg": 0.32},
	{"type": "hole_punch", "name": "Дырокол", "size_m": Vector3(0.113, 0.066, 0.084), "mass_kg": 0.26},
	{"type": "staple_remover", "name": "Антистеплер", "size_m": Vector3(0.052, 0.038, 0.022), "mass_kg": 0.019},
	{"type": "binder_clip", "name": "Зажим для бумаг", "size_m": Vector3(0.043, 0.049, 0.021), "mass_kg": 0.011},
	{"type": "paper_clip", "name": "Канцелярская скрепка", "size_m": Vector3(0.042, 0.004, 0.019), "mass_kg": 0.002},
	{"type": "push_pin", "name": "Канцелярская кнопка", "size_m": Vector3(0.012, 0.023, 0.012), "mass_kg": 0.002},
	{"type": "pencil_sharpener", "name": "Точилка с ручкой", "size_m": Vector3(0.095, 0.092, 0.053), "mass_kg": 0.13},
	{"type": "drawing_compass", "name": "Циркуль", "size_m": Vector3(0.101, 0.014, 0.15), "mass_kg": 0.041},
	{"type": "protractor", "name": "Транспортир", "size_m": Vector3(0.13, 0.006, 0.066), "mass_kg": 0.015},
	{"type": "highlighter", "name": "Текстовыделитель", "size_m": Vector3(0.117, 0.018, 0.027), "mass_kg": 0.017},
	{"type": "fountain_pen", "name": "Перьевая ручка", "size_m": Vector3(0.146, 0.015, 0.015), "mass_kg": 0.019},
	{"type": "ink_bottle", "name": "Флакон чернил", "size_m": Vector3(0.06, 0.068, 0.052), "mass_kg": 0.13},
	{"type": "correction_tape", "name": "Корректирующая лента", "size_m": Vector3(0.082, 0.020, 0.042), "mass_kg": 0.019},
	{"type": "watercolor_set", "name": "Набор акварели", "size_m": Vector3(0.181, 0.014, 0.094), "mass_kg": 0.098},
	{"type": "palette_knife", "name": "Мастихин", "size_m": Vector3(0.175, 0.016, 0.035), "mass_kg": 0.023},
	{"type": "printmaking_brayer", "name": "Валик для линогравюры", "size_m": Vector3(0.12, 0.045, 0.144), "mass_kg": 0.13},
	{"type": "paint_tube", "name": "Тюбик краски", "size_m": Vector3(0.102, 0.022, 0.043), "mass_kg": 0.043},
	{"type": "tabletop_easel", "name": "Настольный мольберт", "size_m": Vector3(0.147, 0.234, 0.127), "mass_kg": 0.19},
	{"type": "lettering_stencil", "name": "Трафарет для букв", "size_m": Vector3(0.155, 0.004, 0.071), "mass_kg": 0.016},
	{"type": "desk_bell", "name": "Настольный звонок", "size_m": Vector3(0.082, 0.057, 0.082), "mass_kg": 0.13},
	{"type": "paper_trimmer", "name": "Резак для бумаги", "size_m": Vector3(0.254, 0.075, 0.181), "mass_kg": 0.34},
	{"type": "document_wallet", "name": "Папка на резинке", "size_m": Vector3(0.218, 0.038, 0.154), "mass_kg": 0.091},
	{"type": "rocker_blotter", "name": "Пресс-папье с промокашкой", "size_m": Vector3(0.114, 0.064, 0.056), "mass_kg": 0.13},
	{"type": "desktop_file_sorter", "name": "Подставка для документов", "size_m": Vector3(0.166, 0.114, 0.111), "mass_kg": 0.20},
	{"type": "school_abacus", "name": "Деревянные счёты", "size_m": Vector3(0.176, 0.145, 0.032), "mass_kg": 0.128},
	{"type": "mini_school_globe", "name": "Настольный мини-глобус", "size_m": Vector3(0.104, 0.158, 0.106), "mass_kg": 0.107},
	{"type": "mini_newton_cradle", "name": "Маятник Ньютона", "size_m": Vector3(0.133, 0.131, 0.086), "mass_kg": 0.135},
	{"type": "classroom_hourglass", "name": "Школьные песочные часы", "size_m": Vector3(0.078, 0.122, 0.079), "mass_kg": 0.093},
	{"type": "classroom_optical_prism", "name": "Оптическая учебная призма", "size_m": Vector3(0.082, 0.071, 0.059), "mass_kg": 0.112},
	{"type": "test_tube_rack_model", "name": "Учебный штатив с пробирками", "size_m": Vector3(0.149, 0.124, 0.062), "mass_kg": 0.096},
	{"type": "graduated_measuring_cylinder", "name": "Мензурка на подставке", "size_m": Vector3(0.059, 0.147, 0.057), "mass_kg": 0.07},
	{"type": "two_pan_balance_model", "name": "Модель равноплечих весов", "size_m": Vector3(0.184, 0.135, 0.083), "mass_kg": 0.15},
	{"type": "physics_tuning_fork", "name": "Камертон для опытов", "size_m": Vector3(0.067, 0.141, 0.028), "mass_kg": 0.044},
	{"type": "classroom_horseshoe_magnet", "name": "Учебный подковообразный магнит", "size_m": Vector3(0.094, 0.105, 0.026), "mass_kg": 0.076},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"spiral_notebook":
			shapes._box(surface, size, Vector3(0, -0.07, 0.055), Vector3(0.94, 0.68, 0.84))
			for y in [-0.43, 0.29]:
				shapes._box(surface, size, Vector3(0, y, 0.04), Vector3(0.99, 0.13, 0.88))
			var loop := TorusMesh.new()
			loop.inner_radius = 0.29
			loop.outer_radius = 0.5
			loop.rings = 8
			loop.ring_segments = 5
			for binding in 6:
				shapes._append(surface, loop, size, Vector3(-0.4 + binding * 0.16, 0.045, -0.345), Vector3(0.87, 0.18, 0.30), Basis(Vector3.BACK, PI / 2))
		"clipboard":
			shapes._box(surface, size, Vector3(0, -0.32, 0), Vector3(1, 0.33, 1))
			shapes._box(surface, size, Vector3(0.08, -0.095, 0), Vector3(0.76, 0.12, 0.83))
			shapes._box(surface, size, Vector3(-0.38, 0.02, 0), Vector3(0.17, 0.38, 0.58))
			shapes._box(surface, size, Vector3(-0.40, 0.31, 0), Vector3(0.11, 0.28, 0.69))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(-0.37, 0.45, side * 0.25), Vector3(0.05, 0.08, 0.065), 6)
		"ring_binder":
			shapes._box(surface, size, Vector3(0, -0.425, 0), Vector3(0.99, 0.14, 0.99))
			shapes._box(surface, size, Vector3(-0.18, -0.15, -0.422), Vector3(0.63, 0.47, 0.14))
			shapes._box(surface, size, Vector3(0, -0.19, 0.28), Vector3(0.88, 0.30, 0.34))
			var ring := TorusMesh.new()
			ring.inner_radius = 0.31
			ring.outer_radius = 0.5
			ring.rings = 8
			ring.ring_segments = 5
			for x in [-0.32, 0, 0.32]:
				shapes._append(surface, ring, size, Vector3(x, 0.04, -0.09), Vector3(0.88, 0.19, 0.79), Basis(Vector3.BACK, PI / 2))
		"envelope":
			shapes._box(surface, size, Vector3(0, -0.18, 0), Vector3(0.98, 0.60, 0.97))
			_prism(surface, size, shapes, [Vector2(-0.48, -0.48), Vector2(0.48, -0.48), Vector2(0.04, 0.24), Vector2(-0.04, 0.24)], 0.085, 0.34)
			for side in [-1, 1]:
				_band(surface, size, shapes, [Vector2(side * 0.45, 0.44), Vector2(side * 0.16, 0.06)], 0.16, 0.035, 0.17)
			shapes._cylinder(surface, size, Vector3(0, 0.33, 0.16), Vector3(0.11, 0.29, 0.15), 8)
		"index_card_box":
			shapes._box(surface, size, Vector3(0, -0.40, 0), Vector3(0.99, 0.18, 0.99))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.45, -0.11, 0), Vector3(0.09, 0.70, 0.89))
			shapes._box(surface, size, Vector3(0, -0.11, -0.44), Vector3(0.88, 0.70, 0.10))
			shapes._box(surface, size, Vector3(0, -0.19, 0.44), Vector3(0.88, 0.53, 0.10))
			for card in 3:
				var z := -0.26 + card * 0.23
				shapes._box(surface, size, Vector3(0, 0.01, z), Vector3(0.80, 0.71, 0.051))
				shapes._box(surface, size, Vector3(-0.24 + card * 0.24, 0.41, z), Vector3(0.21, 0.13, 0.051))
		"desk_calendar":
			_panel(surface, size, shapes, Vector3(0, -0.43, 0.45), Vector3(0, 0.43, 0), 0.96, 0.045)
			_panel(surface, size, shapes, Vector3(0, -0.43, -0.45), Vector3(0, 0.43, 0), 0.96, 0.045)
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.96, 0.07, 0.93))
			shapes._cylinder(surface, size, Vector3(0, 0.43, 0), Vector3(0.98, 0.12, 0.14), 8, true)
			for row in 2:
				for column in 5:
					var z := 0.25 + row * 0.145
					shapes._box(surface, size, Vector3(-0.31 + column * 0.155, 0.485 - 1.91 * z, z), Vector3(0.08, 0.067, 0.043))
		"tape_dispenser":
			shapes._box(surface, size, Vector3(0, -0.40, 0), Vector3(0.99, 0.19, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.22, -0.13, side * 0.39), Vector3(0.40, 0.44, 0.18))
			var roll := TorusMesh.new()
			roll.inner_radius = 0.25
			roll.outer_radius = 0.5
			roll.rings = 10
			roll.ring_segments = 6
			shapes._append(surface, roll, size, Vector3(-0.22, 0.14, 0), Vector3(0.49, 1.22, 0.68), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(-0.22, 0.14, 0), Vector3(0.14, 0.19, 0.88), 8, false, true)
			shapes._box(surface, size, Vector3(0.37, -0.21, 0), Vector3(0.24, 0.26, 0.83))
			for tooth in 5:
				shapes._cone(surface, size, Vector3(0.46, -0.044, -0.29 + tooth * 0.145), Vector3(0.06, 0.11, 0.07))
		"hole_punch":
			shapes._box(surface, size, Vector3(0, -0.37, 0), Vector3(0.98, 0.24, 0.99))
			var handle := BoxMesh.new()
			shapes._append(surface, handle, size, Vector3(0, 0.22, -0.08), Vector3(0.89, 0.22, 0.78), Basis(Vector3.RIGHT, 0.30))
			shapes._box(surface, size, Vector3(0, -0.06, -0.37), Vector3(0.85, 0.45, 0.22))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.30, -0.01, 0.16), Vector3(0.18, 0.50, 0.24), 8)
				shapes._cylinder(surface, size, Vector3(side * 0.30, -0.24, 0.16), Vector3(0.093, 0.22, 0.123), 6)
		"staple_remover":
			var grip := BoxMesh.new()
			for side in [-1, 1]:
				shapes._append(surface, grip, size, Vector3(-0.18, side * 0.28, 0), Vector3(0.58, 0.24, 0.95), Basis(Vector3.BACK, side * 0.31))
				shapes._box(surface, size, Vector3(0.14, side * 0.19, 0), Vector3(0.24, 0.13, 0.82))
				for z in [-0.29, 0.29]:
					shapes._cone(surface, size, Vector3(0.35, side * 0.13, z), Vector3(0.29, 0.19, 0.18), true)
			shapes._cylinder(surface, size, Vector3(-0.33, 0, 0), Vector3(0.22, 0.31, 0.97), 8, false, true)
		"binder_clip":
			var jaw := BoxMesh.new()
			for side in [-1, 1]:
				shapes._append(surface, jaw, size, Vector3(0, -0.27, side * 0.21), Vector3(0.98, 0.38, 0.095), Basis(Vector3.RIGHT, side * 0.81))
				shapes._append(surface, jaw, size, Vector3(0, 0.11, side * 0.27), Vector3(0.64, 0.08, 0.11), Basis.IDENTITY)
				for x in [-0.28, 0.28]:
					shapes._append(surface, jaw, size, Vector3(x, 0.29, side * 0.23), Vector3(0.074, 0.35, 0.11), Basis(Vector3.RIGHT, side * -0.22))
				shapes._box(surface, size, Vector3(0, 0.455, side * 0.19), Vector3(0.59, 0.079, 0.11))
			shapes._box(surface, size, Vector3(0, -0.075, 0), Vector3(0.96, 0.090, 0.72))
		"paper_clip":
			_band(surface, size, shapes, [
				Vector2(0.24, 0.40), Vector2(-0.27, 0.40), Vector2(-0.39, 0.28),
				Vector2(-0.42, 0), Vector2(-0.38, -0.28), Vector2(-0.27, -0.40),
				Vector2(0.26, -0.40), Vector2(0.38, -0.25), Vector2(0.42, -0.01),
				Vector2(0.34, 0.13), Vector2(-0.23, 0.13),
			], 0, 0.117, 0.72)
		"push_pin":
			shapes._cone(surface, size, Vector3(0, -0.25, 0), Vector3(0.24, 0.48, 0.24), false, true)
			shapes._cylinder(surface, size, Vector3(0, 0.035, 0), Vector3(1, 0.13, 1), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.23, 0), Vector3(0.46, 0.29, 0.46), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.42, 0), Vector3(0.80, 0.14, 0.80), 10)
		"pencil_sharpener":
			shapes._box(surface, size, Vector3(-0.15, 0.12, -0.035), Vector3(0.66, 0.73, 0.89))
			shapes._box(surface, size, Vector3(-0.15, -0.35, 0), Vector3(0.63, 0.28, 0.92))
			var inlet := TorusMesh.new()
			inlet.inner_radius = 0.25
			inlet.outer_radius = 0.5
			inlet.rings = 10
			inlet.ring_segments = 5
			shapes._append(surface, inlet, size, Vector3(-0.16, 0.16, 0.445), Vector3(0.31, 0.34, 0.29), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(0.22, 0.15, 0), Vector3(0.12, 0.18, 0.30), 8, true)
			shapes._box(surface, size, Vector3(0.29, -0.03, 0), Vector3(0.085, 0.46, 0.13))
			shapes._cylinder(surface, size, Vector3(0.40, -0.23, 0), Vector3(0.19, 0.19, 0.31), 8, true)
		"drawing_compass":
			for side in [-1, 1]:
				_band(surface, size, shapes, [Vector2(0, -0.28), Vector2(side * 0.34, 0.30)], 0, 0.14, 0.58)
				_band(surface, size, shapes, [Vector2(side * 0.34, 0.30), Vector2(side * 0.44, 0.46)], 0, 0.055, 0.35)
			shapes._cylinder(surface, size, Vector3(0, 0.03, -0.28), Vector3(0.31, 0.89, 0.20), 8)
			shapes._box(surface, size, Vector3(0, 0, -0.414), Vector3(0.10, 0.75, 0.17))
			shapes._box(surface, size, Vector3(0.38, 0.30, 0.30), Vector3(0.17, 0.36, 0.12))
		"protractor":
			var arc := PackedVector2Array()
			for step in 13:
				var angle := PI * step / 12.0
				arc.append(Vector2(0.49 * cos(angle), 0.42 - 0.91 * sin(angle)))
			for step in range(12, -1, -1):
				var angle := PI * step / 12.0
				arc.append(Vector2(0.34 * cos(angle), 0.42 - 0.64 * sin(angle)))
			_prism(surface, size, shapes, arc, -0.42, 0.23)
			shapes._box(surface, size, Vector3(0, -0.1, 0.405), Vector3(0.98, 0.64, 0.18))
			for step in range(1, 12):
				var angle := PI * step / 12.0
				var outer := Vector2(0.46 * cos(angle), 0.42 - 0.845 * sin(angle))
				var inner := Vector2(0.38 * cos(angle), 0.42 - 0.71 * sin(angle))
				_band(surface, size, shapes, [inner, outer], 0.30, 0.021, 0.17)
		"highlighter":
			shapes._box(surface, size, Vector3(-0.13, 0, 0), Vector3(0.72, 0.91, 0.93))
			shapes._box(surface, size, Vector3(0.28, 0, 0), Vector3(0.13, 0.62, 0.65))
			_prism(surface, size, shapes, [Vector2(0.33, -0.30), Vector2(0.485, -0.30), Vector2(0.398, 0.29), Vector2(0.33, 0.29)], -0.21, 0.21)
			shapes._box(surface, size, Vector3(-0.34, 0.42, 0.18), Vector3(0.28, 0.14, 0.20))
		"fountain_pen":
			shapes._cylinder(surface, size, Vector3(-0.16, 0, 0), Vector3(0.66, 0.92, 0.95), 10, true)
			shapes._cylinder(surface, size, Vector3(0.21, 0, 0), Vector3(0.14, 0.74, 0.80), 8, true)
			_prism(surface, size, shapes, [Vector2(0.27, -0.30), Vector2(0.35, -0.28), Vector2(0.49, 0), Vector2(0.35, 0.28), Vector2(0.27, 0.30)], -0.09, 0.24)
			shapes._box(surface, size, Vector3(-0.29, 0.44, 0), Vector3(0.28, 0.1, 0.26))
		"ink_bottle":
			shapes._box(surface, size, Vector3(0, -0.20, 0), Vector3(0.99, 0.55, 0.98))
			shapes._cylinder(surface, size, Vector3(0, 0.09, 0), Vector3(0.65, 0.15, 0.67), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.31, 0), Vector3(0.57, 0.35, 0.61), 10)
			shapes._box(surface, size, Vector3(0, -0.17, 0.479), Vector3(0.57, 0.31, 0.04))
		"correction_tape":
			shapes._cylinder(surface, size, Vector3(-0.16, 0, 0), Vector3(0.65, 0.84, 0.98), 12)
			_prism(surface, size, shapes, [Vector2(-0.13, -0.44), Vector2(0.43, -0.13), Vector2(0.48, 0.035), Vector2(0.24, 0.23), Vector2(-0.13, 0.41)], -0.38, 0.38)
			shapes._box(surface, size, Vector3(0.45, 0, -0.046), Vector3(0.09, 0.49, 0.18))
			shapes._cylinder(surface, size, Vector3(-0.18, 0.425, 0), Vector3(0.37, 0.13, 0.52), 10)
		"watercolor_set":
			shapes._box(surface, size, Vector3(0, -0.38, 0), Vector3(0.99, 0.23, 0.99))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0, -0.06, side * 0.46), Vector3(0.98, 0.47, 0.07))
				shapes._box(surface, size, Vector3(side * 0.46, -0.06, 0), Vector3(0.07, 0.47, 0.90))
			for row in [-1, 1]:
				for column in 4:
					var center := Vector3(-0.32 + column * 0.21, 0.06, row * 0.22)
					shapes._box(surface, size, center, Vector3(0.18, 0.64, 0.36))
					shapes._cylinder(surface, size, center + Vector3(0, 0.35, 0), Vector3(0.12, 0.16, 0.24), 8)
		"palette_knife":
			shapes._cylinder(surface, size, Vector3(-0.29, -0.05, 0), Vector3(0.41, 0.88, 0.43), 8, true)
			shapes._box(surface, size, Vector3(-0.016, 0.03, 0), Vector3(0.15, 0.25, 0.145))
			shapes._box(surface, size, Vector3(0.049, 0.22, 0), Vector3(0.052, 0.51, 0.14))
			_prism(surface, size, shapes, [Vector2(0.05, -0.10), Vector2(0.24, -0.48), Vector2(0.44, -0.23), Vector2(0.49, 0), Vector2(0.44, 0.23), Vector2(0.24, 0.48), Vector2(0.05, 0.10)], 0.34, 0.47)
		"printmaking_brayer":
			shapes._cylinder(surface, size, Vector3(0, -0.025, -0.29), Vector3(0.86, 0.89, 0.41), 12, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.45, -0.025, -0.29), Vector3(0.092, 0.26, 0.12), 8, true)
				shapes._box(surface, size, Vector3(side * 0.43, 0.18, -0.14), Vector3(0.09, 0.15, 0.39))
			shapes._box(surface, size, Vector3(0, 0.18, 0.06), Vector3(0.90, 0.15, 0.14))
			shapes._cylinder(surface, size, Vector3(0, 0.18, 0.30), Vector3(0.29, 0.38, 0.38), 8, false, true)
		"paint_tube":
			var tube := CylinderMesh.new()
			tube.height = 1.0
			tube.bottom_radius = 0.50
			tube.top_radius = 0.39
			tube.radial_segments = 10
			tube.rings = 0
			shapes._append(surface, tube, size, Vector3(-0.09, 0, 0), Vector3(0.91, 0.63, 0.92), Basis(Vector3.BACK, -PI / 2))
			_prism(surface, size, shapes, [Vector2(-0.49, -0.49), Vector2(-0.33, -0.42), Vector2(-0.33, 0.42), Vector2(-0.49, 0.49)], -0.14, 0.13)
			shapes._cone(surface, size, Vector3(0.25, 0, 0), Vector3(0.18, 0.80, 0.74), true)
			shapes._cylinder(surface, size, Vector3(0.386, 0, 0), Vector3(0.215, 0.65, 0.49), 10, true)
		"tabletop_easel":
			for side in [-1, 1]:
				_beam(surface, size, shapes, Vector3(side * 0.43, -0.456, 0.37), Vector3(side * 0.085, 0.46, -0.14), 0.10)
			_beam(surface, size, shapes, Vector3(0, -0.456, -0.43), Vector3(0, 0.43, -0.13), 0.092)
			shapes._box(surface, size, Vector3(0, -0.15, 0.27), Vector3(0.96, 0.07, 0.38))
			shapes._box(surface, size, Vector3(0, 0.34, -0.105), Vector3(0.36, 0.06, 0.15))
			shapes._box(surface, size, Vector3(0, 0.11, 0.12), Vector3(0.09, 0.75, 0.10))
		"lettering_stencil":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0, 0, side * 0.42), Vector3(0.99, 0.83, 0.15))
				shapes._box(surface, size, Vector3(side * 0.46, 0, 0), Vector3(0.075, 0.83, 0.85))
			var cutouts := ["###.###.#..", "#...#...#..", "##..##..#..", "#...#...#..", "###.#...###"]
			var cell_width := 0.082
			for row in cutouts.size():
				var pattern: String = cutouts[row]
				var solid_start := 0
				for column in range(pattern.length() + 1):
					if column == pattern.length() or pattern[column] == "#":
						var run := column - solid_start
						if run > 0:
							var x := -0.451 + cell_width * (solid_start + run * 0.5)
							shapes._box(surface, size, Vector3(x, 0, -0.28 + row * 0.14), Vector3(cell_width * run, 0.83, 0.14))
						solid_start = column + 1
		"desk_bell":
			shapes._cylinder(surface, size, Vector3(0, -0.39, 0), Vector3(0.99, 0.21, 0.99), 12)
			var dome := SphereMesh.new()
			dome.is_hemisphere = true
			dome.radial_segments = 12
			dome.rings = 4
			shapes._append(surface, dome, size, Vector3(0, -0.26, 0), Vector3(0.90, 0.51, 0.90))
			shapes._cylinder(surface, size, Vector3(0, 0.26, 0), Vector3(0.14, 0.23, 0.14), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.42, 0), Vector3(0.34, 0.14, 0.34), 10)
		"paper_trimmer":
			shapes._box(surface, size, Vector3(0, -0.36, 0), Vector3(0.99, 0.27, 0.99))
			shapes._box(surface, size, Vector3(-0.39, -0.15, 0), Vector3(0.14, 0.24, 0.96))
			for x in [-0.22, -0.05, 0.12, 0.29]:
				shapes._box(surface, size, Vector3(x, -0.205, -0.05), Vector3(0.017, 0.11, 0.78))
			shapes._box(surface, size, Vector3(0.39, 0.13, 0), Vector3(0.18, 0.11, 0.92))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0.39, -0.052, side * 0.42), Vector3(0.18, 0.35, 0.10))
			shapes._box(surface, size, Vector3(0.38, 0.32, 0.18), Vector3(0.22, 0.33, 0.23))
		"document_wallet":
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.99, 0.12, 0.93))
			for z in [-0.38, -0.29, -0.20, 0.20, 0.29, 0.38]:
				shapes._box(surface, size, Vector3(0, -0.09, z), Vector3(0.88, 0.58, 0.079))
			_prism(surface, size, shapes, [Vector2(-0.49, -0.46), Vector2(0.49, -0.46), Vector2(0.49, 0.36), Vector2(0.36, 0.46), Vector2(-0.36, 0.46), Vector2(-0.49, 0.36)], 0.19, 0.34)
			for side in [-1, 1]:
				_band(surface, size, shapes, [Vector2(side * 0.22, 0.44), Vector2(side * 0.47, 0.12)], 0.37, 0.048, 0.18)
		"rocker_blotter":
			shapes._cylinder(surface, size, Vector3(0, -0.235, 0), Vector3(0.99, 0.49, 0.98), 14, false, true)
			shapes._box(surface, size, Vector3(0, 0.015, 0), Vector3(0.98, 0.16, 0.99))
			shapes._cylinder(surface, size, Vector3(0, 0.16, 0), Vector3(0.20, 0.31, 0.42), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.36, 0), Vector3(0.37, 0.26, 0.75), 10)
		"desktop_file_sorter":
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.99, 0.12, 0.99))
			for slot in 3:
				var z := 0.34 - 0.34 * slot
				var y := 0.08 + 0.18 * slot
				for side in [-1, 1]:
					_beam(surface, size, shapes, Vector3(side * 0.44, -0.39, z), Vector3(side * 0.35, y, z - 0.08), 0.05)
				shapes._box(surface, size, Vector3(0, y, z - 0.08), Vector3(0.71, 0.059, 0.06))
		"school_abacus":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, 0, 0), Vector3(0.12, 1, 0.99))
				shapes._box(surface, size, Vector3(0, side * 0.44, 0), Vector3(0.86, 0.12, 0.87))
			for row in range(5):
				var y := (row - 2) * 0.145
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(0.84, 0.024, 0.19), 6, true)
				for index in range(5):
					var x := -0.29 + index * 0.113 + (row % 3) * 0.04
					shapes._cylinder(surface, size, Vector3(x, y, 0), Vector3(0.079, 0.12, 0.63), 6, true)
		"mini_school_globe":
			var globe := SphereMesh.new()
			globe.radial_segments = 12
			globe.rings = 6
			shapes._append(surface, globe, size, Vector3(0, 0.10, 0), Vector3(0.73, 0.59, 0.73))
			shapes._cylinder(surface, size, Vector3(0, -0.43, 0), Vector3(0.83, 0.11, 0.77), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.31, 0), Vector3(0.19, 0.21, 0.16), 8)
			var meridian := TorusMesh.new()
			meridian.inner_radius = 0.44
			meridian.outer_radius = 0.5
			meridian.rings = 14
			meridian.ring_segments = 4
			shapes._append(surface, meridian, size, Vector3(0, 0.09, 0), Vector3(0.91, 0.14, 0.81), Basis(Vector3.BACK, -0.25) * Basis(Vector3.RIGHT, PI / 2))
		"mini_newton_cradle":
			shapes._box(surface, size, Vector3(0, -0.43, 0), Vector3(1, 0.12, 0.99))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(0, 0.44, side * 0.34), Vector3(0.94, 0.075, 0.08))
				for end in [-1, 1]:
					shapes._box(surface, size, Vector3(end * 0.44, 0.02, side * 0.34), Vector3(0.06, 0.86, 0.075))
			var ball := SphereMesh.new()
			ball.radial_segments = 8
			ball.rings = 4
			for i in range(5):
				var x := (i - 2) * 0.142
				shapes._append(surface, ball, size, Vector3(x, -0.22, 0), Vector3(0.142, 0.15, 0.22))
				for side in [-1, 1]:
					_beam(surface, size, shapes, Vector3(x, 0.41, side * 0.34), Vector3(x, -0.16, 0), 0.014)
		"classroom_hourglass":
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(0, side * 0.45, 0), Vector3(0.98, 0.095, 0.98), 10)
				shapes._cone(surface, size, Vector3(0, side * 0.21, 0), Vector3(0.70, 0.42, 0.70), false, side > 0)
			for index in range(3):
				var angle := TAU * index / 3.0
				shapes._cylinder(surface, size, Vector3(cos(angle) * 0.4, 0, sin(angle) * 0.4), Vector3(0.085, 0.9, 0.085), 6)
		"classroom_optical_prism":
			var prism := PrismMesh.new()
			shapes._append(surface, prism, size, Vector3(0, 0.02, 0), Vector3(0.95, 0.86, 0.95))
			shapes._box(surface, size, Vector3(0, -0.44, -0.04), Vector3(0.81, 0.1, 0.82))
		"test_tube_rack_model":
			shapes._box(surface, size, Vector3(0, -0.43, 0), Vector3(0.98, 0.13, 0.99))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, -0.19, 0), Vector3(0.1, 0.46, 0.87))
				shapes._box(surface, size, Vector3(0, 0.04, side * 0.38), Vector3(0.99, 0.08, 0.13))
			for x in [-0.28, 0, 0.28]:
				shapes._cylinder(surface, size, Vector3(x, 0.025 + x * 0.22, 0), Vector3(0.15, 0.72, 0.46), 8)
				shapes._cylinder(surface, size, Vector3(x, 0.39 + x * 0.22, 0), Vector3(0.18, 0.055, 0.51), 8)
		"graduated_measuring_cylinder":
			shapes._cylinder(surface, size, Vector3(0, -0.44, 0), Vector3(0.98, 0.1, 0.98), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(0.62, 0.84, 0.62), 12)
			shapes._cylinder(surface, size, Vector3(0, 0.43, 0), Vector3(0.68, 0.07, 0.68), 12)
			shapes._box(surface, size, Vector3(0.31, 0.425, 0), Vector3(0.18, 0.065, 0.2))
			for index in range(6):
				shapes._box(surface, size, Vector3(0, -0.26 + index * 0.111, 0.30), Vector3(0.20 + (index % 2) * 0.13, 0.017, 0.06))
		"two_pan_balance_model":
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.57, 0.11, 1))
			shapes._cylinder(surface, size, Vector3(0, -0.035, 0), Vector3(0.1, 0.73, 0.23), 8)
			shapes._box(surface, size, Vector3(0, 0.34, 0), Vector3(0.75, 0.075, 0.12))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.31, -0.16, 0), Vector3(0.36, 0.09, 0.81), 10)
				for z in [-0.29, 0.29]:
					_beam(surface, size, shapes, Vector3(side * 0.31, 0.34, 0), Vector3(side * 0.31, -0.11, z), 0.022)
		"physics_tuning_fork":
			shapes._cylinder(surface, size, Vector3(0, -0.34, 0), Vector3(0.17, 0.3, 0.76), 8)
			shapes._box(surface, size, Vector3(0, -0.16, 0), Vector3(0.40, 0.16, 0.67))
			for side in [-1, 1]:
				_beam(surface, size, shapes, Vector3(side * 0.15, -0.17, 0), Vector3(side * 0.35, 0.01, 0), 0.17)
				shapes._box(surface, size, Vector3(side * 0.35, 0.22, 0), Vector3(0.16, 0.52, 0.68))
		"classroom_horseshoe_magnet":
			var curve := [Vector3(-0.4, 0.09, 0), Vector3(-0.31, -0.26, 0), Vector3(-0.17, -0.38, 0), Vector3(0.17, -0.38, 0), Vector3(0.31, -0.26, 0), Vector3(0.4, 0.09, 0)]
			for index in range(1, curve.size()):
				_beam(surface, size, shapes, curve[index - 1], curve[index], 0.16)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.4, 0.24, 0), Vector3(0.16, 0.42, 0.16))
				shapes._box(surface, size, Vector3(side * 0.4, 0.42, 0), Vector3(0.19, 0.13, 0.24))
		_:
			return false
	return true

static func _band(surface: SurfaceTool, size: Vector3, shapes: Script, path: PackedVector2Array, y: float, width: float, height: float) -> void:
	for index in range(1, path.size()):
		var start := path[index - 1]
		var finish := path[index]
		var middle := (start + finish) * 0.5
		var direction := finish - start
		shapes._box(surface, size, Vector3(middle.x, y, middle.y), Vector3(direction.length() + width * 0.6, height, width), -direction.angle())

static func _beam(surface: SurfaceTool, size: Vector3, shapes: Script, start: Vector3, finish: Vector3, width: float) -> void:
	var direction := finish - start
	var rotation := Basis(Quaternion(Vector3.UP, direction.normalized()))
	shapes._append(surface, BoxMesh.new(), size, (start + finish) * 0.5, Vector3(width, direction.length(), width), rotation)

static func _panel(surface: SurfaceTool, size: Vector3, shapes: Script, bottom: Vector3, top: Vector3, width: float, thickness: float) -> void:
	var edge := top - bottom
	var rotation := Basis(Vector3.RIGHT, atan2(edge.z, edge.y))
	shapes._append(surface, BoxMesh.new(), size, (bottom + top) * 0.5, Vector3(width, edge.length(), thickness), rotation)

static func _prism(surface: SurfaceTool, size: Vector3, shapes: Script, outline: PackedVector2Array, bottom: float, top: float) -> void:
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	var triangles := Geometry2D.triangulate_polygon(outline)
	for index in range(0, triangles.size(), 3):
		var a := outline[triangles[index]]
		var b := outline[triangles[index + 1]]
		var c := outline[triangles[index + 2]]
		_triangle(part, _on_plane(a, top), _on_plane(b, top), _on_plane(c, top), Vector3.UP)
		_triangle(part, _on_plane(a, bottom), _on_plane(c, bottom), _on_plane(b, bottom), Vector3.DOWN)
	var orientation := -1.0 if Geometry2D.is_polygon_clockwise(outline) else 1.0
	for index in outline.size():
		var a := outline[index]
		var b := outline[(index + 1) % outline.size()]
		var edge := (b - a).normalized()
		var outward := Vector3(edge.y, 0, -edge.x) * orientation
		_triangle(part, _on_plane(a, bottom), _on_plane(b, bottom), _on_plane(b, top), outward)
		_triangle(part, _on_plane(a, bottom), _on_plane(b, top), _on_plane(a, top), outward)
	part.index()
	shapes._append(surface, part.commit(), size, Vector3.ZERO, Vector3.ONE)

static func _on_plane(point: Vector2, height: float) -> Vector3:
	return Vector3(point.x, height, point.y)

static func _triangle(part: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, normal: Vector3) -> void:
	part.set_normal(normal)
	part.add_vertex(a)
	if (b - a).cross(c - a).dot(normal) > 0.0:
		part.add_vertex(c)
		part.add_vertex(b)
	else:
		part.add_vertex(b)
		part.add_vertex(c)
