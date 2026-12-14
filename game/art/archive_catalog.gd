extends RefCounted

const ITEMS := [
	{"type": "conservation_book_cradle", "name": "Книжная люлька для старинного тома", "size_m": Vector3(0.23, 0.091, 0.17), "mass_kg": 0.23},
	{"type": "manuscript_snake_weight", "name": "Гибкий груз-змейка для рукописей", "size_m": Vector3(0.177, 0.026, 0.075), "mass_kg": 0.12},
	{"type": "bookbinding_bone_folder", "name": "Переплётная косточка для сгибов", "size_m": Vector3(0.151, 0.014, 0.035), "mass_kg": 0.019},
	{"type": "brass_folio_corner", "name": "Латунный уголок оклада книги", "size_m": Vector3(0.068, 0.021, 0.067), "mass_kg": 0.024},
	{"type": "conservation_heated_spatula", "name": "Термошпатель для реставрации бумаги", "size_m": Vector3(0.182, 0.034, 0.037), "mass_kg": 0.09},
	{"type": "book_spine_paste_brush", "name": "Кисть для проклейки книжного корешка", "size_m": Vector3(0.073, 0.143, 0.034), "mass_kg": 0.054},
	{"type": "document_humidification_chamber", "name": "Камера увлажнения документов с решёткой", "size_m": Vector3(0.234, 0.118, 0.156), "mass_kg": 0.31},
	{"type": "archive_thermohygrograph_model", "name": "Миниатюра барабанного термогигрографа", "size_m": Vector3(0.141, 0.091, 0.083), "mass_kg": 0.15},
	{"type": "microfilm_viewer_model", "name": "Миниатюра аппарата для чтения микрофильмов", "size_m": Vector3(0.154, 0.168, 0.138), "mass_kg": 0.22},
	{"type": "manual_microfilm_rewinder", "name": "Ручной перемотчик микрофильма", "size_m": Vector3(0.178, 0.126, 0.093), "mass_kg": 0.18},
	{"type": "partly_unrolled_parchment", "name": "Частично развёрнутый пергамент", "size_m": Vector3(0.181, 0.033, 0.136), "mass_kg": 0.019},
	{"type": "movable_archive_shelves_model", "name": "Макет передвижных архивных стеллажей", "size_m": Vector3(0.182, 0.177, 0.119), "mass_kg": 0.21},
	{"type": "library_card_catalog_cabinet", "name": "Миниатюра шкафа каталожных карточек", "size_m": Vector3(0.166, 0.147, 0.10), "mass_kg": 0.23},
	{"type": "overhead_book_retriever", "name": "Рычажный захват книг с верхней полки", "size_m": Vector3(0.061, 0.277, 0.044), "mass_kg": 0.14},
	{"type": "floor_lectern_model", "name": "Миниатюра наклонного пюпитра на ножке", "size_m": Vector3(0.102, 0.187, 0.092), "mass_kg": 0.112},
	{"type": "library_security_gate_model", "name": "Макет противокражных ворот библиотеки", "size_m": Vector3(0.116, 0.185, 0.071), "mass_kg": 0.09},
	{"type": "reading_carrel_model", "name": "Макет читательского места с перегородками", "size_m": Vector3(0.172, 0.152, 0.14), "mass_kg": 0.135},
	{"type": "engraved_archive_tablet", "name": "Глиняная табличка с клинописью", "size_m": Vector3(0.093, 0.027, 0.114), "mass_kg": 0.11},
	{"type": "friction_page_turner", "name": "Ручка для перелистывания страниц", "size_m": Vector3(0.129, 0.025, 0.043), "mass_kg": 0.029},
	{"type": "angled_library_bookend", "name": "Угловой ограничитель для книг", "size_m": Vector3(0.105, 0.132, 0.093), "mass_kg": 0.16},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"conservation_book_cradle":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.233, -0.371, 0), Vector3(0.47, 0.21, 0.91))
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.233, 0.069, 0), Vector3(0.53, 0.14, 0.97), Basis(Vector3.BACK, side * 0.51))
				shapes._box(surface, size, Vector3(side * 0.353, -0.147, 0), Vector3(0.14, 0.30, 0.80))
		"manuscript_snake_weight":
			var bead := SphereMesh.new()
			bead.radial_segments = 6
			bead.rings = 2
			for index in range(7):
				var angle := index * PI / 6.0
				shapes._append(surface, bead, size, Vector3(-0.385 + index * 0.128, 0, sin(angle) * 0.51 - 0.22), Vector3(0.21, 0.88, 0.42))
			shapes._box(surface, size, Vector3(-0.415, 0.02, -0.32), Vector3(0.136, 0.50, 0.12), 0.22)
		"bookbinding_bone_folder":
			var blade := CylinderMesh.new()
			blade.height = 1.0
			blade.bottom_radius = 0.50
			blade.top_radius = 0.19
			blade.radial_segments = 6
			shapes._append(surface, blade, size, Vector3(0.02, 0, 0), Vector3(0.61, 0.89, 0.93), Basis(Vector3.BACK, -PI / 2))
			shapes._cylinder(surface, size, Vector3(-0.415, 0, 0), Vector3(0.17, 0.56, 0.85), 8, true)
		"brass_folio_corner":
			shapes._box(surface, size, Vector3(-0.385, -0.09, 0), Vector3(0.212, 0.38, 0.96))
			shapes._box(surface, size, Vector3(0, -0.09, -0.39), Vector3(0.96, 0.38, 0.20))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.21, 0.154, -0.21), Vector3(0.53, 0.14, 0.26), Basis(Vector3.UP, PI / 4))
			shapes._cylinder(surface, size, Vector3(-0.337, 0.205, -0.331), Vector3(0.16, 0.32, 0.16), 6)
		"conservation_heated_spatula":
			shapes._cylinder(surface, size, Vector3(-0.228, 0, 0), Vector3(0.52, 0.85, 0.87), 8, true)
			shapes._cylinder(surface, size, Vector3(0.146, 0, 0), Vector3(0.26, 0.26, 0.31), 6, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.352, 0.08, 0), Vector3(0.24, 0.19, 0.83), Basis(Vector3.BACK, 0.34))
			shapes._box(surface, size, Vector3(-0.22, 0.407, 0), Vector3(0.13, 0.16, 0.29))
		"book_spine_paste_brush":
			shapes._cylinder(surface, size, Vector3(0, 0.18, 0), Vector3(0.35, 0.61, 0.91), 8)
			shapes._box(surface, size, Vector3(0, -0.14, 0), Vector3(0.86, 0.17, 0.83))
			for index in range(5):
				shapes._box(surface, size, Vector3(-0.36 + index * 0.18, -0.352, 0), Vector3(0.167, 0.27 - 0.022 * abs(index - 2), 0.74))
		"document_humidification_chamber":
			shapes._box(surface, size, Vector3(0, -0.415, 0), Vector3(0.95, 0.14, 0.91))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.441, -0.156, 0), Vector3(0.09, 0.49, 0.90))
				shapes._box(surface, size, Vector3(0, -0.156, side * 0.419), Vector3(0.90, 0.49, 0.088))
			for x in [-0.29, -0.145, 0.0, 0.145, 0.29]:
				shapes._box(surface, size, Vector3(x, -0.083, 0), Vector3(0.041, 0.066, 0.83))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.231, -0.236), Vector3(0.93, 0.11, 0.51), Basis(Vector3.RIGHT, -0.64))
			shapes._box(surface, size, Vector3(0, 0.414, -0.097), Vector3(0.24, 0.14, 0.063))
		"archive_thermohygrograph_model":
			shapes._box(surface, size, Vector3(0, -0.394, 0), Vector3(0.97, 0.17, 0.94))
			shapes._cylinder(surface, size, Vector3(-0.228, 0.007, 0), Vector3(0.47, 0.68, 0.87), 10)
			shapes._box(surface, size, Vector3(0.255, -0.021, -0.073), Vector3(0.39, 0.59, 0.67))
			shapes._box(surface, size, Vector3(0.162, 0.16, 0.376), Vector3(0.51, 0.061, 0.074), 0.19)
			shapes._box(surface, size, Vector3(-0.059, 0.358, 0.36), Vector3(0.55, 0.075, 0.084))
		"microfilm_viewer_model":
			shapes._box(surface, size, Vector3(0, -0.399, 0), Vector3(0.96, 0.16, 0.96))
			shapes._box(surface, size, Vector3(0, 0.014, -0.185), Vector3(0.81, 0.71, 0.52))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.215, 0.13), Vector3(0.96, 0.50, 0.16), Basis(Vector3.RIGHT, -0.35))
			shapes._box(surface, size, Vector3(0, -0.252, 0.243), Vector3(0.46, 0.21, 0.43))
			shapes._cylinder(surface, size, Vector3(0.316, -0.262, 0.409), Vector3(0.17, 0.13, 0.12), 8, false, true)
		"manual_microfilm_rewinder":
			shapes._box(surface, size, Vector3(0, -0.412, 0), Vector3(0.97, 0.15, 0.92))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.305, -0.055, -0.234), Vector3(0.13, 0.62, 0.23))
				shapes._cylinder(surface, size, Vector3(side * 0.305, 0.185, -0.029), Vector3(0.36, 0.51, 0.137), 8, false, true)
				shapes._cylinder(surface, size, Vector3(side * 0.305, 0.185, 0.10), Vector3(0.26, 0.36, 0.16), 8, false, true)
			shapes._box(surface, size, Vector3(0, 0.041, 0.078), Vector3(0.63, 0.044, 0.14))
			shapes._box(surface, size, Vector3(0.384, 0.191, 0.296), Vector3(0.18, 0.054, 0.092))
		"partly_unrolled_parchment":
			shapes._cylinder(surface, size, Vector3(0, -0.035, -0.323), Vector3(0.96, 0.83, 0.33), 10, true)
			shapes._box(surface, size, Vector3(0, -0.336, 0.032), Vector3(0.94, 0.12, 0.63))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.251, 0.376), Vector3(0.94, 0.13, 0.22), Basis(Vector3.RIGHT, -0.80))
		"movable_archive_shelves_model":
			for z in [-0.319, 0.319]:
				shapes._box(surface, size, Vector3(0, -0.446, z), Vector3(0.98, 0.077, 0.10))
			for x in [-0.27, 0.27]:
				shapes._box(surface, size, Vector3(x, -0.354, 0), Vector3(0.28, 0.11, 0.86))
				shapes._box(surface, size, Vector3(x, 0.044, -0.409), Vector3(0.26, 0.76, 0.055))
				for side in [-1, 1]:
					shapes._box(surface, size, Vector3(x + side * 0.127, 0.045, 0), Vector3(0.042, 0.78, 0.83))
				for y in [-0.219, 0.022, 0.259, 0.403]:
					shapes._box(surface, size, Vector3(x, y, 0), Vector3(0.275, 0.061, 0.83))
			shapes._cylinder(surface, size, Vector3(-0.273, -0.170, 0.427), Vector3(0.12, 0.137, 0.095), 6, false, true)
		"library_card_catalog_cabinet":
			shapes._box(surface, size, Vector3(0, -0.017, -0.08), Vector3(0.96, 0.91, 0.805))
			for y in [-0.295, 0.0, 0.295]:
				for x in [-0.23, 0.23]:
					shapes._box(surface, size, Vector3(x, y, 0.343), Vector3(0.43, 0.268, 0.106))
					shapes._box(surface, size, Vector3(x, y - 0.04, 0.419), Vector3(0.19, 0.055, 0.096))
			shapes._box(surface, size, Vector3(0, 0.444, -0.026), Vector3(0.98, 0.105, 0.92))
		"overhead_book_retriever":
			shapes._cylinder(surface, size, Vector3(0, -0.014, 0), Vector3(0.14, 0.69, 0.15), 6)
			shapes._box(surface, size, Vector3(0, -0.409, 0), Vector3(0.34, 0.16, 0.46))
			shapes._box(surface, size, Vector3(0.19, -0.382, 0), Vector3(0.17, 0.065, 0.22))
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.201, 0.342, 0), Vector3(0.078, 0.284, 0.22), Basis(Vector3.BACK, -side * 0.72))
				shapes._box(surface, size, Vector3(side * 0.297, 0.445, 0), Vector3(0.113, 0.068, 0.47))
		"floor_lectern_model":
			shapes._cylinder(surface, size, Vector3(0, -0.407, 0.03), Vector3(0.85, 0.14, 0.88), 8)
			shapes._cylinder(surface, size, Vector3(0, -0.028, 0.02), Vector3(0.14, 0.71, 0.17), 6)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.329, -0.043), Vector3(0.97, 0.086, 0.84), Basis(Vector3.RIGHT, 0.30))
			shapes._box(surface, size, Vector3(0, 0.292, 0.32), Vector3(0.94, 0.098, 0.092))
		"library_security_gate_model":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.37, -0.435, 0), Vector3(0.23, 0.10, 0.95))
				shapes._box(surface, size, Vector3(side * 0.37, 0.02, -0.28), Vector3(0.14, 0.86, 0.11))
				shapes._box(surface, size, Vector3(side * 0.37, 0.02, 0.28), Vector3(0.14, 0.86, 0.11))
				shapes._box(surface, size, Vector3(side * 0.37, 0.421, 0), Vector3(0.17, 0.111, 0.67))
		"reading_carrel_model":
			shapes._box(surface, size, Vector3(0, -0.022, 0), Vector3(0.95, 0.10, 0.96))
			shapes._box(surface, size, Vector3(0, 0.249, -0.436), Vector3(0.95, 0.46, 0.098))
			shapes._box(surface, size, Vector3(0, -0.339, -0.398), Vector3(0.80, 0.29, 0.081))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.423, 0.187, 0.006), Vector3(0.11, 0.33, 0.86))
				shapes._box(surface, size, Vector3(side * 0.426, -0.244, 0), Vector3(0.10, 0.48, 0.84))
		"engraved_archive_tablet":
			shapes._cylinder(surface, size, Vector3(0, -0.174, 0), Vector3(0.99, 0.60, 0.98), 6)
			shapes._box(surface, size, Vector3(0, 0.102, 0), Vector3(0.73, 0.20, 0.81), 0.08)
			for z in [-0.24, 0, 0.24]:
				for x in [-0.20, 0.06, 0.25]:
					shapes._box(surface, size, Vector3(x, 0.264, z), Vector3(0.13, 0.18, 0.044), 0.52)
		"friction_page_turner":
			shapes._cylinder(surface, size, Vector3(-0.17, -0.08, 0), Vector3(0.65, 0.56, 0.59), 8, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.226, 0.033, 0), Vector3(0.26, 0.20, 0.34), Basis(Vector3.BACK, 0.44))
			shapes._cylinder(surface, size, Vector3(0.367, 0.146, 0), Vector3(0.25, 0.51, 0.95), 8)
		"angled_library_bookend":
			shapes._box(surface, size, Vector3(0, -0.42, 0), Vector3(0.97, 0.13, 0.95))
			shapes._box(surface, size, Vector3(-0.422, -0.01, 0), Vector3(0.125, 0.94, 0.92))
			for z in [-0.23, 0.23]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(-0.102, -0.064, z), Vector3(0.085, 0.85, 0.09), Basis(Vector3.BACK, 0.75))
		_:
			return false
	return true
