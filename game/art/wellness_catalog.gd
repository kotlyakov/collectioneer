extends RefCounted

const ITEMS := [
	{"type": "manual_wheelchair_model", "name": "Миниатюра ручной коляски с подножками", "size_m": Vector3(0.152, 0.175, 0.191), "mass_kg": 0.18},
	{"type": "seated_rollator_model", "name": "Миниатюра роллатора с сиденьем", "size_m": Vector3(0.145, 0.195, 0.132), "mass_kg": 0.147},
	{"type": "forearm_crutch_model", "name": "Миниатюра подлокотного костыля", "size_m": Vector3(0.068, 0.213, 0.056), "mass_kg": 0.053},
	{"type": "segmented_white_cane_model", "name": "Миниатюра белой трости с шаровым наконечником", "size_m": Vector3(0.027, 0.229, 0.033), "mass_kg": 0.021, "color": Color("#edeae1")},
	{"type": "ribbed_threshold_ramp", "name": "Ребристый пороговый пандус", "size_m": Vector3(0.183, 0.052, 0.143), "mass_kg": 0.199},
	{"type": "shower_chair_model", "name": "Миниатюра стула для душа с прорезями", "size_m": Vector3(0.13, 0.168, 0.138), "mass_kg": 0.123},
	{"type": "padded_bedside_rail_model", "name": "Миниатюра прикроватного поручня", "size_m": Vector3(0.124, 0.142, 0.12), "mass_kg": 0.11},
	{"type": "large_grip_key_turner", "name": "Увеличенная рукоятка для поворота ключа", "size_m": Vector3(0.078, 0.022, 0.114), "mass_kg": 0.052},
	{"type": "nose_cutout_drinking_cup", "name": "Стакан с вырезом для носа", "size_m": Vector3(0.071, 0.103, 0.073), "mass_kg": 0.041},
	{"type": "rigid_leg_lifter_strap", "name": "Ремень для переноса ноги с петлями", "size_m": Vector3(0.075, 0.225, 0.028), "mass_kg": 0.056},
	{"type": "portable_pedal_exerciser_model", "name": "Миниатюра напольного педального тренажёра", "size_m": Vector3(0.15, 0.10, 0.121), "mass_kg": 0.136},
	{"type": "therapy_cone_stack", "name": "Башенка из конусов для тренировки захвата", "size_m": Vector3(0.078, 0.133, 0.078), "mass_kg": 0.078},
	{"type": "braille_writing_slate", "name": "Прибор для письма шрифтом Брайля", "size_m": Vector3(0.163, 0.018, 0.081), "mass_kg": 0.074},
	{"type": "electronic_video_magnifier_model", "name": "Миниатюра настольного видеоувеличителя", "size_m": Vector3(0.151, 0.16, 0.128), "mass_kg": 0.159},
	{"type": "tactile_warning_paving_tile", "name": "Тактильная плитка с выпуклыми точками", "size_m": Vector3(0.122, 0.019, 0.121), "mass_kg": 0.142},
	{"type": "oversized_accessibility_switch", "name": "Выносная клавиша с широкой круглой кнопкой", "size_m": Vector3(0.092, 0.044, 0.117), "mass_kg": 0.083},
	{"type": "pull_cord_sock_aid", "name": "Жёлоб для надевания носков с двумя шнурами", "size_m": Vector3(0.101, 0.060, 0.206), "mass_kg": 0.084},
	{"type": "curved_transfer_slide_board", "name": "Изогнутая доска для пересаживания с проёмом", "size_m": Vector3(0.243, 0.029, 0.103), "mass_kg": 0.136},
	{"type": "forearm_wrist_splint_model", "name": "Макет шины для кисти с ремешками", "size_m": Vector3(0.075, 0.056, 0.182), "mass_kg": 0.08},
	{"type": "hooked_liquid_level_indicator", "name": "Звуковой указатель уровня с крючками", "size_m": Vector3(0.047, 0.058, 0.049), "mass_kg": 0.042},
	{"type": "walker_glide_ski", "name": "Полозок-насадка для ножки ходунков", "size_m": Vector3(0.05, 0.052, 0.093), "mass_kg": 0.042},
	{"type": "wire_button_hook_dresser", "name": "Крючок для застёгивания пуговиц", "size_m": Vector3(0.036, 0.032, 0.153), "mass_kg": 0.039},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"manual_wheelchair_model":
			shapes._box(surface, size, Vector3(0, -0.07, 0.022), Vector3(0.72, 0.08, 0.48))
			shapes._box(surface, size, Vector3(0, 0.19, -0.19), Vector3(0.69, 0.45, 0.10))
			for side in [-1, 1]:
				var x: float = 0.395 * side
				_hoop(surface, size, shapes, Vector3(x, -0.16, -0.135), Vector3(0.19, 0.64, 0.62), Vector3.BACK, PI / 2)
				shapes._box(surface, size, Vector3(x, -0.16, -0.135), Vector3(0.09, 0.055, 0.52))
				shapes._box(surface, size, Vector3(x, -0.16, -0.135), Vector3(0.09, 0.54, 0.047))
				shapes._cylinder(surface, size, Vector3(side * 0.306, -0.407, 0.34), Vector3(0.15, 0.158, 0.20), 8, true)
				shapes._box(surface, size, Vector3(side * 0.27, -0.34, 0.403), Vector3(0.33, 0.045, 0.16))
				shapes._box(surface, size, Vector3(side * 0.32, 0.103, 0.035), Vector3(0.08, 0.068, 0.44))
				shapes._box(surface, size, Vector3(side * 0.29, 0.403, -0.295), Vector3(0.10, 0.065, 0.20))
		"seated_rollator_model":
			shapes._box(surface, size, Vector3(0, -0.03, -0.04), Vector3(0.70, 0.085, 0.45))
			for side in [-1, 1]:
				_tilt(surface, size, shapes, Vector3(side * 0.38, 0, 0.20), Vector3(0.08, 0.73, 0.068), Vector3.RIGHT, -0.28)
				_tilt(surface, size, shapes, Vector3(side * 0.38, -0.202, -0.222), Vector3(0.08, 0.44, 0.068), Vector3.RIGHT, 0.35)
				shapes._box(surface, size, Vector3(side * 0.38, 0.385, 0.12), Vector3(0.122, 0.085, 0.24))
				for z in [-0.316, 0.351]:
					shapes._cylinder(surface, size, Vector3(side * 0.41, -0.391, z), Vector3(0.107, 0.193, 0.219), 8, true)
		"forearm_crutch_model":
			shapes._cylinder(surface, size, Vector3(-0.15, -0.057, 0), Vector3(0.14, 0.75, 0.17), 6)
			shapes._cylinder(surface, size, Vector3(-0.15, -0.452, 0), Vector3(0.30, 0.091, 0.40), 8)
			shapes._cylinder(surface, size, Vector3(0.12, 0.117, 0), Vector3(0.66, 0.087, 0.33), 8, true)
			_hoop(surface, size, shapes, Vector3(0.01, 0.371, 0), Vector3(0.94, 0.19, 0.97))
		"segmented_white_cane_model":
			shapes._cylinder(surface, size, Vector3(0, -0.052, 0), Vector3(0.24, 0.72, 0.24), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.342, 0), Vector3(0.53, 0.25, 0.49), 8)
			_oval(surface, size, shapes, Vector3(0.01, -0.443, 0), Vector3(0.87, 0.096, 0.74))
			for y in [-0.27, -0.08, 0.11]:
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(0.32, 0.032, 0.31), 6)
		"ribbed_threshold_ramp":
			var wedge := PrismMesh.new()
			wedge.left_to_right = 0.0
			shapes._append(surface, wedge, size, Vector3(0, -0.065, 0), Vector3(0.99, 0.86, 0.97))
			for stripe in range(5):
				shapes._box(surface, size, Vector3(-0.36 + stripe * 0.155, 0.251 - stripe * 0.126, 0), Vector3(0.05, 0.075, 0.885))
		"shower_chair_model":
			for x in [-0.31, 0.31]:
				for z in [-0.34, 0.34]:
					shapes._cylinder(surface, size, Vector3(x, -0.268, z), Vector3(0.105, 0.37, 0.12), 6)
					shapes._cylinder(surface, size, Vector3(x, -0.459, z), Vector3(0.21, 0.065, 0.22), 6)
				shapes._box(surface, size, Vector3(x, 0.145, -0.33), Vector3(0.087, 0.54, 0.094))
				shapes._box(surface, size, Vector3(x, 0.018, 0), Vector3(0.19, 0.105, 0.91))
			for z in [-0.33, -0.11, 0.11, 0.33]:
				shapes._box(surface, size, Vector3(0, 0.018, z), Vector3(0.61, 0.105, 0.165))
			shapes._box(surface, size, Vector3(0, 0.331, -0.33), Vector3(0.73, 0.15, 0.098))
		"padded_bedside_rail_model":
			for x in [-0.36, 0.36]:
				shapes._box(surface, size, Vector3(x, -0.418, 0.045), Vector3(0.11, 0.12, 0.91))
				shapes._box(surface, size, Vector3(x, -0.032, -0.347), Vector3(0.11, 0.74, 0.12))
			shapes._box(surface, size, Vector3(0, 0.34, -0.348), Vector3(0.922, 0.16, 0.18))
			shapes._box(surface, size, Vector3(0, -0.077, -0.347), Vector3(0.81, 0.07, 0.105))
		"large_grip_key_turner":
			_hoop(surface, size, shapes, Vector3(0, 0, -0.21), Vector3(0.97, 0.88, 0.53))
			shapes._box(surface, size, Vector3(0, 0.00, 0.12), Vector3(0.26, 0.45, 0.36))
			shapes._box(surface, size, Vector3(0.10, -0.02, 0.31), Vector3(0.49, 0.31, 0.31))
			shapes._box(surface, size, Vector3(0.30, -0.008, 0.24), Vector3(0.14, 0.33, 0.08))
		"nose_cutout_drinking_cup":
			shapes._cylinder(surface, size, Vector3(0, -0.36, 0), Vector3(0.82, 0.26, 0.85), 12)
			for index in range(10):
				var angle := TAU * index / 10.0
				var wall_height := 0.51 if index <= 1 or index >= 9 else 0.72
				var wall_y := -0.22 + wall_height * 0.5
				shapes._box(surface, size, Vector3(cos(angle) * 0.41, wall_y, sin(angle) * 0.41), Vector3(0.083, wall_height, 0.26), -angle)
		"rigid_leg_lifter_strap":
			shapes._box(surface, size, Vector3(0.06, 0.03, 0), Vector3(0.21, 0.62, 0.43))
			_hoop(surface, size, shapes, Vector3(0, -0.313, 0), Vector3(0.96, 0.36, 0.29), Vector3.RIGHT, PI / 2)
			_hoop(surface, size, shapes, Vector3(0.06, 0.353, 0), Vector3(0.64, 0.29, 0.24), Vector3.RIGHT, PI / 2)
		"portable_pedal_exerciser_model":
			for z in [-0.36, 0.36]:
				shapes._box(surface, size, Vector3(0, -0.401, z), Vector3(0.88, 0.15, 0.15))
			shapes._box(surface, size, Vector3(0, -0.343, 0), Vector3(0.19, 0.16, 0.83))
			shapes._cylinder(surface, size, Vector3(0, -0.032, 0), Vector3(0.44, 0.61, 0.73), 10, true)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.294, side * 0.141, 0), Vector3(0.13, 0.339, 0.13))
				shapes._box(surface, size, Vector3(side * 0.362, side * 0.25, side * 0.162), Vector3(0.27, 0.107, 0.43))
		"therapy_cone_stack":
			for index in range(4):
				var y := -0.41 + 0.17 * index
				var width := 0.97 - index * 0.11
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(width, 0.15, width), 9)
			shapes._cone(surface, size, Vector3(0, 0.21, 0), Vector3(0.58, 0.55, 0.58))
		"braille_writing_slate":
			shapes._box(surface, size, Vector3(0, -0.27, 0), Vector3(0.99, 0.27, 0.94))
			for z in [-0.33, 0, 0.33]:
				shapes._box(surface, size, Vector3(0, 0.075, z), Vector3(0.95, 0.28, 0.094))
			for x in [-0.455, -0.25, -0.05, 0.15, 0.35, 0.455]:
				shapes._box(surface, size, Vector3(x, 0.071, 0), Vector3(0.043, 0.30, 0.72))
			shapes._cylinder(surface, size, Vector3(-0.045, 0.352, 0.41), Vector3(0.79, 0.208, 0.065), 6, true)
		"electronic_video_magnifier_model":
			shapes._box(surface, size, Vector3(0, -0.428, 0.061), Vector3(0.988, 0.13, 0.85))
			shapes._box(surface, size, Vector3(0, -0.10, -0.349), Vector3(0.21, 0.596, 0.16))
			shapes._box(surface, size, Vector3(0, 0.252, -0.265), Vector3(0.93, 0.462, 0.17))
			shapes._box(surface, size, Vector3(0, 0.288, -0.164), Vector3(0.77, 0.323, 0.048))
			shapes._box(surface, size, Vector3(0, 0.024, -0.01), Vector3(0.24, 0.127, 0.40))
			shapes._cylinder(surface, size, Vector3(0, -0.067, 0.143), Vector3(0.18, 0.055, 0.191), 8)
		"tactile_warning_paving_tile":
			shapes._box(surface, size, Vector3(0, -0.192, 0), Vector3(0.99, 0.55, 0.99))
			for x in [-0.34, -0.115, 0.115, 0.34]:
				for z in [-0.34, -0.115, 0.115, 0.34]:
					shapes._cone(surface, size, Vector3(x, 0.264, z), Vector3(0.132, 0.37, 0.133))
		"oversized_accessibility_switch":
			shapes._box(surface, size, Vector3(0, -0.234, 0), Vector3(0.96, 0.39, 0.88))
			shapes._cylinder(surface, size, Vector3(0, 0.112, -0.049), Vector3(0.86, 0.49, 0.65), 12)
			shapes._cylinder(surface, size, Vector3(0, 0.387, -0.049), Vector3(0.67, 0.18, 0.51), 12)
			shapes._box(surface, size, Vector3(0.198, -0.278, 0.427), Vector3(0.143, 0.224, 0.135))
		"pull_cord_sock_aid":
			shapes._box(surface, size, Vector3(0, -0.345, -0.096), Vector3(0.76, 0.15, 0.69))
			for side in [-1, 1]:
				_tilt(surface, size, shapes, Vector3(side * 0.34, -0.01, -0.08), Vector3(0.092, 0.686, 0.66), Vector3.BACK, side * -0.33)
				shapes._box(surface, size, Vector3(side * 0.32, 0.134, 0.344), Vector3(0.057, 0.071, 0.255))
			shapes._box(surface, size, Vector3(0, 0.093, 0.45), Vector3(0.71, 0.10, 0.098))
		"curved_transfer_slide_board":
			shapes._box(surface, size, Vector3(-0.175, -0.075, 0.067), Vector3(0.55, 0.65, 0.56), -0.11)
			shapes._box(surface, size, Vector3(0.17, -0.075, 0.07), Vector3(0.49, 0.65, 0.45), 0.24)
			shapes._box(surface, size, Vector3(0.40, -0.075, -0.036), Vector3(0.13, 0.65, 0.15))
			shapes._box(surface, size, Vector3(0.38, -0.075, -0.242), Vector3(0.18, 0.65, 0.13))
			shapes._box(surface, size, Vector3(0.269, -0.075, -0.152), Vector3(0.086, 0.65, 0.23))
		"forearm_wrist_splint_model":
			shapes._box(surface, size, Vector3(0, -0.27, 0.06), Vector3(0.69, 0.38, 0.78))
			shapes._box(surface, size, Vector3(-0.28, -0.03, -0.24), Vector3(0.35, 0.37, 0.37), -0.25)
			for z in [-0.18, 0.21]:
				_hoop(surface, size, shapes, Vector3(0, 0.06, z), Vector3(0.87, 0.30, 0.72), Vector3.RIGHT, PI / 2)
		"hooked_liquid_level_indicator":
			shapes._box(surface, size, Vector3(0, 0.08, 0.01), Vector3(0.91, 0.59, 0.69))
			shapes._cylinder(surface, size, Vector3(0, 0.11, 0.39), Vector3(0.38, 0.28, 0.17), 8, false, true)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.25, -0.155, -0.37), Vector3(0.1, 0.56, 0.096))
				shapes._box(surface, size, Vector3(side * 0.25, 0.083, -0.24), Vector3(0.1, 0.088, 0.27))
		"walker_glide_ski":
			shapes._box(surface, size, Vector3(0, -0.373, 0.025), Vector3(0.89, 0.19, 0.79))
			_tilt(surface, size, shapes, Vector3(0, -0.269, -0.327), Vector3(0.81, 0.17, 0.30), Vector3.RIGHT, -0.35)
			shapes._cylinder(surface, size, Vector3(0, -0.034, 0.135), Vector3(0.67, 0.59, 0.40), 8)
			_hoop(surface, size, shapes, Vector3(0, 0.253, 0.135), Vector3(0.71, 0.21, 0.43))
		"wire_button_hook_dresser":
			shapes._cylinder(surface, size, Vector3(0, 0, 0.215), Vector3(0.72, 0.76, 0.55), 8, false, true)
			shapes._cylinder(surface, size, Vector3(0, 0, -0.137), Vector3(0.28, 0.39, 0.18), 6, false, true)
			_hoop(surface, size, shapes, Vector3(0.03, 0, -0.327), Vector3(0.94, 0.19, 0.322))
		_:
			return false
	return true

static func _tilt(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, axis: Vector3, angle: float) -> void:
	shapes._append(surface, BoxMesh.new(), size, center, scale, Basis(axis, angle))

static func _hoop(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, axis := Vector3.UP, angle := 0.0) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.395
	mesh.outer_radius = 0.50
	mesh.rings = 8
	mesh.ring_segments = 4
	var rotation := Basis(axis, angle)
	shapes._append(surface, mesh, size, center, (rotation.inverse() * scale).abs(), rotation)

static func _oval(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 2
	shapes._append(surface, mesh, size, center, scale)
