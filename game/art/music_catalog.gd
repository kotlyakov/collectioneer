extends RefCounted

const ITEMS := [
	{"type": "headphones", "name": "Накладные наушники", "size_m": Vector3(0.17, 0.18, 0.072), "mass_kg": 0.22},
	{"type": "desk_microphone", "name": "Настольный микрофон", "size_m": Vector3(0.085, 0.18, 0.085), "mass_kg": 0.31},
	{"type": "boombox", "name": "Магнитола", "size_m": Vector3(0.25, 0.15, 0.082), "mass_kg": 0.67},
	{"type": "pocket_radio", "name": "Карманный радиоприёмник", "size_m": Vector3(0.072, 0.145, 0.030), "mass_kg": 0.11},
	{"type": "audio_cassette", "name": "Аудиокассета", "size_m": Vector3(0.10, 0.012, 0.064), "mass_kg": 0.035},
	{"type": "vinyl_record", "name": "Виниловая пластинка", "size_m": Vector3(0.175, 0.004, 0.175), "mass_kg": 0.049},
	{"type": "record_player", "name": "Мини-проигрыватель пластинок", "size_m": Vector3(0.24, 0.065, 0.21), "mass_kg": 0.68},
	{"type": "desktop_speaker", "name": "Настольная колонка", "size_m": Vector3(0.095, 0.16, 0.094), "mass_kg": 0.37},
	{"type": "audio_mixer", "name": "Пульт звукорежиссёра", "size_m": Vector3(0.16, 0.045, 0.12), "mass_kg": 0.28},
	{"type": "reel_recorder", "name": "Мини-модель катушечного магнитофона", "size_m": Vector3(0.14, 0.14, 0.063), "mass_kg": 0.18},
	{"type": "jukebox", "name": "Мини-модель музыкального автомата", "size_m": Vector3(0.095, 0.16, 0.060), "mass_kg": 0.13},
	{"type": "kalimba", "name": "Калимба", "size_m": Vector3(0.098, 0.030, 0.13), "mass_kg": 0.13},
	{"type": "harmonica", "name": "Губная гармошка", "size_m": Vector3(0.10, 0.023, 0.032), "mass_kg": 0.066},
	{"type": "pan_flute", "name": "Флейта Пана", "size_m": Vector3(0.115, 0.021, 0.14), "mass_kg": 0.065},
	{"type": "recorder_flute", "name": "Блокфлейта", "size_m": Vector3(0.28, 0.032, 0.032), "mass_kg": 0.083},
	{"type": "ocarina", "name": "Окарина", "size_m": Vector3(0.12, 0.044, 0.095), "mass_kg": 0.096},
	{"type": "musical_triangle", "name": "Музыкальный треугольник", "size_m": Vector3(0.13, 0.015, 0.12), "mass_kg": 0.088},
	{"type": "tambourine", "name": "Бубен", "size_m": Vector3(0.15, 0.042, 0.15), "mass_kg": 0.12},
	{"type": "maraca", "name": "Маракас", "size_m": Vector3(0.15, 0.064, 0.064), "mass_kg": 0.048},
	{"type": "castanets", "name": "Кастаньеты", "size_m": Vector3(0.067, 0.036, 0.057), "mass_kg": 0.032},
	{"type": "handbell", "name": "Ручной колокольчик", "size_m": Vector3(0.065, 0.11, 0.065), "mass_kg": 0.081},
	{"type": "cabasa", "name": "Кабаса", "size_m": Vector3(0.080, 0.15, 0.080), "mass_kg": 0.14},
	{"type": "metronome", "name": "Механический метроном", "size_m": Vector3(0.083, 0.15, 0.082), "mass_kg": 0.21},
	{"type": "mini_accordion", "name": "Мини-аккордеон", "size_m": Vector3(0.19, 0.12, 0.066), "mass_kg": 0.29},
	{"type": "mini_violin", "name": "Мини-скрипка со смычком", "size_m": Vector3(0.23, 0.047, 0.092), "mass_kg": 0.078},
	{"type": "mini_trumpet", "name": "Мини-труба", "size_m": Vector3(0.22, 0.096, 0.064), "mass_kg": 0.15},
	{"type": "mini_harp", "name": "Мини-арфа", "size_m": Vector3(0.13, 0.19, 0.045), "mass_kg": 0.12},
	{"type": "music_box", "name": "Музыкальная шкатулка", "size_m": Vector3(0.10, 0.11, 0.081), "mass_kg": 0.15},
	{"type": "mini_bongos", "name": "Парные мини-бонго", "size_m": Vector3(0.21, 0.095, 0.125), "mass_kg": 0.23},
	{"type": "mini_cajon", "name": "Мини-кахон", "size_m": Vector3(0.11, 0.18, 0.11), "mass_kg": 0.16},
	{"type": "guiro", "name": "Гуиро со скребком", "size_m": Vector3(0.14, 0.063, 0.071), "mass_kg": 0.075},
	{"type": "rainstick", "name": "Посох дождя", "size_m": Vector3(0.064, 0.24, 0.061), "mass_kg": 0.13},
	{"type": "double_agogo", "name": "Двойной колокол агого", "size_m": Vector3(0.14, 0.15, 0.055), "mass_kg": 0.15},
	{"type": "claves", "name": "Парные палочки клавес", "size_m": Vector3(0.18, 0.029, 0.082), "mass_kg": 0.078},
	{"type": "vibraslap", "name": "Вибраслэп", "size_m": Vector3(0.17, 0.11, 0.063), "mass_kg": 0.12},
	{"type": "woodblock", "name": "Щелевой вуд-блок", "size_m": Vector3(0.103, 0.066, 0.083), "mass_kg": 0.12},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"headphones":
			var band := [
				Vector3(-0.43, -0.16, 0), Vector3(-0.43, 0.19, 0), Vector3(-0.31, 0.36, 0),
				Vector3(-0.13, 0.45, 0), Vector3(0.13, 0.45, 0), Vector3(0.31, 0.36, 0),
				Vector3(0.43, 0.19, 0), Vector3(0.43, -0.16, 0),
			]
			for i in range(1, band.size()):
				_beam(surface, size, shapes, band[i - 1], band[i], 0.09, 0.47)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.36, -0.26, 0), Vector3(0.26, 0.45, 0.99), 8, true)
				shapes._cylinder(surface, size, Vector3(side * 0.22, -0.26, 0), Vector3(0.10, 0.39, 0.82), 8, true)
		"desk_microphone":
			shapes._cylinder(surface, size, Vector3(0, -0.43, 0), Vector3(0.98, 0.13, 0.98), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.20, 0), Vector3(0.22, 0.43, 0.22), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.07, 0), Vector3(0.40, 0.24, 0.40), 8)
			_sphere(surface, size, shapes, Vector3(0, 0.27, 0), Vector3(0.71, 0.45, 0.71))
			shapes._cylinder(surface, size, Vector3(0, 0.24, 0), Vector3(0.72, 0.047, 0.72), 8)
		"boombox":
			shapes._box(surface, size, Vector3(0, -0.11, -0.05), Vector3(0.99, 0.75, 0.84))
			shapes._box(surface, size, Vector3(0, 0.445, -0.12), Vector3(0.62, 0.10, 0.32))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.275, 0.32, -0.12), Vector3(0.07, 0.24, 0.26))
				shapes._cylinder(surface, size, Vector3(side * 0.30, -0.14, 0.41), Vector3(0.31, 0.51, 0.17), 10, false, true)
			shapes._box(surface, size, Vector3(0, -0.20, 0.41), Vector3(0.25, 0.29, 0.13))
			shapes._box(surface, size, Vector3(0, 0.10, 0.40), Vector3(0.29, 0.10, 0.10))
		"pocket_radio":
			shapes._box(surface, size, Vector3(0, -0.17, 0), Vector3(0.98, 0.64, 0.88))
			shapes._cylinder(surface, size, Vector3(0.37, 0.19, -0.20), Vector3(0.11, 0.60, 0.24), 6)
			shapes._box(surface, size, Vector3(-0.06, 0.04, 0.44), Vector3(0.63, 0.12, 0.11))
			for y in [-0.12, -0.20, -0.28, -0.36]:
				shapes._box(surface, size, Vector3(0, y, 0.45), Vector3(0.70, 0.026, 0.09))
		"audio_cassette":
			shapes._box(surface, size, Vector3(0, -0.15, 0), Vector3(0.99, 0.63, 0.99))
			shapes._box(surface, size, Vector3(0, 0.18, 0.34), Vector3(0.70, 0.63, 0.24))
			shapes._box(surface, size, Vector3(0, 0.17, -0.16), Vector3(0.23, 0.11, 0.12))
			for x in [-0.25, 0.25]:
				_rim(surface, size, shapes, Vector3(x, 0.13, -0.16), Vector3(0.18, 0.95, 0.27))
		"vinyl_record":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.99, 0.48, 0.99), 16)
			shapes._cylinder(surface, size, Vector3(0, 0.24, 0), Vector3(0.35, 0.49, 0.35), 10)
			_rim(surface, size, shapes, Vector3(0, 0.22, 0), Vector3(0.12, 1.15, 0.12))
		"record_player":
			shapes._box(surface, size, Vector3(0, -0.21, 0), Vector3(0.99, 0.57, 0.99))
			shapes._cylinder(surface, size, Vector3(-0.12, 0.15, -0.01), Vector3(0.68, 0.18, 0.78), 16)
			shapes._cylinder(surface, size, Vector3(-0.12, 0.25, -0.01), Vector3(0.038, 0.18, 0.043), 6)
			shapes._cylinder(surface, size, Vector3(0.36, 0.21, -0.34), Vector3(0.15, 0.28, 0.16), 6)
			shapes._box(surface, size, Vector3(0.34, 0.39, -0.09), Vector3(0.04, 0.12, 0.54), -0.10)
			shapes._box(surface, size, Vector3(0.27, 0.36, 0.18), Vector3(0.09, 0.18, 0.15), -0.40)
		"desktop_speaker":
			shapes._box(surface, size, Vector3(0, 0, -0.09), Vector3(0.99, 0.99, 0.81))
			shapes._cylinder(surface, size, Vector3(0, -0.16, 0.35), Vector3(0.80, 0.46, 0.19), 12, false, true)
			shapes._cylinder(surface, size, Vector3(0, -0.16, 0.45), Vector3(0.32, 0.18, 0.09), 8, false, true)
			shapes._cylinder(surface, size, Vector3(0, 0.25, 0.36), Vector3(0.37, 0.22, 0.22), 8, false, true)
		"audio_mixer":
			shapes._box(surface, size, Vector3(0, -0.17, 0), Vector3(0.99, 0.65, 0.99))
			for x in [-0.35, -0.12, 0.12, 0.35]:
				shapes._cylinder(surface, size, Vector3(x, 0.31, -0.30), Vector3(0.12, 0.35, 0.15), 6)
				shapes._box(surface, size, Vector3(x, 0.19, 0.18), Vector3(0.027, 0.09, 0.47))
				shapes._box(surface, size, Vector3(x, 0.29, 0.16 + x * 0.39), Vector3(0.13, 0.25, 0.11))
		"reel_recorder":
			shapes._box(surface, size, Vector3(0, -0.02, -0.11), Vector3(0.99, 0.95, 0.76))
			for x in [-0.245, 0.245]:
				shapes._cylinder(surface, size, Vector3(x, 0.22, 0.31), Vector3(0.42, 0.42, 0.15), 10, false, true)
				shapes._cylinder(surface, size, Vector3(x, 0.22, 0.43), Vector3(0.14, 0.14, 0.12), 6, false, true)
				for angle in [0, TAU / 3, 2 * TAU / 3]:
					var spoke := Vector3(cos(angle), sin(angle), 0)
					var hub := Vector3(x, 0.22, 0.42)
					_beam(surface, size, shapes, hub + spoke * 0.065, hub + spoke * 0.18, 0.044, 0.11)
			shapes._box(surface, size, Vector3(0, -0.10, 0.36), Vector3(0.32, 0.16, 0.22))
			shapes._box(surface, size, Vector3(0, -0.35, 0.34), Vector3(0.66, 0.11, 0.15))
		"jukebox":
			shapes._box(surface, size, Vector3(0, -0.13, -0.04), Vector3(0.97, 0.72, 0.88))
			shapes._cylinder(surface, size, Vector3(0, 0.22, -0.04), Vector3(0.97, 0.55, 0.88), 12, false, true)
			shapes._cylinder(surface, size, Vector3(0, 0.22, 0.40), Vector3(0.74, 0.41, 0.18), 12, false, true)
			shapes._box(surface, size, Vector3(0, 0.03, 0.41), Vector3(0.72, 0.11, 0.16))
			for x in [-0.22, -0.11, 0, 0.11, 0.22]:
				shapes._box(surface, size, Vector3(x, -0.24, 0.43), Vector3(0.038, 0.27, 0.12))
		"kalimba":
			shapes._box(surface, size, Vector3(0, -0.15, 0.01), Vector3(0.90, 0.69, 0.95))
			_rim(surface, size, shapes, Vector3(0, 0.21, 0.22), Vector3(0.30, 0.68, 0.22))
			shapes._box(surface, size, Vector3(0, 0.31, -0.30), Vector3(0.85, 0.27, 0.12))
			for tine in range(-3, 4):
				var length := 0.56 - absf(tine) * 0.10
				shapes._box(surface, size, Vector3(tine * 0.115, 0.43, -0.35 + length * 0.5), Vector3(0.055, 0.11, length))
		"harmonica":
			for rail in [-1, 1]:
				shapes._box(surface, size, Vector3(0, rail * 0.35, 0), Vector3(0.99, 0.29, 0.99))
			shapes._box(surface, size, Vector3(0, 0, -0.31), Vector3(0.97, 0.43, 0.32))
			for divider in range(8):
				shapes._box(surface, size, Vector3(-0.46 + divider * 0.131, 0, 0.13), Vector3(0.056, 0.46, 0.70))
		"pan_flute":
			for pipe in range(6):
				var length := 0.96 - pipe * 0.125
				var x := -0.40 + pipe * 0.16
				shapes._cylinder(surface, size, Vector3(x, 0, -0.48 + length * 0.5), Vector3(0.16, 0.96, length), 6, false, true)
			shapes._box(surface, size, Vector3(0, 0.38, -0.27), Vector3(0.99, 0.23, 0.095))
		"recorder_flute":
			shapes._cylinder(surface, size, Vector3(0.10, 0, 0), Vector3(0.79, 0.64, 0.64), 8, true)
			shapes._cylinder(surface, size, Vector3(-0.31, 0, 0), Vector3(0.16, 0.97, 0.97), 10, true)
			shapes._box(surface, size, Vector3(-0.43, -0.07, 0), Vector3(0.13, 0.43, 0.74))
			shapes._cylinder(surface, size, Vector3(0.46, 0, 0), Vector3(0.07, 0.82, 0.82), 8, true)
			for hole in range(5):
				_rim(surface, size, shapes, Vector3(-0.15 + hole * 0.11, 0.28, 0), Vector3(0.05, 0.60, 0.37))
		"ocarina":
			_sphere(surface, size, shapes, Vector3(-0.04, 0, -0.07), Vector3(0.91, 0.96, 0.84))
			shapes._box(surface, size, Vector3(0.22, -0.06, 0.30), Vector3(0.31, 0.56, 0.31), 0.32)
			for x in [-0.25, -0.07, 0.11, 0.27]:
				var y := 0.44 - absf(x + 0.04) * 0.36
				_rim(surface, size, shapes, Vector3(x, y, -0.06), Vector3(0.11, 0.44, 0.15))
		"musical_triangle":
			var top := Vector3(0, 0, -0.45)
			var left := Vector3(-0.45, 0, 0.42)
			var right := Vector3(0.44, 0, 0.42)
			_beam(surface, size, shapes, left, top, 0.062, 0.86, Vector3.UP)
			_beam(surface, size, shapes, top, right, 0.062, 0.86, Vector3.UP)
			_beam(surface, size, shapes, left, Vector3(0.31, 0, 0.42), 0.062, 0.86, Vector3.UP)
		"tambourine":
			shapes._cylinder(surface, size, Vector3(0, 0.40, 0), Vector3(0.99, 0.19, 0.99), 12)
			shapes._ring(surface, size, Vector3(0, -0.30, 0), Vector3(0.99, 0.78, 0.99))
			for angle in [0, TAU / 3, 2 * TAU / 3]:
				var pin := Vector3(cos(angle) * 0.39, -0.02, sin(angle) * 0.39)
				shapes._cylinder(surface, size, pin, Vector3(0.095, 0.64, 0.095), 4)
				for y in [-0.16, 0.14]:
					shapes._cylinder(surface, size, Vector3(pin.x, y, pin.z), Vector3(0.21, 0.10, 0.21), 5)
		"maraca":
			_sphere(surface, size, shapes, Vector3(-0.235, 0, 0), Vector3(0.52, 0.99, 0.99))
			shapes._cylinder(surface, size, Vector3(0.19, 0, 0), Vector3(0.61, 0.29, 0.29), 8, true)
			shapes._cylinder(surface, size, Vector3(0.43, 0, 0), Vector3(0.13, 0.39, 0.39), 8, true)
		"castanets":
			for side in [-1, 1]:
				_sphere(surface, size, shapes, Vector3(-0.06, side * 0.19, 0), Vector3(0.85, 0.61, 0.99))
			shapes._box(surface, size, Vector3(0.32, 0, 0), Vector3(0.35, 0.56, 0.52))
			_rim(surface, size, shapes, Vector3(0.36, 0.25, 0), Vector3(0.25, 0.70, 0.45))
		"handbell":
			_taper(surface, size, shapes, Vector3(0, -0.18, 0), Vector3(0.96, 0.55, 0.96), 10, 0.34)
			shapes._cylinder(surface, size, Vector3(0, -0.42, 0), Vector3(0.99, 0.14, 0.99), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.26, 0), Vector3(0.23, 0.44, 0.23), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.42, 0), Vector3(0.36, 0.15, 0.36), 8)
		"cabasa":
			shapes._cylinder(surface, size, Vector3(0, -0.24, 0), Vector3(0.38, 0.51, 0.38), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.21, 0), Vector3(0.78, 0.52, 0.78), 10)
			for y in [-0.02, 0.15, 0.27, 0.44]:
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(0.99, 0.10, 0.99), 10)
		"metronome":
			_taper(surface, size, shapes, Vector3(0, -0.01, -0.07), Vector3(0.98, 0.94, 0.83), 4, 0.20, Basis(Vector3.UP, PI / 4))
			shapes._box(surface, size, Vector3(0, -0.43, 0), Vector3(0.99, 0.13, 0.99))
			_beam(surface, size, shapes, Vector3(-0.04, -0.28, 0.30), Vector3(0.17, 0.42, 0.06), 0.048, 0.065)
			shapes._box(surface, size, Vector3(0.095, 0.17, 0.145), Vector3(0.18, 0.12, 0.15))
		"mini_accordion":
			shapes._box(surface, size, Vector3(-0.34, 0, -0.06), Vector3(0.31, 0.99, 0.76))
			shapes._box(surface, size, Vector3(0.35, 0, 0), Vector3(0.29, 0.98, 0.98))
			shapes._box(surface, size, Vector3(0, 0, -0.015), Vector3(0.41, 0.74, 0.65))
			for x in [-0.17, -0.085, 0, 0.085, 0.17]:
				shapes._box(surface, size, Vector3(x, 0, -0.015), Vector3(0.035, 0.86, 0.85))
			for y in [-0.35, -0.21, -0.07, 0.07, 0.21, 0.35]:
				shapes._box(surface, size, Vector3(-0.35, y, 0.36), Vector3(0.22, 0.11, 0.24))
		"mini_violin":
			shapes._cylinder(surface, size, Vector3(-0.32, -0.12, -0.07), Vector3(0.35, 0.60, 0.84), 10)
			shapes._cylinder(surface, size, Vector3(-0.17, -0.12, -0.07), Vector3(0.28, 0.60, 0.57), 8)
			shapes._cylinder(surface, size, Vector3(-0.05, -0.12, -0.07), Vector3(0.22, 0.60, 0.69), 8)
			shapes._box(surface, size, Vector3(0.22, 0.08, -0.07), Vector3(0.40, 0.35, 0.20))
			shapes._box(surface, size, Vector3(-0.20, 0.25, -0.07), Vector3(0.04, 0.27, 0.35))
			shapes._box(surface, size, Vector3(-0.32, 0.24, -0.07), Vector3(0.16, 0.15, 0.18))
			shapes._box(surface, size, Vector3(-0.39, 0.23, -0.26), Vector3(0.13, 0.11, 0.21), -0.16)
			shapes._cylinder(surface, size, Vector3(0.42, 0.13, -0.07), Vector3(0.16, 0.60, 0.30), 8, false, true)
			for z in [-0.12, -0.02]:
				shapes._box(surface, size, Vector3(0.03, 0.37, z), Vector3(0.69, 0.045, 0.024))
			shapes._box(surface, size, Vector3(0.03, 0.36, 0.34), Vector3(0.89, 0.075, 0.045), -0.12)
			shapes._box(surface, size, Vector3(-0.36, 0.34, 0.30), Vector3(0.10, 0.16, 0.11))
		"mini_trumpet":
			shapes._cylinder(surface, size, Vector3(-0.12, -0.03, 0), Vector3(0.68, 0.16, 0.20), 8, true)
			shapes._cylinder(surface, size, Vector3(-0.08, -0.30, 0), Vector3(0.57, 0.14, 0.18), 6, true)
			for x in [-0.35, 0.19]:
				shapes._cylinder(surface, size, Vector3(x, -0.16, 0), Vector3(0.063, 0.35, 0.19), 6)
			_taper(surface, size, shapes, Vector3(0.34, 0, 0), Vector3(0.96, 0.30, 0.99), 10, 0.20, Basis(Vector3.BACK, PI / 2))
			shapes._cylinder(surface, size, Vector3(-0.45, -0.03, 0), Vector3(0.085, 0.23, 0.29), 8, true)
			for x in [-0.21, -0.08, 0.05]:
				shapes._cylinder(surface, size, Vector3(x, -0.01, 0), Vector3(0.056, 0.62, 0.26), 6)
				shapes._cylinder(surface, size, Vector3(x, 0.32, 0), Vector3(0.10, 0.055, 0.32), 6)
		"mini_harp":
			var post_top := Vector3(-0.38, 0.40, 0)
			var post_foot := Vector3(-0.37, -0.39, 0)
			var shoulder := Vector3(0.38, 0.11, 0)
			_beam(surface, size, shapes, post_foot, post_top, 0.10, 0.59)
			_beam(surface, size, shapes, post_top, Vector3(-0.13, 0.44, 0), 0.10, 0.55)
			_beam(surface, size, shapes, Vector3(-0.13, 0.44, 0), shoulder, 0.09, 0.50)
			_beam(surface, size, shapes, post_foot, shoulder, 0.14, 0.79)
			for x in [-0.25, -0.13, -0.01, 0.11, 0.23]:
				var bottom: float = -0.39 + (x + 0.37) * 0.50 / 0.75
				var top := 0.44 - maxf(x + 0.13, 0) * 0.33 / 0.51
				_beam(surface, size, shapes, Vector3(x, bottom, 0), Vector3(x, top, 0), 0.015, 0.06)
			shapes._box(surface, size, Vector3(-0.32, -0.44, 0), Vector3(0.30, 0.11, 0.99))
		"music_box":
			shapes._box(surface, size, Vector3(0, -0.32, 0), Vector3(0.99, 0.35, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.455, -0.07, 0), Vector3(0.08, 0.23, 0.98))
			shapes._box(surface, size, Vector3(0, -0.07, 0.45), Vector3(0.83, 0.23, 0.08))
			shapes._box(surface, size, Vector3(0, 0.14, -0.45), Vector3(0.99, 0.71, 0.08))
			shapes._cylinder(surface, size, Vector3(0, -0.08, -0.19), Vector3(0.69, 0.22, 0.28), 8, true)
			for tooth in range(5):
				shapes._box(surface, size, Vector3(-0.25 + tooth * 0.125, -0.07, 0.13), Vector3(0.06, 0.08, 0.32))
		"mini_bongos":
			_taper(surface, size, shapes, Vector3(-0.25, -0.07, 0), Vector3(0.47, 0.83, 0.84), 10, 1.05)
			_taper(surface, size, shapes, Vector3(0.26, -0.13, 0), Vector3(0.39, 0.68, 0.6), 10, 1.05)
			shapes._cylinder(surface, size, Vector3(-0.25, 0.39, 0), Vector3(0.5, 0.17, 0.91), 10)
			shapes._cylinder(surface, size, Vector3(0.26, 0.24, 0), Vector3(0.42, 0.16, 0.66), 10)
			shapes._box(surface, size, Vector3(0, -0.18, 0), Vector3(0.27, 0.22, 0.32))
		"mini_cajon":
			shapes._box(surface, size, Vector3(0, 0.04, -0.025), Vector3(0.92, 0.86, 0.87))
			shapes._box(surface, size, Vector3(0, 0.04, 0.445), Vector3(0.97, 0.88, 0.09))
			for x in [-0.32, 0.32]:
				for z in [-0.32, 0.32]:
					shapes._box(surface, size, Vector3(x, -0.44, z), Vector3(0.17, 0.1, 0.17))
			var port := TorusMesh.new()
			port.inner_radius = 0.38
			port.outer_radius = 0.5
			port.rings = 12
			port.ring_segments = 4
			shapes._append(surface, port, size, Vector3(0, 0.18, -0.45), Vector3(0.37, 0.09, 0.37), Basis(Vector3.RIGHT, PI / 2))
		"guiro":
			_sphere(surface, size, shapes, Vector3(-0.07, -0.06, -0.11), Vector3(0.82, 0.68, 0.73))
			for x in [-0.31, -0.22, -0.13, -0.04, 0.05, 0.14]:
				shapes._box(surface, size, Vector3(x, 0.25, -0.1), Vector3(0.039, 0.12, 0.4))
			shapes._cylinder(surface, size, Vector3(0.04, -0.19, 0.4), Vector3(0.85, 0.09, 0.09), 6, true)
		"rainstick":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.77, 0.92, 0.77), 10)
			for y in [-0.45, 0.45]:
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(1, 0.09, 1), 10)
			for index in range(10):
				var angle := index * 0.81
				var pin := Vector3(cos(angle) * 0.38, -0.32 + index * 0.07, sin(angle) * 0.38)
				_sphere(surface, size, shapes, pin, Vector3(0.11, 0.029, 0.11))
		"double_agogo":
			for bell in [Vector3(-0.23, -0.13, 0), Vector3(0.24, 0.015, 0)]:
				var tall := 0.63 if bell.x < 0 else 0.45
				_taper(surface, size, shapes, bell, Vector3(0.43, tall, 0.89), 5, 0.45)
				shapes._cylinder(surface, size, bell - Vector3(0, tall * 0.48, 0), Vector3(0.47, 0.045, 0.98), 5)
			_beam(surface, size, shapes, Vector3(-0.23, 0.14, 0), Vector3(0.0, 0.46, 0), 0.06, 0.2)
			_beam(surface, size, shapes, Vector3(0.0, 0.46, 0), Vector3(0.24, 0.22, 0), 0.06, 0.2)
		"claves":
			shapes._cylinder(surface, size, Vector3(-0.04, 0, -0.28), Vector3(0.88, 0.85, 0.27), 10, true)
			var stick := CylinderMesh.new()
			stick.height = 1.0
			stick.radial_segments = 8
			stick.rings = 0
			shapes._append(surface, stick, size, Vector3(0.035, 0, 0.25), Vector3(0.83, 0.88, 0.26), Basis(Vector3.UP, 0.19) * Basis(Vector3.FORWARD, PI / 2))
		"vibraslap":
			_sphere(surface, size, shapes, Vector3(-0.32, 0.25, 0), Vector3(0.33, 0.44, 0.81))
			_beam(surface, size, shapes, Vector3(-0.32, 0.14, 0), Vector3(-0.4, -0.3, 0), 0.05, 0.11)
			_beam(surface, size, shapes, Vector3(-0.4, -0.3, 0), Vector3(0.29, -0.3, 0), 0.045, 0.11)
			shapes._box(surface, size, Vector3(0.26, -0.14, 0), Vector3(0.46, 0.22, 0.99))
			shapes._box(surface, size, Vector3(0.26, 0.08, 0), Vector3(0.42, 0.12, 0.91))
			shapes._box(surface, size, Vector3(0.44, -0.02, 0), Vector3(0.09, 0.2, 0.86))
		"woodblock":
			shapes._box(surface, size, Vector3(0, -0.31, 0), Vector3(0.96, 0.33, 0.98))
			shapes._box(surface, size, Vector3(0, 0.31, -0.06), Vector3(0.9, 0.31, 0.86))
			shapes._box(surface, size, Vector3(0, 0, -0.37), Vector3(0.92, 0.62, 0.24))
			for x in [-0.41, 0.41]:
				shapes._box(surface, size, Vector3(x, 0, -0.09), Vector3(0.13, 0.56, 0.67))
			shapes._box(surface, size, Vector3(0, 0.08, 0.35), Vector3(0.72, 0.09, 0.25))
		_:
			return false
	return true

static func _beam(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector3, to: Vector3, width: float, depth: float, facing := Vector3.BACK) -> void:
	var direction := to - from
	var along := direction.normalized()
	var across := along.cross(facing).normalized()
	var basis := Basis(across, along, across.cross(along))
	shapes._append(surface, BoxMesh.new(), size, (from + to) * 0.5, Vector3(width, direction.length(), depth), basis)

static func _sphere(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 3
	shapes._append(surface, mesh, size, center, scale)

static func _rim(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.29
	mesh.outer_radius = 0.5
	mesh.rings = 6
	mesh.ring_segments = 3
	shapes._append(surface, mesh, size, center, scale)

static func _taper(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, sides: int, tip: float, rotation := Basis.IDENTITY) -> void:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.bottom_radius = 0.5
	mesh.top_radius = tip * 0.5
	mesh.radial_segments = sides
	mesh.rings = 0
	shapes._append(surface, mesh, size, center, scale, rotation)
