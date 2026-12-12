extends RefCounted

const LADYBUG_RADII := Vector3(0.414, 0.47, 0.304)

const ITEMS := [
	{"type": "animal_rabbit", "name": "Кролик", "size_m": Vector3(0.083, 0.091, 0.046), "mass_kg": 0.033, "color": Color("#d5b9ab")},
	{"type": "animal_fox", "name": "Лисица", "size_m": Vector3(0.129, 0.083, 0.053), "mass_kg": 0.054, "color": Color("#d57846")},
	{"type": "animal_hedgehog", "name": "Ёжик", "size_m": Vector3(0.077, 0.047, 0.060), "mass_kg": 0.037, "color": Color("#9b765b")},
	{"type": "animal_kangaroo", "name": "Кенгуру", "size_m": Vector3(0.113, 0.117, 0.046), "mass_kg": 0.051, "color": Color("#be8b67")},
	{"type": "animal_camel", "name": "Одногорбый верблюд", "size_m": Vector3(0.124, 0.110, 0.045), "mass_kg": 0.059, "color": Color("#cba36c")},
	{"type": "animal_rhino", "name": "Носорог", "size_m": Vector3(0.116, 0.070, 0.062), "mass_kg": 0.065, "color": Color("#8f969e")},
	{"type": "animal_moose", "name": "Лось", "size_m": Vector3(0.111, 0.113, 0.073), "mass_kg": 0.056, "color": Color("#997357")},
	{"type": "animal_crocodile", "name": "Крокодил", "size_m": Vector3(0.156, 0.043, 0.065), "mass_kg": 0.057, "color": Color("#769052")},
	{"type": "animal_chameleon", "name": "Хамелеон", "size_m": Vector3(0.099, 0.056, 0.053), "mass_kg": 0.038, "color": Color("#88ac57")},
	{"type": "animal_cobra", "name": "Кобра", "size_m": Vector3(0.072, 0.103, 0.064), "mass_kg": 0.043, "color": Color("#b39d6c")},
	{"type": "animal_flamingo", "name": "Фламинго", "size_m": Vector3(0.079, 0.128, 0.037), "mass_kg": 0.035, "color": Color("#e88c9f")},
	{"type": "animal_pelican", "name": "Пеликан", "size_m": Vector3(0.107, 0.079, 0.051), "mass_kg": 0.047, "color": Color("#cec4aa")},
	{"type": "animal_toucan", "name": "Тукан", "size_m": Vector3(0.099, 0.091, 0.036), "mass_kg": 0.044, "color": Color("#617986")},
	{"type": "animal_hummingbird", "name": "Колибри", "size_m": Vector3(0.093, 0.056, 0.118), "mass_kg": 0.031, "color": Color("#56a396")},
	{"type": "animal_shark", "name": "Акула", "size_m": Vector3(0.134, 0.065, 0.071), "mass_kg": 0.048, "color": Color("#708da9")},
	{"type": "animal_manta", "name": "Скат манта", "size_m": Vector3(0.119, 0.031, 0.122), "mass_kg": 0.041, "color": Color("#617c9c")},
	{"type": "animal_seahorse", "name": "Морской конёк", "size_m": Vector3(0.061, 0.101, 0.035), "mass_kg": 0.034, "color": Color("#d1a353")},
	{"type": "animal_octopus", "name": "Осьминог", "size_m": Vector3(0.102, 0.063, 0.103), "mass_kg": 0.056, "color": Color("#af77a3")},
	{"type": "animal_jellyfish", "name": "Медуза", "size_m": Vector3(0.071, 0.096, 0.071), "mass_kg": 0.037, "color": Color("#9a9bd3")},
	{"type": "animal_butterfly", "name": "Бабочка", "size_m": Vector3(0.061, 0.034, 0.111), "mass_kg": 0.021, "color": Color("#cf83ba")},
	{"type": "animal_dragonfly", "name": "Стрекоза", "size_m": Vector3(0.093, 0.024, 0.108), "mass_kg": 0.023, "color": Color("#54a9aa")},
	{"type": "animal_snail", "name": "Улитка", "size_m": Vector3(0.076, 0.058, 0.042), "mass_kg": 0.032, "color": Color("#b99566")},
	{"type": "animal_ladybug", "name": "Божья коровка", "size_m": Vector3(0.062, 0.035, 0.052), "mass_kg": 0.027, "color": Color("#d45d5c")},
	{"type": "animal_scorpion", "name": "Скорпион", "size_m": Vector3(0.113, 0.058, 0.087), "mass_kg": 0.042, "color": Color("#9f7756")},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"animal_rabbit":
			_body(surface, size, shapes, Vector3(-0.15, -0.13, 0), Vector3(0.59, 0.69, 0.89))
			_body(surface, size, shapes, Vector3(0.24, 0.04, 0), Vector3(0.48, 0.49, 0.63))
			_body(surface, size, shapes, Vector3(-0.37, -0.13, 0), Vector3(0.24, 0.23, 0.48))
			for side in [-1, 1]:
				_link(surface, size, Vector3(0.17, 0.16, side * 0.15), Vector3(0.09 + side * 0.11, 0.48, side * 0.27), 0.105, 0.05)
				shapes._box(surface, size, Vector3(0.12, -0.39, side * 0.22), Vector3(0.43, 0.19, 0.26))
		"animal_fox":
			_body(surface, size, shapes, Vector3(-0.08, -0.08, 0), Vector3(0.63, 0.54, 0.70))
			_body(surface, size, shapes, Vector3(0.24, 0.11, 0), Vector3(0.32, 0.43, 0.66))
			_link(surface, size, Vector3(0.25, 0.08, 0), Vector3(0.49, 0.02, 0), 0.149, 0.035)
			_body(surface, size, shapes, Vector3(-0.30, -0.04, 0.11), Vector3(0.39, 0.39, 0.71), -0.44)
			for side in [-1, 1]:
				_link(surface, size, Vector3(0.23, 0.22, side * 0.19), Vector3(0.21, 0.49, side * 0.27), 0.12, 0.018)
			_legs(surface, size, shapes, -0.27, 0.12, 0.21, 0.095)
		"animal_hedgehog":
			_body(surface, size, shapes, Vector3(-0.08, -0.05, 0), Vector3(0.80, 0.82, 0.92))
			_link(surface, size, Vector3(0.10, -0.15, 0), Vector3(0.49, -0.24, 0), 0.26, 0.062)
			for row in [-1, 0, 1]:
				for x in [-0.29, -0.07, 0.12]:
					_fin(surface, size, Vector3(x - 0.05, 0.01, row * 0.21), Vector3(x + 0.11, 0.09, row * 0.21), Vector3(x - 0.10, 0.49 - absf(row) * 0.12, row * 0.30), 0.08)
		"animal_kangaroo":
			_body(surface, size, shapes, Vector3(0.04, -0.15, 0), Vector3(0.47, 0.67, 0.62), -0.31)
			_body(surface, size, shapes, Vector3(0.27, 0.26, 0), Vector3(0.43, 0.27, 0.44), -0.14)
			_link(surface, size, Vector3(0.13, 0.04, 0), Vector3(0.22, 0.24, 0), 0.13, 0.11)
			_sweep(surface, size, [Vector3(-0.09, -0.21, 0), Vector3(-0.25, -0.38, 0), Vector3(-0.49, -0.43, 0.03)], [0.14, 0.08, 0.023], Vector3.BACK)
			for side in [-1, 1]:
				_link(surface, size, Vector3(0.19, 0.33, side * 0.12), Vector3(0.12, 0.49, side * 0.20), 0.065, 0.025)
				_link(surface, size, Vector3(0.16, 0.02, side * 0.22), Vector3(0.33, -0.12, side * 0.29), 0.064, 0.033)
				shapes._box(surface, size, Vector3(0.14, -0.43, side * 0.26), Vector3(0.43, 0.13, 0.22))
		"animal_camel":
			_body(surface, size, shapes, Vector3(-0.14, -0.09, 0), Vector3(0.65, 0.46, 0.75))
			_body(surface, size, shapes, Vector3(-0.16, 0.15, 0), Vector3(0.39, 0.53, 0.71))
			_link(surface, size, Vector3(0.10, -0.11, 0), Vector3(0.30, 0.30, 0), 0.19, 0.095)
			_body(surface, size, shapes, Vector3(0.33, 0.29, 0), Vector3(0.32, 0.26, 0.56))
			_link(surface, size, Vector3(-0.38, -0.06, 0), Vector3(-0.455, -0.27, 0), 0.048, 0.035)
			_legs(surface, size, shapes, -0.33, 0.08, 0.26, 0.105)
		"animal_rhino":
			_body(surface, size, shapes, Vector3(-0.10, -0.02, 0), Vector3(0.77, 0.67, 0.98))
			_body(surface, size, shapes, Vector3(0.30, -0.16, 0), Vector3(0.37, 0.45, 0.70))
			_fin(surface, size, Vector3(0.30, -0.03, 0), Vector3(0.47, -0.05, 0), Vector3(0.45, 0.34, 0), 0.13)
			for side in [-1, 1]:
				_link(surface, size, Vector3(0.24, 0.05, side * 0.14), Vector3(0.20, 0.26, side * 0.25), 0.075, 0.02)
			_legs(surface, size, shapes, -0.28, 0.13, 0.26, 0.17)
		"animal_moose":
			_body(surface, size, shapes, Vector3(-0.12, -0.04, 0), Vector3(0.74, 0.43, 0.51))
			_link(surface, size, Vector3(0.13, -0.07, 0), Vector3(0.24, 0.21, 0), 0.20, 0.11)
			shapes._box(surface, size, Vector3(0.33, 0.10, 0), Vector3(0.31, 0.19, 0.36), -0.08)
			_legs(surface, size, shapes, -0.33, 0.12, 0.19, 0.075)
			for side in [-1, 1]:
				var root := Vector3(0.22, 0.20, side * 0.12)
				var palm := Vector3(0.18, 0.34, side * 0.32)
				_link(surface, size, root, palm, 0.063, 0.078)
				_fin(surface, size, root, Vector3(0.03, 0.38, side * 0.42), Vector3(0.15, 0.49, side * 0.48), 0.058)
				_link(surface, size, palm, Vector3(0.30, 0.47, side * 0.42), 0.044, 0.018)
		"animal_crocodile":
			_body(surface, size, shapes, Vector3(-0.07, -0.13, 0), Vector3(0.62, 0.68, 0.56))
			shapes._box(surface, size, Vector3(0.31, 0.04, 0), Vector3(0.36, 0.33, 0.49))
			shapes._box(surface, size, Vector3(0.31, -0.24, 0), Vector3(0.33, 0.19, 0.43))
			_sweep(surface, size, [Vector3(-0.10, -0.14, 0), Vector3(-0.36, -0.23, 0), Vector3(-0.47, -0.29, 0.22)], [0.18, 0.101, 0.022], Vector3.UP)
			for x in [-0.31, -0.18, -0.03, 0.12]:
				_fin(surface, size, Vector3(x - 0.05, -0.05, 0), Vector3(x + 0.10, 0.04, 0), Vector3(x - 0.01, 0.40 + (x + 0.03) * 0.19, 0), 0.075)
			for side in [-1, 1]:
				for x in [-0.24, 0.10]:
					shapes._box(surface, size, Vector3(x, -0.38, side * 0.28), Vector3(0.14, 0.21, 0.41), side * 0.28)
		"animal_chameleon":
			_body(surface, size, shapes, Vector3(0.09, 0.01, 0), Vector3(0.56, 0.72, 0.70))
			_body(surface, size, shapes, Vector3(0.33, 0.15, 0), Vector3(0.32, 0.59, 0.57))
			_sweep(surface, size, [
				Vector3(-0.12, -0.10, 0), Vector3(-0.35, -0.24, 0), Vector3(-0.44, 0.04, 0),
				Vector3(-0.31, 0.23, 0), Vector3(-0.23, 0.08, 0), Vector3(-0.29, -0.01, 0),
			], [0.12, 0.089, 0.067, 0.058, 0.042, 0.024], Vector3.BACK)
			for side in [-1, 1]:
				for x in [-0.05, 0.22]:
					_link(surface, size, Vector3(x, -0.08, side * 0.25), Vector3(x + 0.05, -0.47, side * 0.41), 0.07, 0.048)
				_body(surface, size, shapes, Vector3(0.32, 0.21, side * 0.26), Vector3(0.13, 0.20, 0.24))
		"animal_cobra":
			_sweep(surface, size, [
				Vector3(-0.40, -0.38, -0.03), Vector3(-0.30, -0.36, 0.31), Vector3(0.04, -0.35, 0.36),
				Vector3(0.31, -0.34, 0.05), Vector3(0.10, -0.24, -0.23), Vector3(-0.12, -0.08, -0.14),
				Vector3(-0.02, 0.22, -0.06), Vector3(0.13, 0.36, 0.03),
			], [0.030, 0.078, 0.109, 0.132, 0.137, 0.13, 0.104, 0.09], Vector3.UP)
			_body(surface, size, shapes, Vector3(0.02, 0.19, -0.02), Vector3(0.35, 0.53, 0.91), -0.13)
			_body(surface, size, shapes, Vector3(0.26, 0.36, 0.025), Vector3(0.39, 0.25, 0.42))
		"animal_flamingo":
			_body(surface, size, shapes, Vector3(-0.20, -0.11, 0), Vector3(0.59, 0.43, 0.87), -0.17)
			_sweep(surface, size, [
				Vector3(-0.04, -0.12, 0), Vector3(0.16, 0.01, 0), Vector3(0.13, 0.16, 0),
				Vector3(0.02, 0.27, 0), Vector3(0.13, 0.40, 0), Vector3(0.28, 0.39, 0),
			], [0.12, 0.08, 0.062, 0.067, 0.084, 0.08], Vector3.BACK)
			_body(surface, size, shapes, Vector3(0.28, 0.36, 0), Vector3(0.26, 0.25, 0.47))
			_fin(surface, size, Vector3(0.28, 0.40, 0), Vector3(0.38, 0.37, 0), Vector3(0.49, 0.21, 0), 0.11)
			shapes._box(surface, size, Vector3(-0.15, -0.47, 0), Vector3(0.26, 0.06, 0.23))
			_link(surface, size, Vector3(-0.20, -0.18, 0), Vector3(-0.20, -0.45, 0), 0.048, 0.041)
			_sweep(surface, size, [Vector3(-0.15, -0.18, 0.17), Vector3(0.03, -0.34, 0.17), Vector3(-0.10, -0.33, 0.23)], [0.035, 0.041, 0.037], Vector3.BACK)
		"animal_pelican":
			_body(surface, size, shapes, Vector3(-0.20, -0.16, 0), Vector3(0.59, 0.64, 0.93))
			_link(surface, size, Vector3(-0.14, -0.12, 0), Vector3(0.02, 0.31, 0), 0.23, 0.14)
			_body(surface, size, shapes, Vector3(0.03, 0.30, 0), Vector3(0.38, 0.39, 0.55))
			_body(surface, size, shapes, Vector3(0.24, 0.18, 0), Vector3(0.49, 0.31, 0.55), 0.11)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.12, -0.43, side * 0.26), Vector3(0.36, 0.12, 0.32), side * 0.23)
		"animal_toucan":
			_body(surface, size, shapes, Vector3(-0.14, -0.12, 0), Vector3(0.52, 0.63, 0.93), -0.40)
			_body(surface, size, shapes, Vector3(0.04, 0.22, 0), Vector3(0.43, 0.52, 0.70))
			_sweep(surface, size, [Vector3(0.12, 0.25, 0), Vector3(0.35, 0.23, 0), Vector3(0.49, 0.16, 0)], [0.203, 0.154, 0.022], Vector3.BACK)
			_fin(surface, size, Vector3(-0.19, -0.17, 0), Vector3(-0.20, -0.34, 0), Vector3(-0.49, -0.47, 0), 0.17)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(-0.06, -0.43, side * 0.20), Vector3(0.23, 0.12, 0.22))
		"animal_hummingbird":
			_body(surface, size, shapes, Vector3(-0.06, -0.10, 0), Vector3(0.57, 0.69, 0.39), 0.36)
			_body(surface, size, shapes, Vector3(0.20, 0.13, 0), Vector3(0.34, 0.40, 0.36))
			_link(surface, size, Vector3(0.23, 0.16, 0), Vector3(0.49, 0.24, 0), 0.071, 0.014)
			for side in [-1, 1]:
				_fin(surface, size, Vector3(-0.14, -0.08, 0), Vector3(0.11, 0.06, side * 0.18), Vector3(-0.25, 0.46, side * 0.49), 0.075)
				_fin(surface, size, Vector3(-0.18, -0.16, 0), Vector3(-0.31, -0.28, 0), Vector3(-0.48, -0.47, side * 0.23), 0.042)
		"animal_shark":
			_sweep(surface, size, [
				Vector3(-0.35, -0.04, 0), Vector3(-0.20, -0.05, 0), Vector3(0.04, -0.06, 0),
				Vector3(0.28, -0.10, 0), Vector3(0.49, -0.12, 0),
			], [0.06, 0.16, 0.253, 0.18, 0.026], Vector3.UP)
			_fin(surface, size, Vector3(-0.17, 0.035, 0), Vector3(0.17, 0.08, 0), Vector3(-0.04, 0.48, 0), 0.11)
			_fin(surface, size, Vector3(-0.36, -0.08, 0), Vector3(-0.28, -0.05, 0), Vector3(-0.48, 0.38, 0), 0.085)
			_fin(surface, size, Vector3(-0.35, -0.01, 0), Vector3(-0.27, -0.02, 0), Vector3(-0.47, -0.43, 0), 0.072)
			for side in [-1, 1]:
				_fin(surface, size, Vector3(-0.09, -0.08, side * 0.12), Vector3(0.19, -0.12, side * 0.13), Vector3(-0.12, -0.34, side * 0.49), 0.072)
		"animal_manta":
			_body(surface, size, shapes, Vector3(0.12, 0.0, 0), Vector3(0.55, 0.78, 0.44))
			_sweep(surface, size, [Vector3(0.00, -0.02, 0), Vector3(-0.28, -0.19, 0.02), Vector3(-0.49, 0.08, 0.07)], [0.10, 0.05, 0.019], Vector3.UP)
			for side in [-1, 1]:
				_fin(surface, size, Vector3(-0.15, -0.09, side * 0.11), Vector3(0.32, 0.02, side * 0.14), Vector3(-0.07, 0.22, side * 0.49), 0.14)
				_link(surface, size, Vector3(0.22, 0.0, side * 0.14), Vector3(0.47, -0.03, side * 0.24), 0.10, 0.032)
		"animal_seahorse":
			_body(surface, size, shapes, Vector3(-0.015, 0.02, 0), Vector3(0.56, 0.47, 0.88), -0.32)
			_body(surface, size, shapes, Vector3(0.07, 0.31, 0), Vector3(0.56, 0.36, 0.72), -0.15)
			_link(surface, size, Vector3(0.19, 0.24, 0), Vector3(0.49, 0.20, 0), 0.137, 0.080)
			_sweep(surface, size, [
				Vector3(-0.08, -0.10, 0), Vector3(-0.16, -0.25, 0), Vector3(0.00, -0.42, 0),
				Vector3(0.26, -0.40, 0), Vector3(0.28, -0.25, 0), Vector3(0.13, -0.25, 0),
			], [0.16, 0.132, 0.095, 0.065, 0.058, 0.024], Vector3.BACK)
			_fin(surface, size, Vector3(-0.15, 0.14, 0), Vector3(-0.17, -0.14, 0), Vector3(-0.49, -0.05, 0), 0.13)
		"animal_octopus":
			_body(surface, size, shapes, Vector3(0, 0.10, 0), Vector3(0.60, 0.77, 0.58))
			for index in 8:
				var angle := TAU * index / 8.0
				var outward := Vector3(cos(angle), 0, sin(angle))
				var sideways := Vector3(-outward.z, 0, outward.x)
				_sweep(surface, size, [
					outward * 0.12 + Vector3.DOWN * 0.16,
					outward * 0.35 + Vector3.DOWN * 0.37,
					outward * 0.45 + sideways * 0.12 + Vector3.DOWN * (0.25 + 0.10 * cos(angle)),
				], [0.11, 0.082, 0.025], Vector3.UP, 3)
		"animal_jellyfish":
			_body(surface, size, shapes, Vector3(0, 0.24, 0), Vector3(0.98, 0.50, 0.98))
			shapes._cylinder(surface, size, Vector3(0, 0.15, 0), Vector3(0.92, 0.14, 0.92), 8)
			for index in 5:
				var angle := TAU * index / 5.0
				var outward := Vector3(cos(angle), 0, sin(angle))
				_sweep(surface, size, [
					outward * 0.20 + Vector3.UP * 0.13,
					outward * 0.28 + Vector3.DOWN * 0.08,
					outward * 0.20 + Vector3.DOWN * 0.26,
					outward * 0.33 + Vector3.DOWN * (0.46 - 0.045 * (index % 2)),
				], [0.085, 0.071, 0.055, 0.028], Vector3.FORWARD.rotated(Vector3.UP, -angle), 3)
		"animal_butterfly":
			_body(surface, size, shapes, Vector3(0, -0.02, 0), Vector3(0.67, 0.49, 0.19))
			for side in [-1, 1]:
				_fin(surface, size, Vector3(-0.03, -0.14, side * 0.04), Vector3(0.48, 0.09, side * 0.29), Vector3(0.15, 0.38, side * 0.49), 0.08)
				_fin(surface, size, Vector3(0.00, -0.12, side * 0.04), Vector3(0.13, 0.27, side * 0.43), Vector3(-0.49, 0.28, side * 0.37), 0.10)
				_link(surface, size, Vector3(0.20, 0.015, side * 0.04), Vector3(0.46, 0.13, side * 0.14), 0.044, 0.024)
		"animal_dragonfly":
			_link(surface, size, Vector3(0.12, 0.0, 0), Vector3(-0.49, 0.01, 0), 0.094, 0.034)
			_body(surface, size, shapes, Vector3(0.20, -0.02, 0), Vector3(0.37, 0.95, 0.26))
			for side in [-1, 1]:
				_fin(surface, size, Vector3(0.12, -0.09, side * 0.08), Vector3(0.34, 0.28, side * 0.23), Vector3(0.23, 0.22, side * 0.49), 0.08)
				_fin(surface, size, Vector3(0.12, -0.11, side * 0.08), Vector3(-0.11, 0.16, side * 0.30), Vector3(-0.22, 0.10, side * 0.46), 0.065)
				_body(surface, size, shapes, Vector3(0.36, 0.10, side * 0.09), Vector3(0.22, 0.51, 0.20))
		"animal_snail":
			_body(surface, size, shapes, Vector3(-0.02, -0.31, 0), Vector3(0.97, 0.35, 0.79))
			_body(surface, size, shapes, Vector3(-0.14, 0.015, 0), Vector3(0.69, 0.88, 0.90))
			_body(surface, size, shapes, Vector3(0.30, -0.20, 0), Vector3(0.36, 0.38, 0.58))
			_sweep(surface, size, [
				Vector3(-0.12, -0.31, 0.24), Vector3(-0.34, -0.14, 0.25), Vector3(-0.40, 0.03, 0.29),
				Vector3(-0.27, 0.23, 0.27), Vector3(-0.12, 0.27, 0.35), Vector3(0.06, 0.15, 0.37),
				Vector3(0.09, -0.02, 0.40), Vector3(-0.04, -0.11, 0.41), Vector3(-0.19, -0.05, 0.41),
				Vector3(-0.19, 0.10, 0.42), Vector3(-0.10, 0.13, 0.43),
			], [0.055, 0.050, 0.055, 0.058, 0.058, 0.057, 0.05, 0.05, 0.05, 0.04, 0.034], Vector3.BACK)
			for side in [-1, 1]:
				_link(surface, size, Vector3(0.35, -0.15, side * 0.15), Vector3(0.45, 0.15, side * 0.31), 0.052, 0.047)
		"animal_ladybug":
			var shell := SphereMesh.new()
			shell.radial_segments = 12
			shell.rings = 6
			var spot := CylinderMesh.new()
			spot.radial_segments = 6
			spot.rings = 0
			for side in [-1, 1]:
				var center := Vector3(-0.07, -0.02, side * 0.16)
				shapes._append(surface, shell, size, center, LADYBUG_RADII * 2.0)
				for x in [-0.58, -0.16, 0.26]:
					var direction := Vector3(x, 0.82, side * (0.30 if x == -0.16 else 0.62)).normalized()
					var normal := (direction / LADYBUG_RADII).normalized()
					var position := center + direction * LADYBUG_RADII * 1.012
					var rotation := Basis(Quaternion(Vector3.UP, normal))
					shapes._append(surface, spot, size, position, Vector3(0.113, 0.017, 0.113), rotation)
				_link(surface, size, Vector3(0.32, 0.07, side * 0.11), Vector3(0.48, 0.24, side * 0.23), 0.04, 0.02)
			_body(surface, size, shapes, Vector3(0.26, -0.14, 0), Vector3(0.36, 0.54, 0.55))
		"animal_scorpion":
			_body(surface, size, shapes, Vector3(-0.01, -0.24, 0), Vector3(0.56, 0.46, 0.59))
			_sweep(surface, size, [
				Vector3(-0.22, -0.24, 0), Vector3(-0.40, -0.16, 0), Vector3(-0.40, 0.09, 0),
				Vector3(-0.30, 0.32, 0), Vector3(-0.12, 0.40, 0), Vector3(0.02, 0.29, 0),
			], [0.13, 0.11, 0.10, 0.085, 0.065, 0.025], Vector3.BACK)
			for side in [-1, 1]:
				for x in [-0.17, -0.04, 0.08, 0.19]:
					_fin(surface, size, Vector3(x - 0.05, -0.19, side * 0.19), Vector3(x + 0.05, -0.23, side * 0.18), Vector3(x - 0.07, -0.47, side * 0.48), 0.042)
				_link(surface, size, Vector3(0.14, -0.23, side * 0.22), Vector3(0.30, -0.06, side * 0.38), 0.07, 0.085)
				_fin(surface, size, Vector3(0.26, -0.12, side * 0.36), Vector3(0.30, 0.01, side * 0.39), Vector3(0.49, 0.03, side * 0.45), 0.052)
				_fin(surface, size, Vector3(0.26, -0.12, side * 0.36), Vector3(0.32, -0.06, side * 0.28), Vector3(0.48, 0.02, side * 0.24), 0.047)
		_:
			return false
	return true

