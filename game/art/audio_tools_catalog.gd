extends RefCounted

const ITEMS := [
	{"type": "studio_pop_filter", "name": "Поп-фильтр на гибкой ножке", "size_m": Vector3(0.16, 0.22, 0.06), "mass_kg": 0.13},
	{"type": "microphone_shock_mount", "name": "Подвес-паук для микрофона", "size_m": Vector3(0.13, 0.09, 0.12), "mass_kg": 0.14},
	{"type": "studio_reflection_screen", "name": "Полукруглый акустический экран", "size_m": Vector3(0.24, 0.16, 0.12), "mass_kg": 0.28},
	{"type": "turntable_record_weight", "name": "Утяжелитель для виниловой пластинки", "size_m": Vector3(0.075, 0.039, 0.075), "mass_kg": 0.18},
	{"type": "vinyl_fiber_cleaning_brush", "name": "Двухрядная щётка для винила", "size_m": Vector3(0.117, 0.038, 0.035), "mass_kg": 0.054},
	{"type": "stylus_force_scale", "name": "Весы для прижимной силы иглы", "size_m": Vector3(0.104, 0.021, 0.06), "mass_kg": 0.075},
	{"type": "behind_ear_hearing_aid", "name": "Заушный слуховой аппарат", "size_m": Vector3(0.064, 0.075, 0.025), "mass_kg": 0.023},
	{"type": "corded_music_earplugs", "name": "Пара берушей на шнурке", "size_m": Vector3(0.145, 0.031, 0.103), "mass_kg": 0.022},
	{"type": "antique_ear_trumpet", "name": "Миниатюра слуховой трубки с раструбом", "size_m": Vector3(0.105, 0.17, 0.092), "mass_kg": 0.092},
	{"type": "two_tube_stethoscope", "name": "Стетоскоп с раздвоенной трубкой", "size_m": Vector3(0.144, 0.029, 0.25), "mass_kg": 0.087},
	{"type": "stage_audio_junction_box", "name": "Сценическая коробка с аудиоразъёмами", "size_m": Vector3(0.17, 0.056, 0.093), "mass_kg": 0.22},
	{"type": "magnetic_tape_splice_block", "name": "Блок для склейки магнитной ленты", "size_m": Vector3(0.137, 0.021, 0.058), "mass_kg": 0.081},
	{"type": "film_sync_clapperboard", "name": "Кинохлопушка с поднятой планкой", "size_m": Vector3(0.19, 0.17, 0.026), "mass_kg": 0.13},
	{"type": "rocker_expression_pedal", "name": "Качающаяся педаль экспрессии", "size_m": Vector3(0.10, 0.058, 0.207), "mass_kg": 0.30},
	{"type": "spring_guitar_capo", "name": "Пружинный каподастр", "size_m": Vector3(0.10, 0.081, 0.029), "mass_kg": 0.046},
	{"type": "guitar_tuning_peg_winder", "name": "Вороток для намотки гитарных струн", "size_m": Vector3(0.069, 0.079, 0.041), "mass_kg": 0.034},
	{"type": "drum_tension_key", "name": "Т-образный ключ для настройки барабана", "size_m": Vector3(0.063, 0.061, 0.021), "mass_kg": 0.029},
	{"type": "bow_rosin_trough", "name": "Канифоль для смычка в деревянной колодке", "size_m": Vector3(0.074, 0.031, 0.041), "mass_kg": 0.045},
	{"type": "wall_guitar_yoke", "name": "Настенный кронштейн для гитары с развилкой", "size_m": Vector3(0.095, 0.099, 0.119), "mass_kg": 0.16},
	{"type": "saxophone_reed_guard", "name": "Держатель тростей саксофона с пазами", "size_m": Vector3(0.084, 0.015, 0.091), "mass_kg": 0.031},
	{"type": "trumpet_straight_mute", "name": "Сурдина для трубы с пробковыми накладками", "size_m": Vector3(0.071, 0.12, 0.073), "mass_kg": 0.105},
	{"type": "turntable_stylus_cartridge", "name": "Головка звукоснимателя с иглой", "size_m": Vector3(0.050, 0.029, 0.059), "mass_kg": 0.015},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"studio_pop_filter":
			_disc_frame(surface, size, shapes, Vector3(0, 0.15, 0), Vector3(0.93, 0.62, 0.14))
			shapes._cylinder(surface, size, Vector3(0, 0.15, 0), Vector3(0.79, 0.51, 0.039), 9, false, true)
			_bar(surface, size, shapes, Vector3(0.11, -0.13, 0), Vector3(0.24, -0.29, -0.11), 0.046)
			_bar(surface, size, shapes, Vector3(0.24, -0.29, -0.11), Vector3(0.34, -0.40, 0.02), 0.046)
			shapes._box(surface, size, Vector3(0.34, -0.43, 0.02), Vector3(0.19, 0.11, 0.38))
		"microphone_shock_mount":
			shapes._ring(surface, size, Vector3(0, 0.23, 0), Vector3(0.96, 0.52, 0.95))
			shapes._ring(surface, size, Vector3(0, -0.05, 0), Vector3(0.43, 0.29, 0.42))
			for spoke in 4:
				var angle := TAU * spoke / 4.0
				var radial := Vector3(cos(angle), 0, sin(angle))
				var offset := Vector3(-radial.z, 0, radial.x) * 0.09
				_bar(surface, size, shapes, radial * 0.40 + Vector3.UP * 0.20, radial * 0.15 + offset, 0.048)
				_bar(surface, size, shapes, radial * 0.40 + Vector3.UP * 0.20, radial * 0.15 - offset, 0.048)
			shapes._box(surface, size, Vector3(0.34, -0.24, 0), Vector3(0.19, 0.32, 0.24))
		"studio_reflection_screen":
			var panels := [
				Vector3(-0.43, 0, 0.30), Vector3(-0.32, 0, -0.11),
				Vector3(-0.13, 0, -0.34), Vector3(0.13, 0, -0.34),
				Vector3(0.32, 0, -0.11), Vector3(0.43, 0, 0.30),
			]
			for i in range(1, panels.size()):
				_panel(surface, size, shapes, panels[i - 1], panels[i], 0.86, 0.12)
			for x in [-0.38, -0.18, 0.0, 0.18, 0.38]:
				shapes._box(surface, size, Vector3(x, 0.05, 0.02 - 0.32 * (1.0 - absf(x) * 2.0)), Vector3(0.047, 0.57, 0.13))
			shapes._box(surface, size, Vector3(0, -0.45, -0.05), Vector3(0.26, 0.09, 0.67))
		"turntable_record_weight":
			shapes._cylinder(surface, size, Vector3(0, -0.30, 0), Vector3(0.92, 0.33, 0.92), 12)
			shapes._cylinder(surface, size, Vector3(0, -0.03, 0), Vector3(0.80, 0.21, 0.80), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.24, 0), Vector3(0.46, 0.34, 0.46), 8)
			shapes._ring(surface, size, Vector3(0, 0.41, 0), Vector3(0.20, 0.06, 0.20))
		"vinyl_fiber_cleaning_brush":
			shapes._box(surface, size, Vector3(0, 0.29, 0), Vector3(0.95, 0.36, 0.53))
			shapes._box(surface, size, Vector3(0, 0.02, 0), Vector3(0.91, 0.18, 0.92))
			for z in [-0.24, 0.24]:
				shapes._box(surface, size, Vector3(0, -0.23, z), Vector3(0.86, 0.40, 0.22))
		"stylus_force_scale":
			shapes._box(surface, size, Vector3(0.06, -0.08, 0), Vector3(0.84, 0.65, 0.93))
			shapes._box(surface, size, Vector3(0.22, 0.26, 0), Vector3(0.32, 0.13, 0.74))
			shapes._cylinder(surface, size, Vector3(-0.28, 0.30, 0.05), Vector3(0.40, 0.24, 0.60), 8)
			for z in [-0.15, 0.17]:
				shapes._box(surface, size, Vector3(0.40, 0.26, z), Vector3(0.10, 0.14, 0.16))
		"behind_ear_hearing_aid":
			var body := [Vector3(-0.36, -0.32, 0), Vector3(-0.30, 0.02, -0.05), Vector3(-0.19, 0.29, 0)]
			for i in range(1, body.size()):
				_bar(surface, size, shapes, body[i - 1], body[i], 0.18)
			_bar(surface, size, shapes, Vector3(-0.19, 0.29, 0), Vector3(0.14, 0.41, 0.07), 0.065)
			_bar(surface, size, shapes, Vector3(0.14, 0.41, 0.07), Vector3(0.38, 0.21, 0.13), 0.052)
			shapes._cylinder(surface, size, Vector3(0.34, 0.14, 0.13), Vector3(0.19, 0.18, 0.25), 6)
			shapes._box(surface, size, Vector3(-0.27, -0.15, 0.09), Vector3(0.13, 0.18, 0.09))
		"corded_music_earplugs":
			for x in [-0.30, 0.30]:
				shapes._cylinder(surface, size, Vector3(x, 0.02, -0.29), Vector3(0.14, 0.66, 0.17), 6)
				shapes._cylinder(surface, size, Vector3(x, 0.26, -0.29), Vector3(0.22, 0.26, 0.24), 7)
			var points := [
				Vector3(-0.30, 0, -0.29), Vector3(-0.43, 0, 0.17),
				Vector3(-0.22, 0, 0.40), Vector3(0.22, 0, 0.40),
				Vector3(0.43, 0, 0.17), Vector3(0.30, 0, -0.29),
			]
			for i in range(1, points.size()):
				_bar(surface, size, shapes, points[i - 1], points[i], 0.040)
		"antique_ear_trumpet":
			_frustum(surface, size, shapes, Vector3(0, -0.20, 0), Vector3(0.91, 0.48, 0.91), 0.16)
			shapes._ring(surface, size, Vector3(0, -0.42, 0), Vector3(0.97, 0.11, 0.97))
			_bar(surface, size, shapes, Vector3(0, 0.02, 0), Vector3(0, 0.31, 0), 0.14)
			_bar(surface, size, shapes, Vector3(0, 0.31, 0), Vector3(0.29, 0.41, 0), 0.12)
			shapes._cylinder(surface, size, Vector3(0.34, 0.41, 0), Vector3(0.19, 0.13, 0.20), 6, true)
		"two_tube_stethoscope":
			for side in [-1, 1]:
				var points := [
					Vector3(0, 0, 0.01), Vector3(side * 0.34, 0, -0.13),
					Vector3(side * 0.38, 0, -0.34), Vector3(side * 0.23, 0, -0.42),
				]
				for i in range(1, points.size()):
					_bar(surface, size, shapes, points[i - 1], points[i], 0.06)
				shapes._box(surface, size, points.back(), Vector3(0.15, 0.38, 0.09))
			_bar(surface, size, shapes, Vector3(0, 0, 0), Vector3(0.16, 0, 0.30), 0.065)
			shapes._cylinder(surface, size, Vector3(0.17, 0, 0.35), Vector3(0.35, 0.70, 0.24), 8)
		"stage_audio_junction_box":
			shapes._box(surface, size, Vector3(0, -0.05, 0), Vector3(0.92, 0.83, 0.72))
			for x in [-0.30, -0.10, 0.10, 0.30]:
				shapes._cylinder(surface, size, Vector3(x, 0.03, 0.36), Vector3(0.135, 0.48, 0.13), 7, false, true)
			for x in [-0.36, 0.36]:
				shapes._box(surface, size, Vector3(x, -0.42, 0), Vector3(0.16, 0.13, 0.94))
			shapes._cylinder(surface, size, Vector3(0, 0, -0.40), Vector3(0.19, 0.38, 0.18), 6, false, true)
		"magnetic_tape_splice_block":
			shapes._box(surface, size, Vector3(0, -0.26, 0), Vector3(0.97, 0.43, 0.92))
			for z in [-0.34, 0.34]:
				shapes._box(surface, size, Vector3(0, 0.16, z), Vector3(0.96, 0.40, 0.15))
			for x in [-0.25, 0.25]:
				shapes._box(surface, size, Vector3(x, 0.03, 0), Vector3(0.35, 0.14, 0.27), 0.32)
		"film_sync_clapperboard":
			shapes._box(surface, size, Vector3(0, -0.18, 0), Vector3(0.94, 0.56, 0.77))
			shapes._box(surface, size, Vector3(0, 0.13, 0), Vector3(0.94, 0.10, 0.84))
			_bar(surface, size, shapes, Vector3(-0.43, 0.19, 0), Vector3(0.43, 0.44, 0), 0.076, 0.83)
			for x in [-0.29, 0.0, 0.29]:
				shapes._box(surface, size, Vector3(x, -0.19, 0.39), Vector3(0.16, 0.030, 0.052))
			shapes._cylinder(surface, size, Vector3(-0.43, 0.17, 0.10), Vector3(0.093, 0.10, 0.78), 6, false, true)
		"rocker_expression_pedal":
			shapes._box(surface, size, Vector3(0, -0.34, 0), Vector3(0.94, 0.22, 0.94))
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0.10), Vector3(0.84, 0.29, 0.17), 8, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.15, 0), Vector3(0.83, 0.15, 0.83), Basis(Vector3.RIGHT, 0.36))
			for step in range(4):
				var z := -0.28 + step * 0.15
				shapes._box(surface, size, Vector3(0, 0.24 - z * 0.41, z), Vector3(0.69, 0.05, 0.032))
		"spring_guitar_capo":
			_bar(surface, size, shapes, Vector3(-0.40, 0.36, 0), Vector3(0.42, 0.38, 0), 0.14, 0.78)
			_bar(surface, size, shapes, Vector3(-0.36, 0.27, 0), Vector3(-0.22, -0.07, 0), 0.15, 0.68)
			_bar(surface, size, shapes, Vector3(-0.22, -0.07, 0), Vector3(0.32, -0.13, 0), 0.12, 0.67)
			_bar(surface, size, shapes, Vector3(-0.29, 0.26, 0), Vector3(0.05, -0.38, 0), 0.12, 0.62)
			shapes._cylinder(surface, size, Vector3(-0.26, 0.07, 0), Vector3(0.18, 0.22, 0.87), 7, false, true)
		"guitar_tuning_peg_winder":
			shapes._box(surface, size, Vector3(-0.31, 0.29, 0), Vector3(0.32, 0.27, 0.76))
			shapes._box(surface, size, Vector3(-0.33, 0.41, 0.19), Vector3(0.29, 0.15, 0.23))
			shapes._box(surface, size, Vector3(-0.33, 0.41, -0.19), Vector3(0.29, 0.15, 0.23))
			_bar(surface, size, shapes, Vector3(-0.29, 0.17, 0), Vector3(0.29, -0.16, 0), 0.15, 0.53)
			shapes._cylinder(surface, size, Vector3(0.30, -0.30, 0), Vector3(0.31, 0.32, 0.70), 8)
		"drum_tension_key":
			shapes._cylinder(surface, size, Vector3(0, 0.33, 0), Vector3(0.91, 0.18, 0.68), 7, true)
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(0.22, 0.54, 0.64), 7)
			shapes._box(surface, size, Vector3(0, -0.33, 0), Vector3(0.30, 0.31, 0.78))
			shapes._box(surface, size, Vector3(0, -0.45, 0), Vector3(0.18, 0.07, 0.58))
		"bow_rosin_trough":
			shapes._box(surface, size, Vector3(0, -0.32, 0), Vector3(0.96, 0.31, 0.93))
			for z in [-0.35, 0.35]:
				shapes._box(surface, size, Vector3(0, -0.08, z), Vector3(0.96, 0.24, 0.21))
			shapes._cylinder(surface, size, Vector3(0, 0.14, 0), Vector3(0.73, 0.53, 0.64), 8, true)
		"wall_guitar_yoke":
			shapes._box(surface, size, Vector3(0, -0.01, -0.39), Vector3(0.91, 0.91, 0.17))
			shapes._box(surface, size, Vector3(0, -0.20, -0.13), Vector3(0.59, 0.15, 0.40))
			for x in [-0.30, 0.30]:
				_bar(surface, size, shapes, Vector3(x, -0.20, -0.12), Vector3(x, -0.11, 0.33), 0.15)
				_bar(surface, size, shapes, Vector3(x, -0.11, 0.33), Vector3(x, 0.13, 0.41), 0.13)
		"saxophone_reed_guard":
			shapes._box(surface, size, Vector3(0, -0.26, 0), Vector3(0.95, 0.31, 0.92))
			for x in [-0.39, 0.0, 0.39]:
				shapes._box(surface, size, Vector3(x, 0.04, 0), Vector3(0.092, 0.44, 0.89))
			for z in [-0.34, 0.34]:
				shapes._box(surface, size, Vector3(0, 0.23, z), Vector3(0.91, 0.35, 0.14))
		"trumpet_straight_mute":
			_frustum(surface, size, shapes, Vector3(0, -0.06, 0), Vector3(0.91, 0.73, 0.91), 0.29)
			shapes._cylinder(surface, size, Vector3(0, 0.38, 0), Vector3(0.28, 0.20, 0.28), 8)
			for step in range(3):
				var angle := TAU * step / 3.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.19, 0.22, sin(angle) * 0.19), Vector3(0.12, 0.22, 0.085), -angle)
		"turntable_stylus_cartridge":
			shapes._box(surface, size, Vector3(0, 0.17, -0.11), Vector3(0.66, 0.47, 0.64))
			shapes._box(surface, size, Vector3(0, 0.38, -0.18), Vector3(0.95, 0.16, 0.54))
			shapes._box(surface, size, Vector3(0, -0.09, 0.15), Vector3(0.54, 0.26, 0.47))
			_bar(surface, size, shapes, Vector3(0, -0.16, 0.16), Vector3(0, -0.42, 0.37), 0.075)
			for x in [-0.20, 0.20]:
				shapes._cylinder(surface, size, Vector3(x, 0.10, -0.39), Vector3(0.10, 0.15, 0.17), 5, false, true)
		_:
			return false
	return true

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector3, to: Vector3, width: float, depth := -1.0) -> void:
	var direction := to - from
	var basis := Basis(Quaternion(Vector3.UP, direction.normalized()))
	shapes._append(surface, BoxMesh.new(), size, (from + to) * 0.5, Vector3(width, direction.length(), width if depth < 0 else depth), basis)

static func _panel(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector3, to: Vector3, height: float, depth: float) -> void:
	var direction := to - from
	var rotation := Basis(Vector3.UP, -atan2(direction.z, direction.x))
	shapes._append(surface, BoxMesh.new(), size, (from + to) * 0.5, Vector3(direction.length() + 0.012, height, depth), rotation)

static func _disc_frame(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.40
	mesh.outer_radius = 0.50
	mesh.rings = 10
	mesh.ring_segments = 4
	shapes._append(surface, mesh, size, center, Vector3(scale.x, scale.z, scale.y), Basis(Vector3.RIGHT, PI / 2.0))

static func _frustum(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, top_radius: float) -> void:
	var mesh := CylinderMesh.new()
	mesh.top_radius = top_radius
	mesh.bottom_radius = 0.50
	mesh.height = 1.0
	mesh.radial_segments = 8
	mesh.rings = 0
	shapes._append(surface, mesh, size, center, scale)
