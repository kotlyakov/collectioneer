extends RefCounted

const ITEMS := [
	{"type": "food_apple", "name": "Яблоко", "size_m": Vector3(0.074, 0.078, 0.072), "mass_kg": 0.039, "color": Color("#e64e51")},
	{"type": "food_pear", "name": "Груша", "size_m": Vector3(0.067, 0.103, 0.065), "mass_kg": 0.042, "color": Color("#a6c650")},
	{"type": "food_banana", "name": "Банан", "size_m": Vector3(0.158, 0.032, 0.077), "mass_kg": 0.046, "color": Color("#f7d54e")},
	{"type": "food_lemon", "name": "Лимон", "size_m": Vector3(0.089, 0.050, 0.051), "mass_kg": 0.034, "color": Color("#f9e153")},
	{"type": "food_watermelon_slice", "name": "Ломтик арбуза", "size_m": Vector3(0.132, 0.033, 0.088), "mass_kg": 0.045, "color": Color("#ea6d77")},
	{"type": "food_pineapple", "name": "Ананас", "size_m": Vector3(0.081, 0.146, 0.080), "mass_kg": 0.079, "color": Color("#dca13f")},
	{"type": "food_strawberry", "name": "Клубника", "size_m": Vector3(0.050, 0.060, 0.047), "mass_kg": 0.022, "color": Color("#ec505b")},
	{"type": "food_grapes", "name": "Гроздь винограда", "size_m": Vector3(0.078, 0.098, 0.057), "mass_kg": 0.047, "color": Color("#9858b0")},
	{"type": "food_cherries", "name": "Две вишенки", "size_m": Vector3(0.068, 0.067, 0.037), "mass_kg": 0.024, "color": Color("#b33661")},
	{"type": "food_carrot", "name": "Морковь", "size_m": Vector3(0.043, 0.148, 0.039), "mass_kg": 0.042, "color": Color("#f08c3d")},
	{"type": "food_broccoli", "name": "Брокколи", "size_m": Vector3(0.086, 0.088, 0.071), "mass_kg": 0.039, "color": Color("#5d9949")},
	{"type": "food_corn", "name": "Початок кукурузы", "size_m": Vector3(0.058, 0.135, 0.053), "mass_kg": 0.061, "color": Color("#ecc352")},
	{"type": "food_garlic", "name": "Головка чеснока", "size_m": Vector3(0.052, 0.058, 0.052), "mass_kg": 0.027, "color": Color("#e7d5cc")},
	{"type": "food_mushroom", "name": "Белый гриб", "size_m": Vector3(0.074, 0.074, 0.069), "mass_kg": 0.036, "color": Color("#bd885c")},
	{"type": "food_bell_pepper", "name": "Сладкий перец", "size_m": Vector3(0.074, 0.083, 0.066), "mass_kg": 0.049, "color": Color("#e9833e")},
	{"type": "food_eggplant", "name": "Баклажан", "size_m": Vector3(0.062, 0.118, 0.057), "mass_kg": 0.050, "color": Color("#845fb0")},
	{"type": "food_avocado_half", "name": "Половинка авокадо", "size_m": Vector3(0.103, 0.042, 0.067), "mass_kg": 0.047, "color": Color("#a9bd5c")},
	{"type": "food_croissant", "name": "Круассан", "size_m": Vector3(0.116, 0.050, 0.071), "mass_kg": 0.038, "color": Color("#ce8a4c")},
	{"type": "food_pretzel", "name": "Крендель", "size_m": Vector3(0.112, 0.028, 0.088), "mass_kg": 0.031, "color": Color("#ae6e40")},
	{"type": "food_baguette", "name": "Багет", "size_m": Vector3(0.178, 0.036, 0.040), "mass_kg": 0.054, "color": Color("#dba25e")},
	{"type": "food_donut", "name": "Пончик с посыпкой", "size_m": Vector3(0.075, 0.027, 0.075), "mass_kg": 0.027, "color": Color("#ea8cad")},
	{"type": "food_cupcake", "name": "Капкейк", "size_m": Vector3(0.062, 0.072, 0.062), "mass_kg": 0.038, "color": Color("#b992d5")},
	{"type": "food_cake_slice", "name": "Кусочек торта", "size_m": Vector3(0.079, 0.065, 0.091), "mass_kg": 0.052, "color": Color("#dfa686")},
	{"type": "food_waffle", "name": "Вафля", "size_m": Vector3(0.091, 0.019, 0.067), "mass_kg": 0.029, "color": Color("#deaa64")},
	{"type": "food_cinnamon_roll", "name": "Булочка с корицей", "size_m": Vector3(0.074, 0.031, 0.072), "mass_kg": 0.037, "color": Color("#b97a4e")},
	{"type": "food_pizza_slice", "name": "Кусочек пиццы", "size_m": Vector3(0.102, 0.023, 0.125), "mass_kg": 0.043, "color": Color("#eab35b")},
	{"type": "food_burger", "name": "Бургер", "size_m": Vector3(0.086, 0.060, 0.081), "mass_kg": 0.059, "color": Color("#d49958")},
	{"type": "food_taco", "name": "Тако", "size_m": Vector3(0.100, 0.068, 0.051), "mass_kg": 0.042, "color": Color("#ecc163")},
	{"type": "food_fried_egg", "name": "Яичница-глазунья", "size_m": Vector3(0.095, 0.021, 0.078), "mass_kg": 0.028, "color": Color("#ffe4a0")},
	{"type": "food_popsicle", "name": "Фруктовый лёд", "size_m": Vector3(0.061, 0.025, 0.121), "mass_kg": 0.038, "color": Color("#ef7385")},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"food_apple":
			_bulb(surface, size, shapes, Vector3(0, -0.07, 0), Vector3(0.98, 0.83, 0.97))
			shapes._cylinder(surface, size, Vector3(0, 0.36, 0), Vector3(0.09, 0.27, 0.09), 5)
			_bulb(surface, size, shapes, Vector3(0.18, 0.36, 0), Vector3(0.36, 0.14, 0.20))
		"food_pear":
			_bulb(surface, size, shapes, Vector3(0, -0.18, 0), Vector3(0.98, 0.63, 0.98))
			_frustum(surface, size, shapes, Vector3(0.03, 0.12, 0), Vector3(0.77, 0.42, 0.77), 0.49)
			shapes._cylinder(surface, size, Vector3(0.03, 0.37, 0), Vector3(0.09, 0.24, 0.09), 5)
		"food_banana":
			_tube(surface, size, [
				Vector3(-0.44, 0, 0.32), Vector3(-0.31, 0, 0.00), Vector3(-0.14, 0, -0.25),
				Vector3(0.07, 0, -0.32), Vector3(0.27, 0, -0.17), Vector3(0.43, 0, 0.19),
			], [0.03, 0.12, 0.16, 0.17, 0.14, 0.07], 2.8)
			shapes._box(surface, size, Vector3(-0.445, 0, 0.40), Vector3(0.05, 0.20, 0.16), 0.2)
		"food_lemon":
			_bulb(surface, size, shapes, Vector3.ZERO, Vector3(0.86, 0.97, 0.97))
			for side in [-1, 1]:
				_bulb(surface, size, shapes, Vector3(side * 0.413, 0, 0), Vector3(0.17, 0.35, 0.35))
		"food_watermelon_slice":
			var outline: Array[Vector2] = [
				Vector2(-0.49, -0.28), Vector2(0.49, -0.28), Vector2(0.40, 0.04),
				Vector2(0.25, 0.32), Vector2(0, 0.49), Vector2(-0.25, 0.32), Vector2(-0.40, 0.04),
			]
			_slab(surface, size, outline, -0.49, -0.16)
			for index in outline.size():
				outline[index] *= 0.94
			_slab(surface, size, outline, -0.16, 0.30)
			for seed in [Vector2(-0.29, -0.10), Vector2(-0.17, 0.12), Vector2(0, -0.11), Vector2(0.05, 0.21), Vector2(0.24, -0.08)]:
				shapes._box(surface, size, Vector3(seed.x, 0.37, seed.y), Vector3(0.04, 0.14, 0.10), seed.x * 2.0)
		"food_pineapple":
			_bulb(surface, size, shapes, Vector3(0, -0.15, 0), Vector3(0.88, 0.69, 0.88))
			for row in 3:
				for index in 6:
					var angle := TAU * index / 6.0 + row * PI / 6.0
					var radius := 0.36 if row == 1 else 0.31
					shapes._box(surface, size, Vector3(cos(angle) * radius, -0.31 + row * 0.16, sin(angle) * radius), Vector3(0.18, 0.09, 0.17), PI / 4.0 - angle)
			for side in [-1, 1]:
				_frustum(surface, size, shapes, Vector3(side * 0.16, 0.26, 0), Vector3(0.25, 0.34, 0.21), 0.10, Basis(Vector3.BACK, -side * 0.45))
			_frustum(surface, size, shapes, Vector3(0, 0.31, 0), Vector3(0.22, 0.37, 0.25), 0.08)
		"food_strawberry":
			_frustum(surface, size, shapes, Vector3(0, -0.17, 0), Vector3(0.86, 0.63, 0.82), 5.1)
			_bulb(surface, size, shapes, Vector3(0, 0.10, 0), Vector3(0.96, 0.35, 0.96))
			for index in 5:
				var angle := TAU * index / 5.0
				_bulb(surface, size, shapes, Vector3(cos(angle) * 0.12, 0.30, sin(angle) * 0.12), Vector3(0.38, 0.12, 0.14), Basis(Vector3.UP, -angle))
			for index in 8:
				var angle := TAU * index / 8.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.36, -0.03, sin(angle) * 0.36), Vector3(0.10, 0.10, 0.055), -angle)
		"food_grapes":
			for berry in [
				Vector3(-0.26, 0.17, 0.05), Vector3(0, 0.17, -0.24), Vector3(0.26, 0.13, 0.05),
				Vector3(-0.13, -0.05, -0.13), Vector3(0.11, -0.08, 0.10), Vector3(-0.12, 0.10, 0.26),
				Vector3(-0.10, -0.34, 0.03),
			]:
				_bulb(surface, size, shapes, berry, Vector3(0.42, 0.31, 0.46))
			shapes._cylinder(surface, size, Vector3(0.01, 0.36, 0), Vector3(0.08, 0.27, 0.09), 5)
		"food_cherries":
			_bulb(surface, size, shapes, Vector3(-0.26, -0.23, -0.05), Vector3(0.47, 0.50, 0.86))
			_bulb(surface, size, shapes, Vector3(0.26, -0.16, 0.03), Vector3(0.46, 0.48, 0.86))
			for side in [-1, 1]:
				_frustum(surface, size, shapes, Vector3(side * 0.13, 0.18, 0), Vector3(0.056, 0.60, 0.06), 0.8, Basis(Vector3.BACK, side * 0.47))
			_bulb(surface, size, shapes, Vector3(0.14, 0.40, 0), Vector3(0.34, 0.12, 0.60))
		"food_carrot":
			_frustum(surface, size, shapes, Vector3(0, -0.15, 0), Vector3(0.88, 0.69, 0.88), 11.5)
			_bulb(surface, size, shapes, Vector3(0, 0.16, 0), Vector3(0.91, 0.14, 0.91))
			for side in [-1, 1]:
				_frustum(surface, size, shapes, Vector3(side * 0.16, 0.34, 0), Vector3(0.18, 0.24, 0.22), 0.32, Basis(Vector3.BACK, -side * 0.60))
			_frustum(surface, size, shapes, Vector3(0, 0.35, 0), Vector3(0.21, 0.29, 0.25), 0.40)
		"food_broccoli":
			_frustum(surface, size, shapes, Vector3(0, -0.22, 0), Vector3(0.27, 0.54, 0.29), 1.65)
			for side in [-1, 1]:
				_frustum(surface, size, shapes, Vector3(side * 0.14, -0.05, 0), Vector3(0.18, 0.43, 0.27), 1.25, Basis(Vector3.BACK, -side * 0.55))
				_bulb(surface, size, shapes, Vector3(side * 0.28, 0.17, 0.03), Vector3(0.43, 0.51, 0.75))
			_bulb(surface, size, shapes, Vector3(0.02, 0.25, -0.20), Vector3(0.50, 0.48, 0.59))
			_bulb(surface, size, shapes, Vector3(0, 0.11, 0.24), Vector3(0.51, 0.53, 0.50))
		"food_corn":
			_bulb(surface, size, shapes, Vector3(0, 0.06, 0), Vector3(0.79, 0.88, 0.79))
			for row in 5:
				for index in 6:
					var angle := TAU * index / 6.0
					var radius := [0.31, 0.37, 0.38, 0.35, 0.29][row] as float
					shapes._box(surface, size, Vector3(cos(angle) * radius, -0.18 + row * 0.13, sin(angle) * radius), Vector3(0.18, 0.10, 0.24), -angle)
			for side in [-1, 1]:
				_frustum(surface, size, shapes, Vector3(side * 0.26, -0.22, 0), Vector3(0.37, 0.44, 0.59), 0.06, Basis(Vector3.BACK, -side * 0.27))
		"food_garlic":
			_bulb(surface, size, shapes, Vector3(0, -0.09, 0), Vector3(0.82, 0.75, 0.82))
			for index in 6:
				var angle := TAU * index / 6.0
				_bulb(surface, size, shapes, Vector3(cos(angle) * 0.25, -0.12, sin(angle) * 0.25), Vector3(0.46, 0.56, 0.43))
			_frustum(surface, size, shapes, Vector3(0, 0.29, 0), Vector3(0.38, 0.38, 0.38), 0.40)
		"food_mushroom":
			_frustum(surface, size, shapes, Vector3(0, -0.20, 0), Vector3(0.45, 0.58, 0.42), 0.65)
			shapes._cylinder(surface, size, Vector3(0, 0.13, 0), Vector3(0.94, 0.12, 0.93), 10)
			_bulb(surface, size, shapes, Vector3(0, 0.20, 0), Vector3(0.99, 0.58, 0.99))
		"food_bell_pepper":
			for index in 3:
				var angle := TAU * index / 3.0
				_bulb(surface, size, shapes, Vector3(cos(angle) * 0.18, -0.06, sin(angle) * 0.18), Vector3(0.62, 0.84, 0.65))
			_frustum(surface, size, shapes, Vector3(0.02, 0.34, 0.0), Vector3(0.16, 0.30, 0.15), 0.65, Basis(Vector3.BACK, -0.35))
		"food_eggplant":
			_bulb(surface, size, shapes, Vector3(-0.02, -0.17, 0), Vector3(0.96, 0.65, 0.97))
			_bulb(surface, size, shapes, Vector3(0.13, 0.13, 0), Vector3(0.63, 0.57, 0.67), Basis(Vector3.BACK, -0.28))
			shapes._cylinder(surface, size, Vector3(0.20, 0.35, 0), Vector3(0.45, 0.08, 0.48), 5)
			shapes._cylinder(surface, size, Vector3(0.22, 0.41, 0), Vector3(0.12, 0.17, 0.12), 5)
		"food_avocado_half":
			var outline: Array[Vector2] = [
				Vector2(-0.49, -0.12), Vector2(-0.24, -0.43), Vector2(0.09, -0.49), Vector2(0.34, -0.31),
				Vector2(0.49, -0.10), Vector2(0.49, 0.10), Vector2(0.34, 0.31), Vector2(0.09, 0.49),
				Vector2(-0.24, 0.43), Vector2(-0.49, 0.12),
			]
			_bulb(surface, size, shapes, Vector3(0.06, -0.12, 0), Vector3(0.85, 0.74, 0.95))
			_slab(surface, size, outline, -0.18, 0.07)
			_bulb(surface, size, shapes, Vector3(0.16, 0.06, 0), Vector3(0.42, 0.87, 0.62))
		"food_croissant":
			_tube(surface, size, [
				Vector3(-0.44, 0, 0.37), Vector3(-0.35, 0, 0.09), Vector3(-0.23, 0, -0.16),
				Vector3(0, 0, -0.24), Vector3(0.23, 0, -0.16), Vector3(0.35, 0, 0.09), Vector3(0.44, 0, 0.37),
			], [0.045, 0.10, 0.17, 0.23, 0.17, 0.10, 0.045], 2.0)
			for side in [-1, 1]:
				_bulb(surface, size, shapes, Vector3(side * 0.19, 0.04, -0.14), Vector3(0.20, 0.82, 0.66), Basis(Vector3.UP, -side * 0.34))
		"food_pretzel":
			_tube(surface, size, [
				Vector3(-0.35, 0.10, -0.19), Vector3(-0.13, 0.15, 0.13), Vector3(0.17, 0.15, 0.37),
				Vector3(0.37, 0.0, 0.27), Vector3(0.41, 0, -0.03), Vector3(0.28, 0, -0.32),
				Vector3(0, 0, -0.43), Vector3(-0.28, 0, -0.32), Vector3(-0.41, 0, -0.03),
				Vector3(-0.37, 0.0, 0.27), Vector3(-0.17, -0.15, 0.37), Vector3(0.13, -0.15, 0.13),
				Vector3(0.35, -0.10, -0.19),
			], [0.055, 0.07, 0.075, 0.075, 0.075, 0.075, 0.075, 0.075, 0.075, 0.075, 0.075, 0.07, 0.055], 4.0)
		"food_baguette":
			_tube(surface, size, [
				Vector3(-0.49, 0, 0.03), Vector3(-0.42, 0, 0.02), Vector3(-0.30, 0, 0),
				Vector3(0.25, 0, 0), Vector3(0.41, 0, -0.02), Vector3(0.49, 0, -0.04),
			], [0.055, 0.30, 0.48, 0.48, 0.33, 0.055], 0.94)
			for x in [-0.29, -0.10, 0.10, 0.29]:
				_bulb(surface, size, shapes, Vector3(x, 0.39, 0.01), Vector3(0.18, 0.21, 0.66), Basis(Vector3.UP, 0.21))
		"food_donut":
			shapes._ring(surface, size, Vector3.ZERO, Vector3(0.99, 3.45, 0.99))
			for index in 8:
				var angle := TAU * index / 8.0
				shapes._box(surface, size, Vector3(cos(angle) * 0.38, 0.43, sin(angle) * 0.38), Vector3(0.12, 0.13, 0.038), 0.4 - angle)
		"food_cupcake":
			_frustum(surface, size, shapes, Vector3(0, -0.24, 0), Vector3(0.63, 0.50, 0.63), 1.42)
			shapes._cylinder(surface, size, Vector3(0, 0.03, 0), Vector3(0.99, 0.16, 0.99), 10)
			_bulb(surface, size, shapes, Vector3(-0.04, 0.15, 0), Vector3(0.82, 0.25, 0.79))
			_bulb(surface, size, shapes, Vector3(0.05, 0.29, -0.02), Vector3(0.53, 0.23, 0.51))
			_bulb(surface, size, shapes, Vector3(0.01, 0.41, -0.02), Vector3(0.23, 0.17, 0.23))
		"food_cake_slice":
			var outline: Array[Vector2] = [Vector2(-0.49, -0.40), Vector2(0.49, -0.40), Vector2(0.32, -0.07), Vector2(-0.04, 0.49)]
			_slab(surface, size, outline, -0.49, -0.18)
			_slab(surface, size, [outline[0] * 0.92, outline[1] * 0.92, outline[2] * 0.92, outline[3] * 0.92], -0.18, -0.04)
			_slab(surface, size, outline, -0.04, 0.25)
			_bulb(surface, size, shapes, Vector3(-0.04, 0.33, -0.27), Vector3(0.30, 0.32, 0.28))
		"food_waffle":
			shapes._box(surface, size, Vector3(0, -0.22, 0), Vector3(0.98, 0.55, 0.96))
			for x in [-0.44, -0.22, 0, 0.22, 0.44]:
				shapes._box(surface, size, Vector3(x, 0.23, 0), Vector3(0.10, 0.50, 0.96))
			for z in [-0.44, -0.15, 0.15, 0.44]:
				shapes._box(surface, size, Vector3(0, 0.22, z), Vector3(0.98, 0.48, 0.10))
		"food_cinnamon_roll":
			shapes._cylinder(surface, size, Vector3(0, -0.29, 0), Vector3(0.99, 0.40, 0.99), 12)
			var points: Array[Vector3] = []
			var widths: Array[float] = []
			for index in 18:
				var angle := index * TAU / 10.0
				var radius := 0.37 - index * 0.020
				points.append(Vector3(cos(angle) * radius, 0.02 + index * 0.007, sin(angle) * radius))
				widths.append(0.08)
			_tube(surface, size, points, widths, 4.2)
		"food_pizza_slice":
			var outline: Array[Vector2] = [
				Vector2(-0.46, -0.34), Vector2(-0.24, -0.49), Vector2(0.24, -0.49),
				Vector2(0.46, -0.34), Vector2(0, 0.49),
			]
			_slab(surface, size, outline, -0.49, 0.05)
			_tube(surface, size, [
				Vector3(-0.40, 0.09, -0.30), Vector3(-0.23, 0.09, -0.40),
				Vector3(0.23, 0.09, -0.40), Vector3(0.40, 0.09, -0.30),
			], [0.068, 0.09, 0.09, 0.068], 4.1)
			for topping in [Vector2(-0.19, -0.17), Vector2(0.16, -0.20), Vector2(0.07, 0.02), Vector2(-0.05, 0.20)]:
				shapes._cylinder(surface, size, Vector3(topping.x, 0.15, topping.y), Vector3(0.14, 0.21, 0.12), 6)
		"food_burger":
			shapes._cylinder(surface, size, Vector3(0, -0.36, 0), Vector3(0.90, 0.27, 0.91), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.16, 0), Vector3(0.98, 0.19, 0.97), 10)
			shapes._box(surface, size, Vector3(0, -0.08, 0), Vector3(0.71, 0.16, 0.71), PI / 4.0)
			_bulb(surface, size, shapes, Vector3(0, 0.11, 0), Vector3(0.94, 0.68, 0.96))
			for seed in [Vector2(-0.21, -0.12), Vector2(-0.09, 0.20), Vector2(0.06, -0.22), Vector2(0.23, 0.07)]:
				shapes._box(surface, size, Vector3(seed.x, 0.39, seed.y), Vector3(0.10, 0.10, 0.045), seed.x * 2.5)
		"food_taco":
			for side in [-1, 1]:
				_bulb(surface, size, shapes, Vector3(0, -0.025, side * 0.23), Vector3(0.99, 0.89, 0.25), Basis(Vector3.RIGHT, side * 0.42))
			shapes._cylinder(surface, size, Vector3(0, -0.20, 0), Vector3(0.85, 0.44, 0.55), 8, true)
			for x in [-0.29, -0.09, 0.10, 0.28]:
				_bulb(surface, size, shapes, Vector3(x, 0.36 - absf(x) * 0.4, x * 0.19), Vector3(0.27, 0.26, 0.49))
		"food_fried_egg":
			var outline: Array[Vector2] = [
				Vector2(-0.49, -0.10), Vector2(-0.38, -0.34), Vector2(-0.16, -0.48), Vector2(0.17, -0.43),
				Vector2(0.45, -0.26), Vector2(0.49, 0.07), Vector2(0.35, 0.34), Vector2(0.11, 0.49),
				Vector2(-0.24, 0.42), Vector2(-0.43, 0.27),
			]
			_slab(surface, size, outline, -0.49, -0.11)
			_bulb(surface, size, shapes, Vector3(0.10, 0.05, -0.05), Vector3(0.49, 0.87, 0.55))
		"food_popsicle":
			shapes._box(surface, size, Vector3(0, 0, -0.13), Vector3(0.94, 0.90, 0.48))
			shapes._cylinder(surface, size, Vector3(0, 0, -0.34), Vector3(0.94, 0.90, 0.32), 10)
			shapes._box(surface, size, Vector3(0, -0.04, 0.28), Vector3(0.24, 0.40, 0.39))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.22, 0.42, -0.14), Vector3(0.09, 0.16, 0.47))
		_:
			return false
	return true

