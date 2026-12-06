extends RefCounted

const ITEMS := [
	{"type": "cafe_two_group_espresso_model", "name": "Миниатюра двухгруппной эспрессо-машины", "size_m": Vector3(0.26, 0.16, 0.17), "mass_kg": 0.31},
	{"type": "cafe_hopper_grinder_model", "name": "Миниатюра кофемолки с бункером", "size_m": Vector3(0.096, 0.23, 0.132), "mass_kg": 0.18},
	{"type": "vacuum_coffee_brewer_model", "name": "Миниатюра вакуумной кофеварки на стойке", "size_m": Vector3(0.13, 0.219, 0.093), "mass_kg": 0.16},
	{"type": "bottomless_espresso_portafilter", "name": "Бездонный холдер кофемашины", "size_m": Vector3(0.205, 0.037, 0.078), "mass_kg": 0.17},
	{"type": "cafe_grounds_knock_box", "name": "Контейнер с перекладиной для кофейного жмыха", "size_m": Vector3(0.14, 0.091, 0.121), "mass_kg": 0.21},
	{"type": "barista_steaming_pitcher", "name": "Молочник бариста с острым носиком", "size_m": Vector3(0.114, 0.099, 0.081), "mass_kg": 0.11},
	{"type": "spindle_milkshake_mixer_model", "name": "Миниатюра шпиндельного миксера для коктейлей", "size_m": Vector3(0.108, 0.238, 0.121), "mass_kg": 0.18},
	{"type": "plate_stack_dispenser_trolley", "name": "Миниатюра тележки-диспенсера стопки тарелок", "size_m": Vector3(0.137, 0.21, 0.137), "mass_kg": 0.18},
	{"type": "bar_bottle_speed_rail", "name": "Подвесная барная секция для бутылок", "size_m": Vector3(0.21, 0.072, 0.059), "mass_kg": 0.15},
	{"type": "kitchen_order_ticket_rail", "name": "Кухонная рейка с зажатыми листками заказов", "size_m": Vector3(0.204, 0.067, 0.017), "mass_kg": 0.045},
	{"type": "double_pass_heat_lamp_model", "name": "Миниатюра двойной лампы подогрева на выдаче", "size_m": Vector3(0.23, 0.193, 0.121), "mass_kg": 0.14},
	{"type": "restaurant_fryer_model", "name": "Миниатюра фритюрницы с поднятой корзиной", "size_m": Vector3(0.151, 0.145, 0.175), "mass_kg": 0.21},
	{"type": "salamander_broiler_model", "name": "Миниатюра открытого гриля-саламандры", "size_m": Vector3(0.201, 0.149, 0.13), "mass_kg": 0.23},
	{"type": "restaurant_bain_marie_model", "name": "Миниатюра мармита с тремя гастроёмкостями", "size_m": Vector3(0.213, 0.083, 0.129), "mass_kg": 0.20},
	{"type": "hood_glasswasher_model", "name": "Миниатюра купольной посудомоечной машины", "size_m": Vector3(0.155, 0.228, 0.139), "mass_kg": 0.25},
	{"type": "deli_slicer_model", "name": "Миниатюра дискового гастрономического слайсера", "size_m": Vector3(0.182, 0.145, 0.15), "mass_kg": 0.22},
	{"type": "dual_slush_dispenser_model", "name": "Миниатюра двухсекционного аппарата для слаша", "size_m": Vector3(0.18, 0.18, 0.12), "mass_kg": 0.23},
	{"type": "restaurant_ice_flaker_model", "name": "Миниатюра льдогенератора с откидным люком", "size_m": Vector3(0.149, 0.186, 0.14), "mass_kg": 0.20},
	{"type": "whipped_cream_siphon", "name": "Сифон для взбитых сливок с фигурной насадкой", "size_m": Vector3(0.096, 0.216, 0.065), "mass_kg": 0.19},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"cafe_two_group_espresso_model":
			shapes._box(surface, size, Vector3(0, -0.402, 0), Vector3(1, 0.169, 0.98))
			shapes._box(surface, size, Vector3(0, 0.10, -0.277), Vector3(0.89, 0.75, 0.427))
			shapes._box(surface, size, Vector3(0, 0.291, 0.08), Vector3(0.96, 0.29, 0.77))
			for x in [-0.24, 0.18]:
				shapes._cylinder(surface, size, Vector3(x, 0.107, 0.17), Vector3(0.23, 0.18, 0.30), 8)
				shapes._box(surface, size, Vector3(x, 0.028, 0.324), Vector3(0.075, 0.081, 0.29))
			shapes._box(surface, size, Vector3(0.399, -0.085, 0.15), Vector3(0.035, 0.446, 0.05), -0.10)
		"cafe_hopper_grinder_model":
			shapes._box(surface, size, Vector3(0, -0.423, 0.027), Vector3(0.97, 0.133, 0.94))
			shapes._box(surface, size, Vector3(0, -0.17, -0.20), Vector3(0.76, 0.452, 0.55))
			shapes._cylinder(surface, size, Vector3(0, 0.071, -0.122), Vector3(0.91, 0.14, 0.62), 8)
			shapes._append(surface, _taper(0.48, 0.26), size, Vector3(0, 0.276, -0.122), Vector3(0.94, 0.330, 0.75))
			shapes._cylinder(surface, size, Vector3(0, 0.458, -0.122), Vector3(0.94, 0.073, 0.75), 8)
			shapes._box(surface, size, Vector3(0, -0.081, 0.18), Vector3(0.34, 0.17, 0.36))
		"vacuum_coffee_brewer_model":
			shapes._box(surface, size, Vector3(0, -0.438, 0), Vector3(0.97, 0.114, 0.98))
			shapes._box(surface, size, Vector3(0.40, -0.122, 0), Vector3(0.098, 0.565, 0.125))
			shapes._box(surface, size, Vector3(0.079, 0.054, 0.035), Vector3(0.65, 0.081, 0.15))
			var flask := SphereMesh.new()
			flask.radial_segments = 8
			flask.rings = 3
			shapes._append(surface, flask, size, Vector3(-0.15, -0.145, 0), Vector3(0.65, 0.38, 0.91))
			shapes._cylinder(surface, size, Vector3(-0.15, 0.057, 0), Vector3(0.24, 0.124, 0.30), 8)
			shapes._append(surface, _taper(0.50, 0.28, false), size, Vector3(-0.15, 0.285, 0), Vector3(0.64, 0.41, 0.74))
			shapes._cylinder(surface, size, Vector3(-0.15, -0.365, 0), Vector3(0.30, 0.112, 0.35), 8)
		"bottomless_espresso_portafilter":
			shapes._ring(surface, size, Vector3(0.302, 0.04, 0), Vector3(0.37, 0.88, 0.99))
			shapes._cylinder(surface, size, Vector3(-0.253, 0.04, 0), Vector3(0.463, 0.62, 0.32), 8, true)
			shapes._box(surface, size, Vector3(0.043, 0.04, 0), Vector3(0.23, 0.38, 0.17))
			for z in [-0.409, 0.409]:
				shapes._box(surface, size, Vector3(0.27, 0.20, z), Vector3(0.15, 0.20, 0.18))
		"cafe_grounds_knock_box":
			shapes._box(surface, size, Vector3(0, -0.415, 0), Vector3(0.93, 0.16, 0.94))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.452, -0.03, 0), Vector3(0.081, 0.81, 0.98))
				shapes._box(surface, size, Vector3(0, -0.052, side * 0.448), Vector3(0.85, 0.77, 0.087))
			shapes._cylinder(surface, size, Vector3(0, 0.29, -0.025), Vector3(0.97, 0.15, 0.12), 8, true)
		"barista_steaming_pitcher":
			shapes._append(surface, _taper(0.43, 0.50, false), size, Vector3(-0.08, -0.06, 0), Vector3(0.73, 0.85, 0.98))
			shapes._ring(surface, size, Vector3(-0.08, 0.36, 0), Vector3(0.67, 0.16, 0.91))
			shapes._box(surface, size, Vector3(-0.391, 0.333, 0), Vector3(0.203, 0.15, 0.21))
			shapes._box(surface, size, Vector3(0.331, 0.25, 0), Vector3(0.23, 0.088, 0.19))
			shapes._box(surface, size, Vector3(0.421, 0.05, 0), Vector3(0.086, 0.36, 0.18))
			shapes._box(surface, size, Vector3(0.331, -0.133, 0), Vector3(0.23, 0.088, 0.19))
		"spindle_milkshake_mixer_model":
			shapes._box(surface, size, Vector3(0, -0.438, 0), Vector3(0.93, 0.12, 0.97))
			shapes._box(surface, size, Vector3(0, -0.015, -0.387), Vector3(0.36, 0.84, 0.194))
			shapes._box(surface, size, Vector3(0, 0.352, -0.049), Vector3(0.77, 0.24, 0.77))
			shapes._cylinder(surface, size, Vector3(0, 0.107, 0.257), Vector3(0.081, 0.321, 0.078), 6)
			shapes._append(surface, _taper(0.50, 0.32, false), size, Vector3(0, -0.228, 0.144), Vector3(0.69, 0.335, 0.62))
		"plate_stack_dispenser_trolley":
			shapes._box(surface, size, Vector3(0, -0.317, 0), Vector3(0.99, 0.16, 0.99))
			shapes._append(surface, _taper(0.50, 0.50, false), size, Vector3(0, 0.026, 0), Vector3(0.83, 0.59, 0.84))
			for y in [0.30, 0.343, 0.386]:
				shapes._cylinder(surface, size, Vector3(0, y, 0), Vector3(0.72, 0.052, 0.73), 10)
			for x in [-0.36, 0.36]:
				for z in [-0.34, 0.34]:
					shapes._cylinder(surface, size, Vector3(x, -0.432, z), Vector3(0.13, 0.125, 0.18), 6, true)
			shapes._box(surface, size, Vector3(0, 0.268, -0.443), Vector3(0.65, 0.065, 0.089))
		"bar_bottle_speed_rail":
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.97, 0.16, 0.96))
			shapes._box(surface, size, Vector3(0, 0.27, -0.435), Vector3(0.98, 0.42, 0.12))
			shapes._box(surface, size, Vector3(0, -0.185, 0.435), Vector3(0.98, 0.38, 0.12))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.454, -0.09, 0), Vector3(0.084, 0.53, 0.92))
			for x in [-0.25, 0, 0.25]:
				shapes._box(surface, size, Vector3(x, -0.24, -0.02), Vector3(0.047, 0.24, 0.89))
		"kitchen_order_ticket_rail":
			shapes._box(surface, size, Vector3(0, 0.345, -0.147), Vector3(0.995, 0.28, 0.69))
			for x in [-0.31, 0, 0.308]:
				var center := Vector3(x, -0.08, 0.18)
				shapes._box(surface, size, center, Vector3(0.209, 0.79, 0.111))
				for line in [-0.25, -0.10, 0.05]:
					shapes._box(surface, size, center + Vector3(0, line, 0.073), Vector3(0.139, 0.043, 0.062))
		"double_pass_heat_lamp_model":
			shapes._box(surface, size, Vector3(0, -0.424, -0.196), Vector3(0.80, 0.15, 0.57))
			shapes._cylinder(surface, size, Vector3(0, 0.01, -0.325), Vector3(0.056, 0.82, 0.1), 6)
			shapes._box(surface, size, Vector3(0, 0.418, -0.014), Vector3(0.81, 0.12, 0.69))
			for x in [-0.269, 0.269]:
				shapes._append(surface, _taper(0.21, 0.50, false), size, Vector3(x, 0.272, 0.15), Vector3(0.451, 0.24, 0.64))
		"restaurant_fryer_model":
			shapes._box(surface, size, Vector3(0, -0.232, 0), Vector3(1, 0.515, 0.98))
			shapes._box(surface, size, Vector3(0, 0.043, -0.391), Vector3(0.89, 0.22, 0.18))
			shapes._box(surface, size, Vector3(0, 0.078, -0.018), Vector3(0.61, 0.07, 0.57))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.29, 0.208, -0.018), Vector3(0.045, 0.26, 0.57))
				shapes._box(surface, size, Vector3(0, 0.208, -0.018 + side * 0.26), Vector3(0.58, 0.26, 0.045))
			shapes._box(surface, size, Vector3(0, 0.322, 0.331), Vector3(0.071, 0.091, 0.334))
		"salamander_broiler_model":
			shapes._box(surface, size, Vector3(0, -0.431, 0), Vector3(0.99, 0.12, 0.95))
			shapes._box(surface, size, Vector3(0, 0.379, 0), Vector3(0.99, 0.22, 0.96))
			shapes._box(surface, size, Vector3(0, -0.053, -0.433), Vector3(0.95, 0.71, 0.116))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.445, -0.01, 0), Vector3(0.103, 0.68, 0.94))
			for z in [-0.31, -0.12, 0.07, 0.26]:
				shapes._box(surface, size, Vector3(0, -0.161, z), Vector3(0.82, 0.062, 0.055))
		"restaurant_bain_marie_model":
			shapes._box(surface, size, Vector3(0, -0.231, 0), Vector3(0.99, 0.52, 0.97))
			for x in [-0.32, 0, 0.32]:
				shapes._box(surface, size, Vector3(x, 0.166, 0), Vector3(0.286, 0.29, 0.80))
				shapes._box(surface, size, Vector3(x, 0.321, 0), Vector3(0.105, 0.072, 0.043))
				for side in [-1, 1]:
					shapes._box(surface, size, Vector3(x + side * 0.052, 0.271, 0), Vector3(0.032, 0.129, 0.043))
		"hood_glasswasher_model":
			shapes._box(surface, size, Vector3(0, -0.328, 0), Vector3(0.89, 0.315, 0.94))
			shapes._box(surface, size, Vector3(0, 0.291, 0), Vector3(0.93, 0.39, 0.95))
			shapes._box(surface, size, Vector3(0, -0.059, -0.407), Vector3(0.88, 0.37, 0.15))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.428, -0.063, -0.29), Vector3(0.075, 0.41, 0.168))
				shapes._box(surface, size, Vector3(side * 0.421, -0.102, 0.07), Vector3(0.071, 0.071, 0.69))
			shapes._cylinder(surface, size, Vector3(0, 0.211, 0.436), Vector3(0.79, 0.048, 0.102), 6, true)
		"deli_slicer_model":
			shapes._box(surface, size, Vector3(0, -0.395, 0), Vector3(0.99, 0.18, 0.93))
			shapes._box(surface, size, Vector3(0.25, -0.164, -0.28), Vector3(0.42, 0.32, 0.39))
			var disc := CylinderMesh.new()
			disc.radial_segments = 12
			shapes._append(surface, disc, size, Vector3(0.211, 0.122, -0.15), Vector3(0.52, 0.075, 0.67), Basis(Vector3.RIGHT, PI / 2.0) * Basis(Vector3.BACK, 0.23))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.211, -0.116, 0.188), Vector3(0.47, 0.086, 0.52), Basis(Vector3.BACK, 0.26))
			shapes._box(surface, size, Vector3(-0.343, 0.046, 0.15), Vector3(0.12, 0.21, 0.341))
		"dual_slush_dispenser_model":
			shapes._box(surface, size, Vector3(0, -0.303, 0), Vector3(0.99, 0.37, 0.97))
			for x in [-0.247, 0.247]:
				shapes._box(surface, size, Vector3(x, 0.118, -0.07), Vector3(0.421, 0.49, 0.80))
				shapes._box(surface, size, Vector3(x, 0.401, -0.07), Vector3(0.438, 0.15, 0.84))
				shapes._box(surface, size, Vector3(x, -0.077, 0.346), Vector3(0.10, 0.133, 0.169))
				shapes._box(surface, size, Vector3(x, 0.051, 0.427), Vector3(0.10, 0.18, 0.083))
		"restaurant_ice_flaker_model":
			shapes._box(surface, size, Vector3(0, -0.11, -0.101), Vector3(0.99, 0.77, 0.79))
			shapes._box(surface, size, Vector3(0, 0.374, -0.059), Vector3(0.99, 0.21, 0.88))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.085, 0.266), Vector3(0.86, 0.292, 0.22), Basis(Vector3.RIGHT, 0.58))
			shapes._box(surface, size, Vector3(0, 0.132, 0.447), Vector3(0.58, 0.072, 0.086))
			for y in [-0.407, -0.322, -0.237]:
				shapes._box(surface, size, Vector3(0, y, 0.302), Vector3(0.79, 0.036, 0.09))
		"whipped_cream_siphon":
			shapes._cylinder(surface, size, Vector3(-0.12, -0.169, 0), Vector3(0.73, 0.636, 0.98), 10)
			shapes._append(surface, _taper(0.30, 0.49), size, Vector3(-0.12, 0.174, 0), Vector3(0.74, 0.133, 0.99))
			shapes._cylinder(surface, size, Vector3(-0.12, 0.291, 0), Vector3(0.55, 0.127, 0.76), 8)
			shapes._box(surface, size, Vector3(0.135, 0.192, 0), Vector3(0.59, 0.082, 0.24))
			shapes._box(surface, size, Vector3(-0.12, 0.371, 0.10), Vector3(0.22, 0.145, 0.44))
			shapes._cone(surface, size, Vector3(-0.12, 0.447, 0.26), Vector3(0.23, 0.1, 0.39))
		_:
			return false
	return true


static func _taper(top: float, bottom: float, cap_top := true) -> CylinderMesh:
	var mesh := CylinderMesh.new()
	mesh.top_radius = top
	mesh.bottom_radius = bottom
	mesh.height = 1.0
	mesh.radial_segments = 8
	mesh.rings = 0
	mesh.cap_top = cap_top
	return mesh