static func _body(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, pitch := 0.0) -> void:
	const SIDES := 5
	const RADIUS := 0.433
	var top: Array[Vector3] = []
	var bottom: Array[Vector3] = []
	for index in SIDES:
		var angle := TAU * index / SIDES
		top.append(Vector3(sin(angle) * RADIUS, 0.25, cos(angle) * RADIUS))
		bottom.append(Vector3(top[index].x, -0.25, top[index].z))
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	for index in SIDES:
		var next := (index + 1) % SIDES
		_round_face(part, Vector3.UP * 0.5, top[next], top[index])
		_round_face(part, Vector3.DOWN * 0.5, bottom[index], bottom[next])
		_round_face(part, bottom[index], top[index], top[next])
		_round_face(part, bottom[index], top[next], bottom[next])
	part.index()
	shapes._append(surface, part.commit(), size, center, scale, Basis(Vector3.BACK, pitch))

static func _round_face(surface: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	for vertex in [a, b, c]:
		surface.set_normal(vertex.normalized())
		surface.add_vertex(vertex)

static func _link(surface: SurfaceTool, size: Vector3, start: Vector3, end: Vector3, base_radius: float, tip_radius: float) -> void:
	var direction := (end - start).normalized()
	var spine := Vector3.BACK if absf(direction.y) > 0.8 else Vector3.UP
	_sweep(surface, size, [start, end], [base_radius, tip_radius], spine, 3)

static func _legs(surface: SurfaceTool, size: Vector3, shapes: Script, rear: float, front: float, spread: float, width: float) -> void:
	for side in [-1, 1]:
		for x in [rear, front]:
			var center := Vector3(x, -0.27, side * spread)
			shapes._box(surface, size, center, Vector3(width, 0.44, width * 1.35))

# A narrow triangular volume gives fins and wings an edge from either side.
static func _fin(surface: SurfaceTool, size: Vector3, a: Vector3, b: Vector3, c: Vector3, depth: float) -> void:
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	var center := (a + b + c) / 3.0
	var normal := (c - a).cross(b - a).normalized()
	var tip := (center + normal * depth) * size
	var underside := (center - normal * depth) * size
	var rim := [a * size, b * size, c * size]
	for index in 3:
		var next := (index + 1) % 3
		_face(part, rim[index], rim[next], tip)
		_face(part, rim[next], rim[index], underside)
	_append_indexed(surface, part)

# Polygon sections follow a bent neck, tail or tentacle.
static func _sweep(surface: SurfaceTool, size: Vector3, points: Array[Vector3], radii: Array[float], spine: Vector3, sides := 4) -> void:
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	var previous: Array[Vector3] = []
	for index in points.size():
		var tangent := (points[mini(index + 1, points.size() - 1)] - points[maxi(index - 1, 0)]).normalized()
		var lateral := spine.cross(tangent).normalized()
		var vertical := tangent.cross(lateral)
		var ring: Array[Vector3] = []
		for side in sides:
			var angle := TAU * (side + 0.5) / sides
			var offset := radii[index] * (lateral * cos(angle) + vertical * sin(angle))
			ring.append((points[index] + offset) * size)
		if index > 0:
			for side in sides:
				var next := (side + 1) % sides
				_face(part, previous[side], ring[side], ring[next])
				_face(part, previous[side], ring[next], previous[next])
		for side in range(1, sides - 1):
			if index == 0:
				_face(part, ring[0], ring[side], ring[side + 1])
			if index == points.size() - 1:
				_face(part, ring[0], ring[side + 1], ring[side])
		previous = ring
	_append_indexed(surface, part)

static func _append_indexed(surface: SurfaceTool, part: SurfaceTool) -> void:
	part.index()
	surface.append_from(part.commit(), 0, Transform3D.IDENTITY)

static func _face(surface: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	var normal := (c - a).cross(b - a).normalized()
	for vertex in [a, b, c]:
		surface.set_normal(normal)
		surface.add_vertex(vertex)
