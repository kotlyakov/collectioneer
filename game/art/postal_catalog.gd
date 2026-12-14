extends RefCounted

const ITEMS := [
	{"type": "perforated_postage_sheet", "name": "Лист почтовых марок с перфорацией", "size_m": Vector3(0.13, 0.006, 0.105), "mass_kg": 0.006},
	{"type": "flat_philatelic_tweezers", "name": "Филателистический пинцет с плоскими губками", "size_m": Vector3(0.143, 0.026, 0.037), "mass_kg": 0.032},
	{"type": "rotary_postmark_dater", "name": "Почтовый датер с поворотными барабанами", "size_m": Vector3(0.061, 0.106, 0.046), "mass_kg": 0.15},
	{"type": "lever_seal_press", "name": "Рычажный пресс для рельефной печати", "size_m": Vector3(0.146, 0.13, 0.072), "mass_kg": 0.37},
	{"type": "wicked_sealing_wax", "name": "Брусок сургуча с фитилём", "size_m": Vector3(0.107, 0.029, 0.036), "mass_kg": 0.032},
	{"type": "capped_postbox_model", "name": "Макет уличного почтового столба", "size_m": Vector3(0.092, 0.165, 0.091), "mass_kg": 0.12},
	{"type": "parcel_locker_bank_model", "name": "Макет постамата с открытой ячейкой", "size_m": Vector3(0.174, 0.173, 0.080), "mass_kg": 0.19},
	{"type": "postal_pigeonhole_case", "name": "Ячейки для сортировки корреспонденции", "size_m": Vector3(0.202, 0.159, 0.11), "mass_kg": 0.29},
	{"type": "sealed_mail_sack", "name": "Перевязанный почтовый мешок", "size_m": Vector3(0.124, 0.19, 0.106), "mass_kg": 0.12},
	{"type": "counter_postal_moistener", "name": "Настольная роликовая смачивалка", "size_m": Vector3(0.092, 0.051, 0.083), "mass_kg": 0.12},
	{"type": "counter_label_peeler", "name": "Станок для отделения этикеток от подложки", "size_m": Vector3(0.126, 0.081, 0.147), "mass_kg": 0.29},
	{"type": "slotted_letter_thickness_gauge", "name": "Почтовый шаблон толщины письма", "size_m": Vector3(0.22, 0.012, 0.115), "mass_kg": 0.059},
	{"type": "pneumatic_mail_capsule", "name": "Капсула пневматической почты", "size_m": Vector3(0.171, 0.070, 0.069), "mass_kg": 0.18},
	{"type": "comb_stamp_perforation_gauge", "name": "Зубцемер для почтовых марок", "size_m": Vector3(0.108, 0.011, 0.077), "mass_kg": 0.022},
	{"type": "philatelic_drying_rack", "name": "Рамка для сушки вымытых марок", "size_m": Vector3(0.152, 0.109, 0.103), "mass_kg": 0.078},
	{"type": "postal_counter_window_model", "name": "Макет окна выдачи писем", "size_m": Vector3(0.154, 0.185, 0.073), "mass_kg": 0.12},
	{"type": "brass_telegraph_key", "name": "Телеграфный ключ на подставке", "size_m": Vector3(0.131, 0.072, 0.078), "mass_kg": 0.24},
	{"type": "bubble_wrap_cutoff", "name": "Лист воздушно-пузырчатой плёнки", "size_m": Vector3(0.139, 0.014, 0.102), "mass_kg": 0.008},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"perforated_postage_sheet":
			shapes._box(surface, size, Vector3(0, -0.21, 0), Vector3(0.98, 0.24, 0.95))
			for z in [-0.28, 0.0, 0.28]:
				for x in [-0.32, 0.0, 0.32]:
					shapes._box(surface, size, Vector3(x, -0.008, z), Vector3(0.282, 0.16, 0.245))
			shapes._box(surface, size, Vector3(0, 0.07, 0.435), Vector3(0.74, 0.147, 0.043))
		"flat_philatelic_tweezers":
			shapes._box(surface, size, Vector3(-0.385, 0, 0), Vector3(0.204, 0.35, 0.78))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(-0.043, side * 0.17, 0), Vector3(0.68, 0.105, 0.44), Basis(Vector3.BACK, side * 0.42))
				shapes._box(surface, size, Vector3(0.364, side * 0.297, 0), Vector3(0.23, 0.083, 0.70))
		"rotary_postmark_dater":
			shapes._cylinder(surface, size, Vector3(0, 0.29, 0), Vector3(0.42, 0.36, 0.59), 8)
			shapes._box(surface, size, Vector3(0, -0.034, 0), Vector3(0.94, 0.33, 0.86))
			shapes._box(surface, size, Vector3(0, -0.411, 0), Vector3(0.92, 0.15, 0.91))
			for x in [-0.27, 0.0, 0.27]:
				shapes._cylinder(surface, size, Vector3(x, -0.263, 0.20), Vector3(0.19, 0.23, 0.40), 8, true)
		"lever_seal_press":
			shapes._box(surface, size, Vector3(0, -0.415, 0), Vector3(0.95, 0.15, 0.97))
			shapes._box(surface, size, Vector3(-0.341, -0.015, 0), Vector3(0.188, 0.75, 0.72))
			shapes._box(surface, size, Vector3(-0.202, 0.299, 0), Vector3(0.48, 0.15, 0.60))
			shapes._cylinder(surface, size, Vector3(0.021, 0.121, 0), Vector3(0.13, 0.414, 0.27), 8)
			shapes._cylinder(surface, size, Vector3(0.021, -0.116, 0), Vector3(0.26, 0.09, 0.54), 8)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.108, 0.373, 0), Vector3(0.72, 0.074, 0.20), Basis(Vector3.BACK, 0.22))
		"wicked_sealing_wax":
			shapes._cylinder(surface, size, Vector3(-0.08, -0.01, 0), Vector3(0.78, 0.81, 0.92), 6, true)
			shapes._cylinder(surface, size, Vector3(0.31, -0.01, 0), Vector3(0.15, 0.67, 0.76), 6, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.409, 0.04, 0), Vector3(0.143, 0.12, 0.14), Basis(Vector3.BACK, 0.30))
		"capped_postbox_model":
			shapes._cylinder(surface, size, Vector3(0, -0.431, 0), Vector3(0.99, 0.127, 0.99), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.05, 0), Vector3(0.81, 0.68, 0.81), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.321, 0), Vector3(0.97, 0.12, 0.97), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.402, 0), Vector3(0.72, 0.075, 0.72), 10)
			shapes._box(surface, size, Vector3(0, 0.19, 0.409), Vector3(0.58, 0.092, 0.14))
			shapes._box(surface, size, Vector3(0, 0.014, 0.396), Vector3(0.43, 0.16, 0.13))
		"parcel_locker_bank_model":
			shapes._box(surface, size, Vector3(0, -0.02, -0.237), Vector3(0.95, 0.95, 0.51))
			for x in [-0.31, 0.0, 0.31]:
				for y in [-0.32, 0.0, 0.32]:
					if x == 0.0 and y == 0.32:
						continue
					shapes._box(surface, size, Vector3(x, y, 0.025), Vector3(0.29, 0.28, 0.11))
			shapes._box(surface, size, Vector3(0.133, 0.32, 0.24), Vector3(0.033, 0.28, 0.49))
			shapes._box(surface, size, Vector3(0, -0.004, 0.108), Vector3(0.168, 0.16, 0.088))
		"postal_pigeonhole_case":
			shapes._box(surface, size, Vector3(0, 0, -0.412), Vector3(0.95, 0.96, 0.152))
			for x in [-0.445, -0.151, 0.151, 0.445]:
				shapes._box(surface, size, Vector3(x, 0, 0), Vector3(0.079, 0.95, 0.90))
			for y in [-0.435, -0.14, 0.14, 0.435]:
				shapes._box(surface, size, Vector3(0, y, 0), Vector3(0.95, 0.087, 0.90))
		"sealed_mail_sack":
			var bag := SphereMesh.new()
			bag.radial_segments = 8
			bag.rings = 4
			shapes._append(surface, bag, size, Vector3(0, -0.116, 0), Vector3(0.93, 0.73, 0.87))
			shapes._cylinder(surface, size, Vector3(-0.035, 0.233, 0), Vector3(0.50, 0.095, 0.53), 8)
			shapes._cone(surface, size, Vector3(-0.035, 0.331, 0), Vector3(0.64, 0.26, 0.62), false, true)
			shapes._box(surface, size, Vector3(0.20, 0.159, 0.286), Vector3(0.083, 0.22, 0.07), -0.26)
			shapes._box(surface, size, Vector3(0.019, -0.13, 0.39), Vector3(0.40, 0.20, 0.105))
		"counter_postal_moistener":
			shapes._box(surface, size, Vector3(0, -0.365, 0), Vector3(0.97, 0.24, 0.96))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.402, -0.039, 0), Vector3(0.147, 0.45, 0.91))
			shapes._cylinder(surface, size, Vector3(0, 0.139, 0), Vector3(0.73, 0.53, 0.66), 8, true)
			shapes._box(surface, size, Vector3(0, -0.176, 0.409), Vector3(0.76, 0.23, 0.156))
		"counter_label_peeler":
			shapes._box(surface, size, Vector3(0, -0.395, 0), Vector3(0.94, 0.19, 0.96))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.408, -0.013, -0.214), Vector3(0.105, 0.60, 0.49))
			shapes._cylinder(surface, size, Vector3(0, 0.154, -0.21), Vector3(0.74, 0.64, 0.55), 8, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.103, 0.152), Vector3(0.69, 0.081, 0.56), Basis(Vector3.RIGHT, 0.56))
			shapes._box(surface, size, Vector3(0, -0.239, 0.403), Vector3(0.69, 0.072, 0.139))
		"slotted_letter_thickness_gauge":
			for x in [-0.449, 0.03, 0.449]:
				shapes._box(surface, size, Vector3(x, 0, 0), Vector3(0.101, 0.61, 0.96))
			shapes._box(surface, size, Vector3(0, 0, -0.419), Vector3(0.90, 0.61, 0.122))
			shapes._box(surface, size, Vector3(0, 0, 0.407), Vector3(0.90, 0.61, 0.146))
			shapes._box(surface, size, Vector3(-0.214, 0, 0.157), Vector3(0.46, 0.61, 0.40))
		"pneumatic_mail_capsule":
			shapes._cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.87, 0.69, 0.71), 10, true)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.374, 0, 0), Vector3(0.20, 0.98, 0.94), 10, true)
			shapes._box(surface, size, Vector3(0.12, 0.345, 0), Vector3(0.29, 0.106, 0.27))
		"comb_stamp_perforation_gauge":
			shapes._box(surface, size, Vector3(-0.301, -0.12, 0), Vector3(0.38, 0.46, 0.92))
			for index in range(9):
				var z := -0.387 + 0.096 * index
				var length := 0.63 - 0.018 * index
				shapes._box(surface, size, Vector3(-0.15 + length * 0.5, -0.12, z), Vector3(length, 0.46, 0.052))
		"philatelic_drying_rack":
			for side in [-1, 1]:
				for end in [-1, 1]:
					shapes._box(surface, size, Vector3(side * 0.419, 0, end * 0.423), Vector3(0.075, 0.96, 0.081))
				shapes._box(surface, size, Vector3(side * 0.419, -0.291, 0), Vector3(0.075, 0.10, 0.91))
			for y in [-0.24, 0.0, 0.24]:
				for z in [-0.28, 0.0, 0.28]:
					shapes._box(surface, size, Vector3(0, y, z), Vector3(0.88, 0.05, 0.062))
		"postal_counter_window_model":
			shapes._box(surface, size, Vector3(0, -0.395, -0.08), Vector3(0.98, 0.19, 0.80))
			shapes._box(surface, size, Vector3(0, -0.12, 0), Vector3(0.93, 0.14, 0.98))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.425, 0.169, -0.10), Vector3(0.122, 0.53, 0.52))
			shapes._box(surface, size, Vector3(0, 0.433, -0.086), Vector3(0.94, 0.116, 0.55))
			for x in [-0.28, -0.14, 0.0, 0.14, 0.28]:
				shapes._box(surface, size, Vector3(x, 0.245, -0.115), Vector3(0.029, 0.31, 0.10))
		"brass_telegraph_key":
			shapes._box(surface, size, Vector3(0, -0.397, 0), Vector3(0.96, 0.19, 0.96))
			shapes._cylinder(surface, size, Vector3(-0.16, -0.14, 0), Vector3(0.29, 0.36, 0.68), 8)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.03, 0.128, 0), Vector3(0.81, 0.109, 0.19), Basis(Vector3.BACK, 0.14))
			shapes._cylinder(surface, size, Vector3(0.307, 0.284, 0), Vector3(0.24, 0.184, 0.56), 8)
			shapes._cylinder(surface, size, Vector3(0.11, -0.128, 0), Vector3(0.13, 0.36, 0.25), 6)
		"bubble_wrap_cutoff":
			shapes._box(surface, size, Vector3(0, -0.32, 0), Vector3(0.99, 0.25, 0.97))
			var bubble := SphereMesh.new()
			bubble.is_hemisphere = true
			bubble.radial_segments = 6
			bubble.rings = 2
			for z in [-0.29, 0.0, 0.29]:
				for x in [-0.34, -0.113, 0.113, 0.34]:
					shapes._append(surface, bubble, size, Vector3(x, -0.20, z), Vector3(0.202, 0.64, 0.242))
		_:
			return false
	return true