static func _bulb(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, rotation := Basis.IDENTITY) -> void:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 3
	shapes._append(surface, mesh, size, center, scale, rotation)

static func _frustum(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, top_ratio: float, rotation := Basis.IDENTITY) -> void:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = 0.5 * minf(top_ratio, 1.0)
	mesh.bottom_radius = mesh.top_radius / top_ratio
	mesh.radial_segments = 8
	mesh.rings = 0
	shapes._append(surface, mesh, size, center, scale, rotation)

# Outlines are convex and counterclockwise in the xz plane.
static func _slab(surface: SurfaceTool, size: Vector3, outline: Array[Vector2], bottom: float, top: float) -> void:
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	var vertices_top: Array[Vector3] = []
	var vertices_bottom: Array[Vector3] = []
	for corner in outline:
		vertices_top.append(Vector3(corner.x, top, corner.y) * size)
		vertices_bottom.append(Vector3(corner.x, bottom, corner.y) * size)
	for index in range(1, outline.size() - 1):
		_triangle(part, vertices_top[0], vertices_top[index], vertices_top[index + 1])
		_triangle(part, vertices_bottom[0], vertices_bottom[index + 1], vertices_bottom[index])
	for index in outline.size():
		var next := (index + 1) % outline.size()
		_triangle(part, vertices_bottom[index], vertices_bottom[next], vertices_top[next])
		_triangle(part, vertices_bottom[index], vertices_top[next], vertices_top[index])
	_append_indexed_part(surface, part)

