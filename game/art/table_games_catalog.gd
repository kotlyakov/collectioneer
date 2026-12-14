extends RefCounted

const ITEMS := [
	{"type": "draughts_board", "name": "Клетчатая доска для шашек", "size_m": Vector3(0.25, 0.016, 0.25), "mass_kg": 0.26},
	{"type": "crowned_checker", "name": "Дамка с короной", "size_m": Vector3(0.038, 0.016, 0.038), "mass_kg": 0.017},
	{"type": "backgammon_case", "name": "Раскрытые нарды", "size_m": Vector3(0.26, 0.028, 0.18), "mass_kg": 0.42},
	{"type": "double_game_clock", "name": "Шахматные часы с двумя кнопками", "size_m": Vector3(0.16, 0.075, 0.048), "mass_kg": 0.22},
	{"type": "fanned_playing_cards", "name": "Веер игральных карт", "size_m": Vector3(0.117, 0.012, 0.095), "mass_kg": 0.029},
	{"type": "handheld_bingo_cage", "name": "Барабан для жеребьёвки лото", "size_m": Vector3(0.135, 0.127, 0.092), "mass_kg": 0.135},
	{"type": "lotto_barrel", "name": "Бочонок для лото", "size_m": Vector3(0.035, 0.041, 0.035), "mass_kg": 0.022},
	{"type": "manual_dice_tower", "name": "Башня для броска костей", "size_m": Vector3(0.089, 0.167, 0.112), "mass_kg": 0.097},
	{"type": "crokinole_board", "name": "Круглая доска для крокинола", "size_m": Vector3(0.245, 0.026, 0.245), "mass_kg": 0.39},
	{"type": "travel_mancala", "name": "Лунчатая доска для манкалы", "size_m": Vector3(0.25, 0.037, 0.099), "mass_kg": 0.26},
	{"type": "cribbage_track", "name": "Доска криббеджа с колышками", "size_m": Vector3(0.043, 0.026, 0.155), "mass_kg": 0.071},
	{"type": "bagatelle_table_model", "name": "Миниатюра бильярда багатель", "size_m": Vector3(0.168, 0.096, 0.245), "mass_kg": 0.23},
	{"type": "billiard_ball_rack", "name": "Треугольник для бильярдных шаров", "size_m": Vector3(0.157, 0.023, 0.148), "mass_kg": 0.08},
	{"type": "foosball_rod_player", "name": "Игрок настольного футбола на штанге", "size_m": Vector3(0.186, 0.067, 0.031), "mass_kg": 0.083},
	{"type": "air_hockey_striker", "name": "Бита для аэрохоккея", "size_m": Vector3(0.082, 0.054, 0.082), "mass_kg": 0.062},
	{"type": "dartboard_target", "name": "Мишень для дартса", "size_m": Vector3(0.146, 0.147, 0.024), "mass_kg": 0.17},
	{"type": "finned_dart", "name": "Дротик с четырёхлопастным оперением", "size_m": Vector3(0.034, 0.125, 0.034), "mass_kg": 0.023},
	{"type": "horseshoe_toss_set", "name": "Стойка с подковой для игры на меткость", "size_m": Vector3(0.124, 0.099, 0.112), "mass_kg": 0.12},
	{"type": "tumbling_block_tower", "name": "Башня из игровых брусков", "size_m": Vector3(0.082, 0.166, 0.082), "mass_kg": 0.26},
	{"type": "sliding_fifteen_puzzle", "name": "Пятнашки в рамке", "size_m": Vector3(0.092, 0.014, 0.093), "mass_kg": 0.078},
	{"type": "tabletop_quoit_rack", "name": "Подставка для набрасывания колец", "size_m": Vector3(0.161, 0.107, 0.158), "mass_kg": 0.17},
	{"type": "poker_chip_carousel", "name": "Подставка-карусель с покерными фишками", "size_m": Vector3(0.135, 0.103, 0.135), "mass_kg": 0.16},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"draughts_board":
			shapes._box(surface, size, Vector3(0, -0.13, 0), Vector3(1, 0.65, 1))
			for row in 4:
				for col in 4:
					if (row + col) % 2 == 0:
						shapes._box(surface, size, Vector3((col - 1.5) * 0.23, 0.27, (row - 1.5) * 0.23), Vector3(0.225, 0.18, 0.225))
		"crowned_checker":
			shapes._cylinder(surface, size, Vector3(0, -0.19, 0), Vector3(1, 0.62, 1), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.16, 0), Vector3(0.73, 0.18, 0.73), 10)
			for x in [-0.20, 0, 0.20]:
				shapes._cone(surface, size, Vector3(x, 0.34, 0), Vector3(0.17, 0.27, 0.24))
		"backgammon_case":
			_frame(surface, shapes, size)
			shapes._box(surface, size, Vector3(0, 0.08, 0), Vector3(0.055, 0.66, 0.92))
			for side in [-1, 1]:
				for column in [-0.37, -0.19, 0.19, 0.37]:
					shapes._cylinder(surface, size, Vector3(column, -0.10, side * 0.28), Vector3(0.135, 0.12, 0.25), 3)
		"double_game_clock":
			shapes._box(surface, size, Vector3(0, -0.13, 0), Vector3(0.99, 0.70, 0.81))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.25, -0.05, 0.405), Vector3(0.37, 0.43, 0.16), 10, false, true)
				shapes._box(surface, size, Vector3(side * 0.25, 0.39, 0), Vector3(0.31, 0.18, 0.49))
		"fanned_playing_cards":
			for card in 5:
				var spread := card - 2
				shapes._box(surface, size, Vector3(spread * 0.08, spread * 0.12, absf(spread) * 0.035), Vector3(0.40, 0.18, 0.72), spread * 0.22)
			shapes._box(surface, size, Vector3(0.22, 0.37, 0.04), Vector3(0.11, 0.07, 0.20), 0.44)
		"handheld_bingo_cage":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.38, -0.22, 0), Vector3(0.12, 0.52, 0.80))
				_loop(surface, shapes, size, Vector3(side * 0.25, 0.10, 0), Vector3(0.11, 0.75, 0.82), Basis(Vector3.BACK, PI / 2))
			for angle in [0.0, PI * 0.5, PI, PI * 1.5]:
				shapes._box(surface, size, Vector3(0, 0.10 + cos(angle) * 0.34, sin(angle) * 0.35), Vector3(0.61, 0.054, 0.045))
			shapes._box(surface, size, Vector3(0.42, 0.19, 0), Vector3(0.11, 0.20, 0.16))
		"lotto_barrel":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.98, 0.63, 0.98), 9)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(0, side * 0.34, 0), Vector3(0.83, 0.21, 0.83), 9)
			shapes._box(surface, size, Vector3(0, 0.09, 0.45), Vector3(0.36, 0.39, 0.065))
		"manual_dice_tower":
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.98, 0.10, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.40, 0.05, -0.19), Vector3(0.14, 0.89, 0.60))
				shapes._box(surface, size, Vector3(side * 0.40, -0.31, 0.28), Vector3(0.14, 0.24, 0.43))
			shapes._box(surface, size, Vector3(0, 0.10, -0.44), Vector3(0.72, 0.78, 0.10))
			shapes._box(surface, size, Vector3(0, 0.18, 0.075), Vector3(0.69, 0.62, 0.08))
			shapes._box(surface, size, Vector3(0, -0.31, 0.445), Vector3(0.77, 0.24, 0.09))
		"crokinole_board":
			shapes._cylinder(surface, size, Vector3(0, -0.26, 0), Vector3(0.99, 0.43, 0.99), 16)
			shapes._cylinder(surface, size, Vector3(0, 0.01, 0), Vector3(0.86, 0.22, 0.86), 14)
			for index in 8:
				var angle := index * TAU / 8.0
				shapes._cylinder(surface, size, Vector3(cos(angle) * 0.20, 0.25, sin(angle) * 0.20), Vector3(0.034, 0.42, 0.034), 5)
		"travel_mancala":
			shapes._box(surface, size, Vector3(0, -0.29, 0), Vector3(0.98, 0.38, 0.98))
			for x in [-0.30, -0.10, 0.10, 0.30]:
				for z in [-0.24, 0.24]:
					_loop(surface, shapes, size, Vector3(x, -0.02, z), Vector3(0.175, 0.64, 0.36))
			for x in [-0.43, 0.43]:
				shapes._box(surface, size, Vector3(x, 0.03, 0), Vector3(0.10, 0.47, 0.93))
		"cribbage_track":
			shapes._box(surface, size, Vector3(0, -0.22, 0), Vector3(0.98, 0.52, 0.98))
			for x in [-0.28, 0.19]:
				for z in [-0.37, -0.14, 0.09, 0.32]:
					shapes._box(surface, size, Vector3(x, 0.06, z), Vector3(0.20, 0.09, 0.12))
			shapes._cylinder(surface, size, Vector3(-0.28, 0.22, -0.14), Vector3(0.14, 0.50, 0.05), 6)
			shapes._cylinder(surface, size, Vector3(0.19, 0.22, 0.32), Vector3(0.14, 0.50, 0.05), 6)
		"bagatelle_table_model":
			shapes._box(surface, size, Vector3(0, -0.10, 0), Vector3(0.99, 0.33, 0.98))
			for x in [-0.43, 0.43]:
				shapes._box(surface, size, Vector3(x, 0.18, 0), Vector3(0.10, 0.24, 0.98))
				shapes._box(surface, size, Vector3(x, -0.36, 0.10), Vector3(0.105, 0.28, 0.57))
			for x in [-0.18, 0, 0.18]:
				shapes._cylinder(surface, size, Vector3(x, 0.15, x * 1.8), Vector3(0.072, 0.32, 0.062), 5)
			shapes._box(surface, size, Vector3(0, 0.32, -0.43), Vector3(0.79, 0.26, 0.11))
		"billiard_ball_rack":
			shapes._box(surface, size, Vector3(0, 0, 0.37), Vector3(0.95, 0.93, 0.10))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.227, 0, -0.035), Vector3(0.10, 0.93, 0.90), side * -0.52)
		"foosball_rod_player":
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(1, 0.09, 0.32), 6, true)
			shapes._box(surface, size, Vector3(0.02, -0.02, 0), Vector3(0.18, 0.56, 0.62))
			shapes._cylinder(surface, size, Vector3(0.02, 0.33, 0), Vector3(0.14, 0.27, 0.72), 7)
			shapes._box(surface, size, Vector3(0.02, -0.37, 0.12), Vector3(0.19, 0.24, 0.70))
		"air_hockey_striker":
			shapes._cylinder(surface, size, Vector3(0, -0.33, 0), Vector3(0.99, 0.30, 0.99), 12)
			shapes._cylinder(surface, size, Vector3(0, -0.06, 0), Vector3(0.66, 0.31, 0.66), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.49, 0.38, 0.49), 10)
		"dartboard_target":
			shapes._cylinder(surface, size, Vector3(0, 0, -0.10), Vector3(0.99, 0.99, 0.57), 14, false, true)
			for radius in [0.76, 0.34]:
				_loop(surface, shapes, size, Vector3(0, 0, 0.25), Vector3(radius, radius, 0.23), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(0, 0, 0.28), Vector3(0.12, 0.12, 0.15), 7, false, true)
		"finned_dart":
			shapes._cylinder(surface, size, Vector3(0, -0.10, 0), Vector3(0.31, 0.48, 0.31), 7)
			shapes._cone(surface, size, Vector3(0, -0.40, 0), Vector3(0.15, 0.19, 0.15), false, true)
			for index in 4:
				var angle := index * PI / 2.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.20, 0.26, sin(angle) * 0.20), Vector3(0.45, 0.36, 0.08), angle)
		"horseshoe_toss_set":
			shapes._cylinder(surface, size, Vector3(0, -0.39, 0), Vector3(0.88, 0.20, 0.88), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(0.16, 0.84, 0.16), 6)
			for step in range(-2, 3):
				var angle := step * 0.85
				shapes._box(surface, size, Vector3(sin(angle) * 0.32, -0.15, -cos(angle) * 0.31), Vector3(0.27, 0.13, 0.13), angle)
		"tumbling_block_tower":
			for layer in 5:
				for offset in [-0.31, 0, 0.31]:
					var y := (layer - 2) * 0.19
					if layer % 2 == 0:
						shapes._box(surface, size, Vector3(offset, y, 0), Vector3(0.29, 0.17, 0.96))
					else:
						shapes._box(surface, size, Vector3(0, y, offset), Vector3(0.96, 0.17, 0.29))
		"sliding_fifteen_puzzle":
			_frame(surface, shapes, size)
			for tile in 15:
				shapes._box(surface, size, Vector3((tile % 4 - 1.5) * 0.20, 0.14, (floori(tile / 4.0) - 1.5) * 0.20), Vector3(0.182, 0.40, 0.182))
		"tabletop_quoit_rack":
			for turn in [0.0, PI / 2]:
				shapes._box(surface, size, Vector3(0, -0.40, 0), Vector3(0.99, 0.19, 0.2), turn)
			for point in [Vector3.ZERO, Vector3(0.37, 0, 0), Vector3(-0.37, 0, 0), Vector3(0, 0, 0.37), Vector3(0, 0, -0.37)]:
				shapes._cylinder(surface, size, point, Vector3(0.11, 0.81, 0.11), 5)
			_loop(surface, shapes, size, Vector3(0.30, -0.19, 0), Vector3(0.35, 0.14, 0.35))
		"poker_chip_carousel":
			shapes._cylinder(surface, size, Vector3(0, -0.38, 0), Vector3(1, 0.20, 1), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.03, 0), Vector3(0.16, 0.71, 0.16), 7)
			shapes._box(surface, size, Vector3(0, 0.35, 0), Vector3(0.46, 0.14, 0.12))
			for angle in [0.0, PI * 0.5, PI, PI * 1.5]:
				var center := Vector3(cos(angle) * 0.30, -0.10, sin(angle) * 0.30)
				shapes._cylinder(surface, size, center, Vector3(0.32, 0.44, 0.32), 8)
				shapes._cylinder(surface, size, center + Vector3(0, 0.05, 0), Vector3(0.36, 0.055, 0.36), 8)
		_:
			return false
	return true

static func _frame(surface: SurfaceTool, shapes: Script, size: Vector3) -> void:
	shapes._box(surface, size, Vector3(0, -0.31, 0), Vector3(0.99, 0.35, 0.99))
	for side in [-1, 1]:
		shapes._box(surface, size, Vector3(side * 0.455, 0.03, 0), Vector3(0.085, 0.60, 1))
		shapes._box(surface, size, Vector3(0, 0.03, side * 0.455), Vector3(0.84, 0.60, 0.085))

static func _loop(surface: SurfaceTool, shapes: Script, size: Vector3, center: Vector3, scale: Vector3, rotation := Basis.IDENTITY) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.31
	mesh.outer_radius = 0.50
	mesh.rings = 6
	mesh.ring_segments = 3
	var local_scale := (rotation.inverse() * scale).abs()
	shapes._append(surface, mesh, size, center, local_scale, rotation)
