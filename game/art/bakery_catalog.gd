extends RefCounted

const ITEMS := [
	{"type": "ribbed_bread_banneton", "name": "Плетёная корзинка для расстойки хлеба", "size_m": Vector3(0.211, 0.079, 0.157), "mass_kg": 0.16},
	{"type": "curved_bread_lame", "name": "Держатель лезвия для надрезов на хлебе", "size_m": Vector3(0.157, 0.022, 0.035), "mass_kg": 0.027},
	{"type": "pleated_bakers_couche", "name": "Льняное полотно со складками для расстойки багетов", "size_m": Vector3(0.238, 0.047, 0.181), "mass_kg": 0.088},
	{"type": "double_baguette_pan", "name": "Двухжелобковая форма для багетов", "size_m": Vector3(0.259, 0.052, 0.133), "mass_kg": 0.22},
	{"type": "handled_bread_cloche", "name": "Керамическая хлебница для выпечки под крышкой", "size_m": Vector3(0.224, 0.135, 0.151), "mass_kg": 0.61},
	{"type": "spiked_dough_docker", "name": "Зубчатый ролик для прокалывания теста", "size_m": Vector3(0.135, 0.051, 0.164), "mass_kg": 0.12},
	{"type": "slotted_pastry_lattice_roller", "name": "Валик для прорезания решётки на пироге", "size_m": Vector3(0.144, 0.049, 0.179), "mass_kg": 0.13},
	{"type": "crank_flour_sifter", "name": "Кружка-сито с ручным приводом", "size_m": Vector3(0.135, 0.116, 0.104), "mass_kg": 0.18},
	{"type": "stand_bakery_mixer", "name": "Планетарный миксер с чашей", "size_m": Vector3(0.159, 0.222, 0.125), "mass_kg": 0.48},
	{"type": "bread_oven_peel", "name": "Пекарская лопата для хлеба", "size_m": Vector3(0.134, 0.036, 0.274), "mass_kg": 0.17},
	{"type": "deep_popover_pan", "name": "Форма с глубокими раздельными стаканами для поповеров", "size_m": Vector3(0.179, 0.072, 0.119), "mass_kg": 0.21},
	{"type": "fluted_madeleine_tray", "name": "Форма-ракушка для печенья мадлен", "size_m": Vector3(0.171, 0.035, 0.094), "mass_kg": 0.105},
	{"type": "twisted_piping_bag", "name": "Кондитерский мешок с фигурной насадкой", "size_m": Vector3(0.089, 0.175, 0.065), "mass_kg": 0.053},
	{"type": "icing_flower_nail", "name": "Кондитерский гвоздик для кремовых цветов", "size_m": Vector3(0.061, 0.071, 0.060), "mass_kg": 0.026},
	{"type": "wire_cake_leveler", "name": "Струна-уровнитель для разрезания коржей", "size_m": Vector3(0.243, 0.115, 0.037), "mass_kg": 0.077},
	{"type": "fondant_smoother", "name": "Утюжок для выравнивания мастики", "size_m": Vector3(0.117, 0.059, 0.077), "mass_kg": 0.068},
	{"type": "stacked_cupcake_display", "name": "Трёхъярусная стойка для капкейков", "size_m": Vector3(0.174, 0.188, 0.174), "mass_kg": 0.20},
	{"type": "lever_mooncake_mold", "name": "Ручной поршневой пресс для лунных пряников", "size_m": Vector3(0.073, 0.124, 0.073), "mass_kg": 0.093},
	{"type": "pastry_blending_tool", "name": "Дуговой измельчитель масла для песочного теста", "size_m": Vector3(0.121, 0.115, 0.071), "mass_kg": 0.12},
	{"type": "ceramic_pie_vent_bird", "name": "Птичка-пароотвод для закрытого пирога", "size_m": Vector3(0.066, 0.098, 0.061), "mass_kg": 0.047},
	{"type": "tart_shell_tamper", "name": "Двусторонний пуансон для тарталеток", "size_m": Vector3(0.067, 0.105, 0.066), "mass_kg": 0.061},
	{"type": "triangular_croissant_guide", "name": "Треугольный шаблон для раскроя круассанов", "size_m": Vector3(0.135, 0.029, 0.156), "mass_kg": 0.051},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"ribbed_bread_banneton":
			shapes._append(surface, _cup(0.49, 0.30), size, Vector3(0, -0.035, 0), Vector3(0.97, 0.84, 0.98))
			for index in range(4):
				var scale := 0.65 + index * 0.11
				shapes._ring(surface, size, Vector3(0, -0.355 + index * 0.245, 0), Vector3(scale, 0.26, scale))
		"curved_bread_lame":
			shapes._cylinder(surface, size, Vector3(-0.15, 0, 0), Vector3(0.66, 0.77, 0.70), 8, true)
			shapes._box(surface, size, Vector3(0.235, 0, 0), Vector3(0.19, 0.32, 0.34))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.381, 0.205, 0), Vector3(0.19, 0.075, 0.87), Basis(Vector3.BACK, 0.39))
			shapes._box(surface, size, Vector3(0.36, 0.222, 0), Vector3(0.093, 0.16, 0.35))
		"pleated_bakers_couche":
			shapes._box(surface, size, Vector3(0, -0.257, 0), Vector3(0.99, 0.416, 0.98))
			for z in [-0.31, 0.0, 0.31]:
				for side in [-1, 1]:
					shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.035, z + side * 0.050), Vector3(0.93, 0.088, 0.21), Basis(Vector3.RIGHT, side * 0.69))
		"double_baguette_pan":
			for channel in [-1, 1]:
				shapes._box(surface, size, Vector3(0, -0.215, channel * 0.234), Vector3(0.92, 0.20, 0.22))
				for side in [-1, 1]:
					shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.078, channel * 0.234 + side * 0.168), Vector3(0.92, 0.092, 0.40), Basis(Vector3.RIGHT, side * -1.30))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.457, 0.235, 0), Vector3(0.073, 0.091, 0.95))
		"handled_bread_cloche":
			var dome := _round_mesh()
			dome.is_hemisphere = true
			shapes._append(surface, dome, size, Vector3(0, -0.337, 0), Vector3(0.96, 0.70, 0.88))
			shapes._cylinder(surface, size, Vector3(0, -0.415, 0), Vector3(0.98, 0.15, 0.98), 10)
			shapes._box(surface, size, Vector3(0, 0.395, 0), Vector3(0.19, 0.14, 0.24))
		"spiked_dough_docker":
			shapes._cylinder(surface, size, Vector3(0, 0, 0.235), Vector3(0.76, 0.59, 0.35), 8, true)
			shapes._box(surface, size, Vector3(0, 0.02, -0.211), Vector3(0.16, 0.52, 0.55))
			for x in [-0.28, 0.28]:
				shapes._box(surface, size, Vector3(x, 0, 0.147), Vector3(0.106, 0.29, 0.25))
			for index in range(5):
				var x := -0.31 + index * 0.155
				shapes._box(surface, size, Vector3(x, 0.353, 0.235), Vector3(0.058, 0.24, 0.056))
				shapes._box(surface, size, Vector3(x, -0.353, 0.235), Vector3(0.058, 0.24, 0.056))
		"slotted_pastry_lattice_roller":
			shapes._cylinder(surface, size, Vector3(0, 0, 0.307), Vector3(0.96, 0.27, 0.16), 6, true)
			for index in range(6):
				shapes._cylinder(surface, size, Vector3(-0.416 + 0.166 * index, 0, 0.307), Vector3(0.075, 0.92 - 0.09 * (index % 2), 0.33), 6, true)
			shapes._box(surface, size, Vector3(0, 0, -0.25), Vector3(0.20, 0.41, 0.46))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.43, 0, 0.178), Vector3(0.066, 0.30, 0.29))
			shapes._box(surface, size, Vector3(0, 0, 0.018), Vector3(0.93, 0.30, 0.098))
		"crank_flour_sifter":
			shapes._append(surface, _cup(0.49, 0.46), size, Vector3(-0.122, -0.045, 0), Vector3(0.70, 0.83, 0.91))
			shapes._box(surface, size, Vector3(0.329, 0.078, 0), Vector3(0.21, 0.11, 0.41))
			shapes._box(surface, size, Vector3(0.42, -0.145, 0), Vector3(0.094, 0.40, 0.41))
			shapes._box(surface, size, Vector3(0.312, -0.322, 0), Vector3(0.30, 0.092, 0.41))
			shapes._cylinder(surface, size, Vector3(-0.365, -0.04, 0.403), Vector3(0.19, 0.16, 0.18), 6, false, true)
		"stand_bakery_mixer":
			shapes._box(surface, size, Vector3(0, -0.433, 0), Vector3(0.97, 0.12, 0.95))
			shapes._box(surface, size, Vector3(-0.314, -0.031, -0.008), Vector3(0.31, 0.78, 0.68))
			shapes._box(surface, size, Vector3(0.029, 0.328, 0.017), Vector3(0.88, 0.27, 0.78))
			shapes._append(surface, _cup(0.50, 0.34), size, Vector3(0.192, -0.204, 0), Vector3(0.59, 0.36, 0.84))
			shapes._cylinder(surface, size, Vector3(0.192, 0.068, 0), Vector3(0.081, 0.26, 0.10), 6)
			shapes._box(surface, size, Vector3(-0.269, 0.228, 0.365), Vector3(0.093, 0.11, 0.12))
		"bread_oven_peel":
			shapes._box(surface, size, Vector3(0, -0.20, 0.176), Vector3(0.97, 0.28, 0.58))
			shapes._cylinder(surface, size, Vector3(0, -0.03, -0.289), Vector3(0.15, 0.65, 0.41), 8, false, true)
			shapes._box(surface, size, Vector3(0, -0.109, -0.093), Vector3(0.30, 0.37, 0.11))
		"deep_popover_pan":
			for z in [-0.386, 0.386]:
				shapes._box(surface, size, Vector3(0, 0.31, z), Vector3(0.97, 0.089, 0.13))
			for x in [-0.238, 0.238]:
				shapes._box(surface, size, Vector3(x, 0.31, 0), Vector3(0.093, 0.089, 0.78))
				shapes._append(surface, _cup(0.50, 0.28), size, Vector3(x, -0.03, 0), Vector3(0.40, 0.85, 0.69))
		"fluted_madeleine_tray":
			for z in [-0.435, 0.435]:
				shapes._box(surface, size, Vector3(0, 0.299, z), Vector3(0.97, 0.13, 0.12))
			for x in [-0.32, 0.0, 0.32]:
				shapes._append(surface, _cup(0.50, 0.36), size, Vector3(x, 0.018, 0), Vector3(0.312, 0.70, 0.83))
				for offset in [-0.064, 0.0, 0.064]:
					shapes._box(surface, size, Vector3(x + offset, -0.142, -0.046), Vector3(0.032, 0.102, 0.47), offset * 3.2)
		"twisted_piping_bag":
			shapes._append(surface, _cup(0.50, 0.085), size, Vector3(0, 0.054, 0), Vector3(0.95, 0.66, 0.87))
			shapes._append(surface, _round_mesh(), size, Vector3(0, 0.331, 0), Vector3(0.85, 0.21, 0.82))
			shapes._box(surface, size, Vector3(0.056, 0.427, 0), Vector3(0.33, 0.12, 0.21), 0.55)
			shapes._cylinder(surface, size, Vector3(0, -0.363, 0), Vector3(0.22, 0.20, 0.23), 6)
		"icing_flower_nail":
			shapes._cylinder(surface, size, Vector3(0, 0.36, 0), Vector3(0.97, 0.14, 0.96), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.002, 0), Vector3(0.145, 0.64, 0.145), 8)
			shapes._cone(surface, size, Vector3(0, -0.365, 0), Vector3(0.145, 0.21, 0.145), false, true)
		"wire_cake_leveler":
			shapes._box(surface, size, Vector3(0, 0.389, 0), Vector3(0.89, 0.074, 0.30))
			shapes._box(surface, size, Vector3(0, 0.424, 0), Vector3(0.29, 0.135, 0.84))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.428, -0.045, 0), Vector3(0.042, 0.88, 0.28))
				shapes._box(surface, size, Vector3(side * 0.442, -0.444, 0), Vector3(0.098, 0.094, 0.43))
			shapes._box(surface, size, Vector3(0, -0.279, 0.034), Vector3(0.87, 0.029, 0.06))
		"fondant_smoother":
			shapes._box(surface, size, Vector3(0, -0.35, 0), Vector3(0.96, 0.29, 0.91))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.21, -0.028, 0), Vector3(0.102, 0.46, 0.53))
			shapes._box(surface, size, Vector3(0, 0.257, 0), Vector3(0.58, 0.22, 0.57))
		"stacked_cupcake_display":
			shapes._cylinder(surface, size, Vector3(0, -0.418, 0), Vector3(0.98, 0.12, 0.98), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.048, 0), Vector3(0.09, 0.79, 0.09), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.111, 0), Vector3(0.70, 0.085, 0.70), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.205, 0), Vector3(0.45, 0.075, 0.45), 10)
			shapes._append(surface, _round_mesh(), size, Vector3(0, 0.396, 0), Vector3(0.15, 0.18, 0.15))
		"lever_mooncake_mold":
			shapes._box(surface, size, Vector3(0, -0.307, 0), Vector3(0.94, 0.32, 0.94))
			shapes._box(surface, size, Vector3(0, -0.129, 0), Vector3(0.80, 0.074, 0.80))
			shapes._box(surface, size, Vector3(0, -0.474, 0), Vector3(0.57, 0.05, 0.093))
			shapes._box(surface, size, Vector3(0, -0.474, 0), Vector3(0.093, 0.05, 0.57))
			shapes._cylinder(surface, size, Vector3(0.073, 0.045, 0), Vector3(0.16, 0.33, 0.16), 6)
			shapes._box(surface, size, Vector3(0.28, 0.117, 0), Vector3(0.27, 0.43, 0.42))
			shapes._cylinder(surface, size, Vector3(0.28, 0.285, 0), Vector3(0.19, 0.12, 0.50), 6, false, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.027, 0.363, 0), Vector3(0.87, 0.101, 0.29), Basis(Vector3.BACK, -0.17))
		"pastry_blending_tool":
			shapes._cylinder(surface, size, Vector3(0, 0.323, 0), Vector3(0.76, 0.30, 0.51), 8, true)
			for z in [-0.36, -0.18, 0.0, 0.18, 0.36]:
				for side in [-1, 1]:
					shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.309, -0.054, z), Vector3(0.060, 0.67, 0.043), Basis(Vector3.BACK, side * -0.37))
				shapes._box(surface, size, Vector3(0, -0.379, z), Vector3(0.43, 0.091, 0.043))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.384, 0.196, 0), Vector3(0.09, 0.22, 0.79))
		"ceramic_pie_vent_bird":
			shapes._append(surface, _cup(0.16, 0.50), size, Vector3(0, -0.236, 0), Vector3(0.93, 0.48, 0.94))
			shapes._append(surface, _round_mesh(), size, Vector3(-0.061, 0.115, 0), Vector3(0.61, 0.73, 0.64))
			shapes._cone(surface, size, Vector3(0.272, 0.281, 0), Vector3(0.36, 0.19, 0.19), true)
			shapes._box(surface, size, Vector3(-0.316, 0.018, 0), Vector3(0.28, 0.12, 0.31))
		"tart_shell_tamper":
			shapes._cylinder(surface, size, Vector3(0, -0.361, 0), Vector3(0.98, 0.25, 0.98), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.004, 0), Vector3(0.36, 0.65, 0.37), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.365, 0), Vector3(0.67, 0.23, 0.67), 10)
		"triangular_croissant_guide":
			shapes._box(surface, size, Vector3(0, -0.18, -0.365), Vector3(0.96, 0.61, 0.085))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.228, -0.18, 0.047), Vector3(0.91, 0.61, 0.075), side * -1.11)
			shapes._cylinder(surface, size, Vector3(0, 0.221, -0.11), Vector3(0.30, 0.45, 0.29), 8)
			shapes._box(surface, size, Vector3(0, -0.074, -0.10), Vector3(0.58, 0.14, 0.093))
		_:
			return false
	return true


static func _cup(top: float, base: float) -> CylinderMesh:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = top
	mesh.bottom_radius = base
	mesh.radial_segments = 8
	mesh.cap_top = false
	return mesh


static func _round_mesh() -> SphereMesh:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 4
	return mesh