# Six-sided dough and peel cross-sections follow the tangent in the xz plane.
static func _tube(surface: SurfaceTool, size: Vector3, points: Array[Vector3], radii: Array[float], height_ratio: float) -> void:
	const SIDES := 6
	var part := SurfaceTool.new()
	part.begin(Mesh.PRIMITIVE_TRIANGLES)
	var previous: Array[Vector3] = []
	for index in points.size():
		var tangent := points[mini(index + 1, points.size() - 1)] - points[maxi(index - 1, 0)]
		var lateral := Vector3.UP.cross(tangent).normalized()
		var ring: Array[Vector3] = []
		for side in SIDES:
			var angle := TAU * side / SIDES
			var offset := (lateral * cos(angle) + Vector3.UP * sin(angle) * height_ratio) * radii[index]
			ring.append((points[index] + offset) * size)
		for side in SIDES:
			var next := (side + 1) % SIDES
			if index == 0:
				_triangle(part, points[index] * size, ring[side], ring[next])
			else:
				_triangle(part, previous[side], ring[side], ring[next])
				_triangle(part, previous[side], ring[next], previous[next])
			if index == points.size() - 1:
				_triangle(part, points[index] * size, ring[next], ring[side])
		previous = ring
	_append_indexed_part(surface, part)

# The catalog primitives are indexed, so custom faces need indices in the combined surface.
static func _append_indexed_part(surface: SurfaceTool, part: SurfaceTool) -> void:
	part.index()
	surface.append_from(part.commit(), 0, Transform3D.IDENTITY)

static func _triangle(surface: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	var normal := (c - a).cross(b - a).normalized()
	for vertex in [a, b, c]:
		surface.set_normal(normal)
		surface.add_vertex(vertex)
