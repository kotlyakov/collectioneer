extends RefCounted

const ITEMS := [
	{"type": "ping_pong_paddle", "name": "Ракетка для пинг-понга", "size_m": Vector3(0.25, 0.025, 0.15), "mass_kg": 0.17},
	{"type": "toy_tennis_racket", "name": "Мини-ракетка для тенниса", "size_m": Vector3(0.29, 0.017, 0.12), "mass_kg": 0.065},
	{"type": "hockey_puck", "name": "Хоккейная шайба", "size_m": Vector3(0.076, 0.025, 0.076), "mass_kg": 0.165},
	{"type": "toy_ice_skate", "name": "Игрушечный конёк", "size_m": Vector3(0.14, 0.13, 0.052), "mass_kg": 0.072},
	{"type": "toy_swim_fin", "name": "Игрушечная ласта", "size_m": Vector3(0.21, 0.048, 0.084), "mass_kg": 0.07},
	{"type": "snorkel", "name": "Трубка для плавания", "size_m": Vector3(0.097, 0.29, 0.037), "mass_kg": 0.092},
	{"type": "toy_snowboard", "name": "Мини-сноуборд", "size_m": Vector3(0.23, 0.034, 0.063), "mass_kg": 0.076},
	{"type": "toy_bike_helmet", "name": "Игрушечный велошлем", "size_m": Vector3(0.12, 0.07, 0.085), "mass_kg": 0.032},
	{"type": "bike_pedal", "name": "Велосипедная педаль", "size_m": Vector3(0.12, 0.021, 0.083), "mass_kg": 0.145},
	{"type": "bike_pump", "name": "Велосипедный насос", "size_m": Vector3(0.22, 0.055, 0.034), "mass_kg": 0.13},
	{"type": "stopwatch", "name": "Секундомер", "size_m": Vector3(0.061, 0.082, 0.025), "mass_kg": 0.054},
	{"type": "dumbbell", "name": "Гантель", "size_m": Vector3(0.16, 0.056, 0.056), "mass_kg": 0.50},
	{"type": "hand_gripper", "name": "Кистевой эспандер", "size_m": Vector3(0.09, 0.125, 0.023), "mass_kg": 0.105},
	{"type": "jump_rope", "name": "Скакалка", "size_m": Vector3(0.18, 0.036, 0.11), "mass_kg": 0.115},
	{"type": "massage_roller", "name": "Массажный ролик", "size_m": Vector3(0.15, 0.054, 0.054), "mass_kg": 0.11},
	{"type": "flying_disc", "name": "Фрисби", "size_m": Vector3(0.22, 0.025, 0.22), "mass_kg": 0.12},
	{"type": "climbing_carabiner", "name": "Альпинистский карабин", "size_m": Vector3(0.061, 0.105, 0.012), "mass_kg": 0.051},
	{"type": "camp_stove", "name": "Походная горелка", "size_m": Vector3(0.102, 0.075, 0.102), "mass_kg": 0.11},
	{"type": "camp_lantern", "name": "Кемпинговый фонарь", "size_m": Vector3(0.084, 0.16, 0.081), "mass_kg": 0.19},
	{"type": "pocket_compass", "name": "Карманный компас", "size_m": Vector3(0.057, 0.018, 0.077), "mass_kg": 0.044},
	{"type": "binoculars", "name": "Бинокль", "size_m": Vector3(0.105, 0.121, 0.053), "mass_kg": 0.23},
	{"type": "toy_folding_stool", "name": "Мини-табурет для похода", "size_m": Vector3(0.105, 0.10, 0.088), "mass_kg": 0.063},
	{"type": "toy_camping_tent", "name": "Игрушечная палатка", "size_m": Vector3(0.17, 0.11, 0.14), "mass_kg": 0.12},
	{"type": "toy_sleeping_bag", "name": "Игрушечный спальник", "size_m": Vector3(0.12, 0.084, 0.086), "mass_kg": 0.053},
	{"type": "camp_mess_tin", "name": "Походный котелок", "size_m": Vector3(0.14, 0.13, 0.095), "mass_kg": 0.175},
	{"type": "toy_snowshoe", "name": "Мини-снегоступ", "size_m": Vector3(0.21, 0.037, 0.079), "mass_kg": 0.057},
	{"type": "bike_bell", "name": "Велосипедный звонок", "size_m": Vector3(0.058, 0.050, 0.045), "mass_kg": 0.049},
	{"type": "sports_medal", "name": "Медаль на ленте", "size_m": Vector3(0.091, 0.014, 0.16), "mass_kg": 0.071},
	{"type": "mini_kettlebell", "name": "Мини-гиря", "size_m": Vector3(0.091, 0.126, 0.088), "mass_kg": 0.22},
	{"type": "toy_curling_stone", "name": "Игрушечный камень для кёрлинга", "size_m": Vector3(0.124, 0.071, 0.121), "mass_kg": 0.16},
	{"type": "toy_boomerang", "name": "Игрушечный бумеранг", "size_m": Vector3(0.22, 0.018, 0.142), "mass_kg": 0.043},
	{"type": "mini_hurdle", "name": "Мини-барьер для бега", "size_m": Vector3(0.17, 0.12, 0.078), "mass_kg": 0.047},
	{"type": "mini_starting_blocks", "name": "Мини-стартовые колодки", "size_m": Vector3(0.14, 0.061, 0.097), "mass_kg": 0.062},
	{"type": "toy_bowling_ball", "name": "Игрушечный шар для боулинга", "size_m": Vector3(0.092, 0.092, 0.092), "mass_kg": 0.079},
	{"type": "croquet_wicket", "name": "Воротца для крокета", "size_m": Vector3(0.137, 0.172, 0.017), "mass_kg": 0.063},
	{"type": "mini_balance_board", "name": "Мини-балансборд", "size_m": Vector3(0.156, 0.058, 0.087), "mass_kg": 0.071},
	{"type": "toy_field_hockey_stick", "name": "Игрушечная клюшка для хоккея на траве", "size_m": Vector3(0.091, 0.233, 0.026), "mass_kg": 0.033},
	{"type": "mini_basketball_hoop", "name": "Мини-кольцо для баскетбола со щитом", "size_m": Vector3(0.13, 0.117, 0.105), "mass_kg": 0.054},
	{"type": "mini_table_tennis_net", "name": "Мини-сетка для настольного тенниса", "size_m": Vector3(0.166, 0.057, 0.047), "mass_kg": 0.024},
	{"type": "sports_agility_cone", "name": "Тренировочный конус с квадратным основанием", "size_m": Vector3(0.117, 0.163, 0.113), "mass_kg": 0.094},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"ping_pong_paddle":
			shapes._cylinder(surface, size, Vector3(0.17, 0, 0), Vector3(0.64, 0.42, 0.98), 14)
			shapes._box(surface, size, Vector3(-0.31, 0, 0), Vector3(0.36, 0.90, 0.20))
			shapes._cylinder(surface, size, Vector3(-0.44, 0, 0), Vector3(0.11, 0.97, 0.23), 8)
		"toy_tennis_racket":
			_hoop(surface, size, shapes, Vector3(0.22, 0, 0), Vector3(0.55, 0.65, 0.98), 0.405)
			for z in [-0.27, -0.13, 0.0, 0.13, 0.27]:
				var length := 0.45 * sqrt(1.0 - pow(z / 0.40, 2))
				shapes._box(surface, size, Vector3(0.22, 0, z), Vector3(length, 0.13, 0.017))
			for x in [0.06, 0.14, 0.22, 0.30, 0.38]:
				var width := 0.80 * sqrt(1.0 - pow((x - 0.22) / 0.225, 2))
				shapes._box(surface, size, Vector3(x, 0, 0), Vector3(0.009, 0.13, width))
			for side in [-1, 1]:
				_beam(surface, size, shapes, Vector3(-0.25, 0, 0), Vector3(-0.02, 0, side * 0.18), 0.055)
			shapes._box(surface, size, Vector3(-0.37, 0, 0), Vector3(0.25, 0.98, 0.18))
		"hockey_puck":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(1, 0.93, 1), 16)
			for y in [-0.40, 0.40]:
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(0.98, 0.20, 0.98), 16)
			for index in 12:
				var angle := TAU * index / 12.0
				shapes._box(surface, size, Vector3(0.485 * cos(angle), 0, 0.485 * sin(angle)), Vector3(0.028, 0.42, 0.063), -angle)
		"toy_ice_skate":
			_oval(surface, size, shapes, Vector3(0.03, -0.09, 0), Vector3(0.92, 0.42, 0.98))
			shapes._box(surface, size, Vector3(-0.26, 0.19, 0), Vector3(0.43, 0.58, 0.78))
			for y in [0.03, 0.15, 0.27]:
				shapes._box(surface, size, Vector3(-0.04, y, 0), Vector3(0.08, 0.04, 0.86))
			for x in [-0.32, 0.27]:
				shapes._box(surface, size, Vector3(x, -0.34, 0), Vector3(0.084, 0.18, 0.34))
			_oval(surface, size, shapes, Vector3(0, -0.43, 0), Vector3(0.98, 0.14, 0.16))
		"toy_swim_fin":
			# The broad blade flares away from the closed foot pocket.
			_taper(surface, size, shapes, Vector3(0.09, -0.29, 0), Vector3(0.39, 0.80, 1), 0.25, 0.5, 4, Basis(Vector3.BACK, PI / 2))
			_oval(surface, size, shapes, Vector3(-0.19, 0.03, 0), Vector3(0.60, 0.82, 0.62))
			_hoop(surface, size, shapes, Vector3(-0.33, 0.33, 0), Vector3(0.33, 0.31, 0.52), 0.34)
			for side in [-1, 1]:
				_beam(surface, size, shapes, Vector3(0.04, -0.11, side * 0.14), Vector3(0.45, -0.17, side * 0.29), 0.04)
		"snorkel":
			_beam(surface, size, shapes, Vector3(-0.23, -0.32, 0), Vector3(-0.23, 0.38, 0), 0.25)
			_beam(surface, size, shapes, Vector3(-0.23, -0.32, 0), Vector3(-0.05, -0.385, 0), 0.22)
			_beam(surface, size, shapes, Vector3(-0.05, -0.385, 0), Vector3(0.24, -0.385, 0), 0.22)
			shapes._cylinder(surface, size, Vector3(-0.23, 0.42, 0), Vector3(0.40, 0.16, 0.80), 8)
			shapes._box(surface, size, Vector3(0.30, -0.39, 0), Vector3(0.38, 0.16, 0.96))
			shapes._box(surface, size, Vector3(-0.06, 0.10, 0), Vector3(0.32, 0.12, 0.68))
		"toy_snowboard":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.75, 0.19, 0.93))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.35, -0.29, 0), Vector3(0.30, 0.23, 1), 10)
				shapes._box(surface, size, Vector3(side * 0.23, -0.17, 0), Vector3(0.16, 0.31, 0.62), 0.21)
				_hoop(surface, size, shapes, Vector3(side * 0.23, 0.13, 0), Vector3(0.64, 0.23, 0.74), 0.31, Basis(Vector3.FORWARD, PI / 2))
		"toy_bike_helmet":
			var dome := SphereMesh.new()
			dome.is_hemisphere = true
			dome.radial_segments = 12
			dome.rings = 4
			shapes._append(surface, dome, size, Vector3(-0.08, -0.36, 0), Vector3(0.84, 0.84, 1))
			shapes._cylinder(surface, size, Vector3(0.33, -0.33, 0), Vector3(0.34, 0.14, 0.76), 8)
			for z in [-0.22, 0.0, 0.22]:
				shapes._box(surface, size, Vector3(-0.08, 0.44 - absf(z) * 0.46, z), Vector3(0.39, 0.11, 0.06))
		"bike_pedal":
			for z in [-0.42, 0.42]:
				shapes._box(surface, size, Vector3(0.10, 0, z), Vector3(0.75, 0.68, 0.14))
				for x in [-0.20, 0.0, 0.20, 0.40]:
					shapes._box(surface, size, Vector3(x, 0.41, z), Vector3(0.072, 0.18, 0.16))
			for x in [-0.24, 0.42]:
				shapes._box(surface, size, Vector3(x, 0, 0), Vector3(0.12, 0.82, 0.91))
			shapes._cylinder(surface, size, Vector3(-0.03, 0, 0), Vector3(0.94, 0.68, 0.46), 8, true)
		"bike_pump":
			shapes._cylinder(surface, size, Vector3(-0.02, -0.11, 0), Vector3(0.63, 0.54, 0.95), 10, true)
			shapes._cylinder(surface, size, Vector3(-0.36, -0.11, 0), Vector3(0.11, 0.68, 1), 8, true)
			shapes._cylinder(surface, size, Vector3(0.34, -0.11, 0), Vector3(0.21, 0.20, 0.41), 6, true)
			shapes._box(surface, size, Vector3(0.45, -0.03, 0), Vector3(0.10, 0.93, 0.94))
			_beam(surface, size, shapes, Vector3(-0.37, -0.12, 0), Vector3(-0.43, 0.41, 0), 0.10)
			_beam(surface, size, shapes, Vector3(-0.43, 0.41, 0), Vector3(-0.18, 0.42, 0), 0.10)
		"stopwatch":
			shapes._cylinder(surface, size, Vector3(0, -0.11, -0.06), Vector3(1, 0.77, 0.85), 12, false, true)
			shapes._box(surface, size, Vector3(0, -0.10, 0.40), Vector3(0.66, 0.32, 0.20))
			shapes._box(surface, size, Vector3(0, 0.32, 0), Vector3(0.17, 0.22, 0.45))
			shapes._box(surface, size, Vector3(0, 0.46, 0), Vector3(0.32, 0.08, 0.65))
			shapes._box(surface, size, Vector3(0.36, 0.26, 0), Vector3(0.17, 0.12, 0.46))
		"dumbbell":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.81, 0.29, 0.29), 8, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.36, 0, 0), Vector3(0.28, 1, 1), 6, true)
				shapes._cylinder(surface, size, Vector3(side * 0.225, 0, 0), Vector3(0.11, 0.47, 0.47), 8, true)
		"hand_gripper":
			for side in [-1, 1]:
				_beam(surface, size, shapes, Vector3(side * 0.08, 0.27, 0), Vector3(side * 0.33, -0.18, 0), 0.12, 0.49)
				_beam(surface, size, shapes, Vector3(side * 0.27, -0.08, 0), Vector3(side * 0.43, -0.46, 0), 0.15, 0.98)
				_hoop(surface, size, shapes, Vector3(0, 0.30, side * 0.22), Vector3(0.46, 0.56, 0.40), 0.31, Basis(Vector3.RIGHT, PI / 2))
		"jump_rope":
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(0, -0.02, side * 0.30), Vector3(0.86, 0.77, 0.18), 8, true)
				shapes._cylinder(surface, size, Vector3(-0.42, -0.02, side * 0.30), Vector3(0.15, 0.96, 0.22), 6, true)
			for y in [-0.33, 0.01, 0.35]:
				_hoop(surface, size, shapes, Vector3(0.05, y, 0), Vector3(0.88, 1.0, 0.99), 0.36)
		"massage_roller":
			_hoop(surface, size, shapes, Vector3.ZERO, Vector3(0.84, 2.8, 0.84), 0.29, Basis(Vector3.BACK, PI / 2))
			for x in [-0.35, -0.12, 0.12, 0.35]:
				for index in 6:
					var angle := TAU * index / 6.0
					shapes._append(surface, BoxMesh.new(), size, Vector3(x, 0.405 * cos(angle), 0.405 * sin(angle)), Vector3(0.14, 0.19, 0.23), Basis(Vector3.RIGHT, angle))
		"flying_disc":
			_hoop(surface, size, shapes, Vector3(0, -0.12, 0), Vector3(1, 2.3, 1), 0.34)
			shapes._cylinder(surface, size, Vector3(0, 0.21, 0), Vector3(0.85, 0.34, 0.85), 16)
			shapes._cylinder(surface, size, Vector3(0, 0.41, 0), Vector3(0.65, 0.18, 0.65), 14)
		"climbing_carabiner":
			_beam(surface, size, shapes, Vector3(-0.33, -0.29, 0), Vector3(-0.39, 0.28, 0), 0.20, 0.77)
			_beam(surface, size, shapes, Vector3(-0.39, 0.28, 0), Vector3(-0.15, 0.40, 0), 0.20, 0.77)
			_beam(surface, size, shapes, Vector3(-0.15, 0.40, 0), Vector3(0.26, 0.39, 0), 0.20, 0.77)
			_beam(surface, size, shapes, Vector3(0.26, 0.39, 0), Vector3(0.40, 0.25, 0), 0.20, 0.77)
			_beam(surface, size, shapes, Vector3(0.40, 0.25, 0), Vector3(0.16, -0.34, 0), 0.21, 0.77)
			_beam(surface, size, shapes, Vector3(0.16, -0.34, 0), Vector3(-0.13, -0.40, 0), 0.20, 0.77)
			_beam(surface, size, shapes, Vector3(-0.13, -0.40, 0), Vector3(-0.33, -0.29, 0), 0.20, 0.77)
			_beam(surface, size, shapes, Vector3(0.24, -0.17, 0), Vector3(0.34, 0.08, 0), 0.31, 0.99)
		"camp_stove":
			shapes._cylinder(surface, size, Vector3(0, -0.29, 0), Vector3(0.61, 0.42, 0.61), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.15, 0), Vector3(0.50, 0.35, 0.50), 10)
			_hoop(surface, size, shapes, Vector3(0, 0.32, 0), Vector3(0.49, 0.70, 0.49), 0.30)
			for index in 3:
				var angle := TAU * index / 3.0
				var direction := Vector3(cos(angle), 0, sin(angle))
				_beam(surface, size, shapes, direction * 0.13 + Vector3.UP * 0.06, direction * 0.43 + Vector3.UP * 0.22, 0.095)
				_beam(surface, size, shapes, direction * 0.43 + Vector3.UP * 0.22, direction * 0.45 + Vector3.UP * 0.43, 0.095)
		"camp_lantern":
			shapes._cylinder(surface, size, Vector3(0, -0.41, 0), Vector3(1, 0.18, 1), 12)
			shapes._cylinder(surface, size, Vector3(0, -0.17, 0), Vector3(0.71, 0.37, 0.71), 12)
			_taper(surface, size, shapes, Vector3(0, 0.10, 0), Vector3(1, 0.18, 1), 0.36, 0.49, 10)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.40, -0.16, 0), Vector3(0.08, 0.43, 0.15))
			_hoop(surface, size, shapes, Vector3(0, 0.28, 0), Vector3(0.74, 0.50, 0.44), 0.37, Basis(Vector3.RIGHT, PI / 2))
			shapes._box(surface, size, Vector3(0, -0.36, 0.42), Vector3(0.23, 0.12, 0.16))
		"pocket_compass":
			shapes._cylinder(surface, size, Vector3(0, -0.17, 0.12), Vector3(1, 0.66, 0.73), 12)
			_hoop(surface, size, shapes, Vector3(0, 0.29, 0.12), Vector3(1, 1.05, 0.73), 0.40)
			_hoop(surface, size, shapes, Vector3(0, -0.02, -0.35), Vector3(0.38, 1.5, 0.29), 0.27)
			shapes._cone(surface, size, Vector3(0.08, 0.27, 0.07), Vector3(0.51, 0.17, 0.17), true)
			shapes._box(surface, size, Vector3(-0.18, 0.22, 0.07), Vector3(0.21, 0.13, 0.064))
		"binoculars":
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.25, -0.13, 0), Vector3(0.47, 0.68, 0.97), 10)
				shapes._cylinder(surface, size, Vector3(side * 0.25, 0.20, 0), Vector3(0.35, 0.36, 0.71), 8)
				_hoop(surface, size, shapes, Vector3(side * 0.25, 0.42, 0), Vector3(0.38, 0.95, 0.77), 0.31)
				_hoop(surface, size, shapes, Vector3(side * 0.25, -0.44, 0), Vector3(0.49, 1.05, 1), 0.37)
			shapes._box(surface, size, Vector3(0, 0.04, 0), Vector3(0.46, 0.33, 0.36))
			shapes._cylinder(surface, size, Vector3(0, 0.27, 0), Vector3(0.20, 0.16, 0.42), 8)
		"toy_folding_stool":
			shapes._box(surface, size, Vector3(0, 0.39, 0), Vector3(1, 0.21, 0.96))
			for z in [-0.36, 0.36]:
				for side in [-1, 1]:
					_beam(surface, size, shapes, Vector3(side * 0.36, -0.45, z), Vector3(-side * 0.39, 0.32, z), 0.087)
			for x in [-0.36, 0.36]:
				_beam(surface, size, shapes, Vector3(x, -0.44, -0.40), Vector3(x, -0.44, 0.40), 0.087)
		"toy_camping_tent":
			shapes._box(surface, size, Vector3(0, -0.45, 0), Vector3(0.96, 0.10, 0.91))
			for side in [-1, 1]:
				var roof_angle: float = -side * 0.48
				shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.015, side * 0.22), Vector3(0.94, 0.96, 0.055), Basis(Vector3.RIGHT, roof_angle))
				_beam(surface, size, shapes, Vector3(0.45, -0.44, side * 0.45), Vector3(0.45, 0.46, 0), 0.059)
			shapes._box(surface, size, Vector3(-0.42, -0.21, 0), Vector3(0.055, 0.37, 0.49))
		"toy_sleeping_bag":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.89, 0.90, 0.90), 12, true)
			for x in [-0.25, 0.25]:
				shapes._cylinder(surface, size, Vector3(x, 0, 0), Vector3(0.13, 1, 1), 12, true)
				shapes._box(surface, size, Vector3(x, 0.43, -0.06), Vector3(0.18, 0.14, 0.28))
			_hoop(surface, size, shapes, Vector3(0.42, 0, 0), Vector3(0.88, 0.83, 0.83), 0.28, Basis(Vector3.BACK, PI / 2))
		"camp_mess_tin":
			_taper(surface, size, shapes, Vector3(0, -0.21, 0), Vector3(1, 0.55, 0.94), 0.49, 0.39, 12)
			shapes._cylinder(surface, size, Vector3(0, 0.09, 0), Vector3(1, 0.12, 1), 12)
			shapes._box(surface, size, Vector3(0, 0.19, 0), Vector3(0.23, 0.09, 0.28))
			_hoop(surface, size, shapes, Vector3(0, 0.14, 0), Vector3(0.92, 0.59, 0.73), 0.42, Basis(Vector3.RIGHT, PI / 2))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, 0.03, 0), Vector3(0.11, 0.22, 0.15))
		"toy_snowshoe":
			_hoop(surface, size, shapes, Vector3(-0.04, -0.27, 0), Vector3(0.91, 1.3, 1), 0.39)
			shapes._box(surface, size, Vector3(0.40, -0.27, 0), Vector3(0.18, 0.23, 0.22))
			for x in [-0.26, 0.01, 0.18]:
				shapes._box(surface, size, Vector3(x, -0.25, 0), Vector3(0.072, 0.29, 0.73))
			for z in [-0.17, 0.17]:
				shapes._box(surface, size, Vector3(-0.03, -0.24, z), Vector3(0.72, 0.24, 0.070))
			_hoop(surface, size, shapes, Vector3(-0.13, 0.14, 0), Vector3(0.72, 0.23, 0.74), 0.32, Basis(Vector3.FORWARD, PI / 2))
		"bike_bell":
			var dome := SphereMesh.new()
			dome.is_hemisphere = true
			dome.radial_segments = 10
			dome.rings = 4
			shapes._append(surface, dome, size, Vector3(-0.12, -0.20, 0), Vector3(0.76, 0.69, 1))
			shapes._cylinder(surface, size, Vector3(-0.12, -0.20, 0), Vector3(0.77, 0.18, 0.98), 10)
			_hoop(surface, size, shapes, Vector3(-0.14, -0.24, 0), Vector3(0.65, 0.63, 0.52), 0.30, Basis(Vector3.RIGHT, PI / 2))
			shapes._box(surface, size, Vector3(0.35, -0.16, 0.02), Vector3(0.29, 0.17, 0.31))
		"sports_medal":
			shapes._cylinder(surface, size, Vector3(0, -0.18, 0.29), Vector3(0.69, 0.63, 0.41), 12)
			_hoop(surface, size, shapes, Vector3(0, 0.23, 0.29), Vector3(0.64, 1.3, 0.38), 0.39)
			shapes._cylinder(surface, size, Vector3(0, 0.20, 0.29), Vector3(0.21, 0.30, 0.11), 5)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.20, 0.10, -0.17), Vector3(0.17, 0.27, 0.63), -side * 0.54)
			shapes._box(surface, size, Vector3(0, 0.10, -0.41), Vector3(0.83, 0.27, 0.13))
		"mini_kettlebell":
			_oval(surface, size, shapes, Vector3(0, -0.17, 0), Vector3(0.98, 0.65, 0.96))
			shapes._cylinder(surface, size, Vector3(0, -0.43, 0), Vector3(0.7, 0.13, 0.68), 10)
			_hoop(surface, size, shapes, Vector3(0, 0.22, 0), Vector3(0.83, 0.24, 0.54), 0.33, Basis(Vector3.RIGHT, PI / 2))
		"toy_curling_stone":
			_taper(surface, size, shapes, Vector3(0, -0.23, 0), Vector3(1, 0.49, 1), 0.41, 0.5, 12)
			shapes._cylinder(surface, size, Vector3(0, -0.33, 0), Vector3(1, 0.085, 1), 12)
			shapes._box(surface, size, Vector3(0, 0.15, 0), Vector3(0.14, 0.33, 0.19))
			shapes._box(surface, size, Vector3(0.10, 0.35, 0), Vector3(0.5, 0.15, 0.17))
		"toy_boomerang":
			_beam(surface, size, shapes, Vector3(-0.36, 0, 0.25), Vector3(-0.18, 0, -0.18), 0.28, 0.23)
			_beam(surface, size, shapes, Vector3(-0.18, 0, -0.18), Vector3(0.12, 0, -0.32), 0.31, 0.24)
			_beam(surface, size, shapes, Vector3(0.12, 0, -0.32), Vector3(0.36, 0, 0.10), 0.27, 0.23)
		"mini_hurdle":
			for x in [-0.39, 0.39]:
				shapes._box(surface, size, Vector3(x, -0.45, 0), Vector3(0.12, 0.09, 0.97))
				shapes._box(surface, size, Vector3(x, -0.02, 0.21), Vector3(0.07, 0.88, 0.13))
			shapes._box(surface, size, Vector3(0, 0.39, 0.21), Vector3(1, 0.17, 0.11))
		"mini_starting_blocks":
			shapes._box(surface, size, Vector3(0, -0.4, 0), Vector3(0.98, 0.18, 0.21))
			for offset in [Vector3(-0.23, -0.01, -0.28), Vector3(0.17, -0.01, 0.28)]:
				shapes._append(surface, BoxMesh.new(), size, offset, Vector3(0.27, 0.21, 0.41), Basis(Vector3.BACK, -0.8))
				shapes._box(surface, size, offset - Vector3(0.05, 0.25, 0), Vector3(0.2, 0.33, 0.28))
		"toy_bowling_ball":
			var ball := SphereMesh.new()
			ball.radial_segments = 12
			ball.rings = 8
			shapes._append(surface, ball, size, Vector3(0, -0.025, 0), Vector3(0.95, 0.95, 0.95))
			for center in [Vector3(-0.15, 0.41, 0.04), Vector3(0.14, 0.41, 0.03), Vector3(0, 0.36, -0.20)]:
				_hoop(surface, size, shapes, center, Vector3(0.18, 0.13, 0.16), 0.31)
		"croquet_wicket":
			for x in [-0.43, 0.43]:
				shapes._cylinder(surface, size, Vector3(x, -0.07, 0), Vector3(0.068, 0.8, 0.78), 8)
				shapes._cylinder(surface, size, Vector3(x, 0.20, 0), Vector3(0.091, 0.13, 0.88), 8)
			_beam(surface, size, shapes, Vector3(-0.43, 0.29, 0), Vector3(-0.29, 0.44, 0), 0.075, 0.75)
			_beam(surface, size, shapes, Vector3(-0.29, 0.44, 0), Vector3(0.29, 0.44, 0), 0.07, 0.75)
			_beam(surface, size, shapes, Vector3(0.29, 0.44, 0), Vector3(0.43, 0.29, 0), 0.075, 0.75)
		"mini_balance_board":
			_oval(surface, size, shapes, Vector3(0, 0.30, 0), Vector3(1, 0.26, 0.99))
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.35, 0.68, 0.79), 10, false, true)
			for x in [-0.28, 0.28]:
				shapes._box(surface, size, Vector3(x, 0.39, 0), Vector3(0.22, 0.1, 0.57))
		"toy_field_hockey_stick":
			_beam(surface, size, shapes, Vector3(-0.28, 0.46, 0), Vector3(-0.22, -0.31, 0), 0.19, 0.53)
			_beam(surface, size, shapes, Vector3(-0.22, -0.31, 0), Vector3(0.02, -0.37, 0), 0.18, 0.69)
			_beam(surface, size, shapes, Vector3(0.02, -0.37, 0), Vector3(0.33, -0.33, 0), 0.17, 0.71)
			_beam(surface, size, shapes, Vector3(0.33, -0.33, 0), Vector3(0.40, -0.26, 0), 0.15, 0.72)
		"mini_basketball_hoop":
			shapes._box(surface, size, Vector3(0, 0.22, -0.42), Vector3(0.99, 0.53, 0.13))
			shapes._box(surface, size, Vector3(0, 0.07, -0.28), Vector3(0.29, 0.11, 0.26))
			_hoop(surface, size, shapes, Vector3(0, 0.05, 0.09), Vector3(0.71, 0.16, 0.79), 0.41)
			for side in [-1, 1]:
				_beam(surface, size, shapes, Vector3(side * 0.32, 0.02, 0.10), Vector3(side * 0.18, -0.37, 0.10), 0.04)
			_hoop(surface, size, shapes, Vector3(0, -0.37, 0.09), Vector3(0.37, 0.09, 0.44), 0.44)
		"mini_table_tennis_net":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.44, -0.38, 0), Vector3(0.12, 0.22, 0.98))
				shapes._cylinder(surface, size, Vector3(side * 0.44, 0.08, 0), Vector3(0.048, 0.81, 0.22), 6)
			for y in [-0.15, 0.03, 0.21, 0.39]:
				shapes._box(surface, size, Vector3(0, y, 0), Vector3(0.88, 0.045, 0.1))
			for x in [-0.35, -0.21, -0.07, 0.07, 0.21, 0.35]:
				shapes._box(surface, size, Vector3(x, 0.12, 0), Vector3(0.014, 0.58, 0.08))
		"sports_agility_cone":
			shapes._box(surface, size, Vector3(0, -0.43, 0), Vector3(1, 0.13, 1))
			_taper(surface, size, shapes, Vector3.ZERO, Vector3(0.83, 0.83, 0.83), 0.08, 0.5, 10)
			shapes._cylinder(surface, size, Vector3(0, -0.31, 0), Vector3(0.79, 0.065, 0.79), 10)
		_:
			return false
	return true

static func _oval(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 10
	mesh.rings = 4
	shapes._append(surface, mesh, size, center, scale)

static func _hoop(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, inner_radius: float, rotation := Basis.IDENTITY) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = inner_radius
	mesh.outer_radius = 0.5
	mesh.rings = 12
	mesh.ring_segments = 6
	shapes._append(surface, mesh, size, center, scale, rotation)

static func _taper(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, top: float, bottom: float, sides: int, rotation := Basis.IDENTITY) -> void:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = top
	mesh.bottom_radius = bottom
	mesh.radial_segments = sides
	mesh.rings = 0
	shapes._append(surface, mesh, size, center, scale, rotation)

static func _beam(surface: SurfaceTool, size: Vector3, shapes: Script, start: Vector3, end: Vector3, width: float, depth := 0.0) -> void:
	var axis := end - start
	var along := axis.normalized()
	var across := Vector3.RIGHT if is_equal_approx(absf(along.z), 1.0) else along.cross(Vector3.BACK).normalized()
	var rotation := Basis(across, along, across.cross(along))
	shapes._append(surface, BoxMesh.new(), size, (start + end) / 2.0, Vector3(width, axis.length(), depth if depth > 0 else width), rotation)
