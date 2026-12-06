extends RefCounted

const ITEMS := [
	{"type": "studio_octabox_model", "name": "Миниатюра студийного октабокса", "size_m": Vector3(0.165, 0.194, 0.097), "mass_kg": 0.13},
	{"type": "phone_ring_light", "name": "Кольцевой свет с держателем телефона", "size_m": Vector3(0.142, 0.195, 0.095), "mass_kg": 0.15},
	{"type": "tilting_camera_flash", "name": "Фотовспышка с поворотной головкой", "size_m": Vector3(0.073, 0.142, 0.083), "mass_kg": 0.13},
	{"type": "mini_fresnel_stage_spot", "name": "Миниатюра театрального прожектора Френеля", "size_m": Vector3(0.113, 0.139, 0.118), "mass_kg": 0.16},
	{"type": "upturned_wall_sconce", "name": "Настенное бра с направленным вверх плафоном", "size_m": Vector3(0.095, 0.126, 0.097), "mass_kg": 0.15},
	{"type": "branched_chandelier_model", "name": "Миниатюра рожковой люстры с подвесками", "size_m": Vector3(0.181, 0.145, 0.181), "mass_kg": 0.14},
	{"type": "bottle_lava_light", "name": "Лавовая лампа с восковыми каплями", "size_m": Vector3(0.081, 0.221, 0.080), "mass_kg": 0.23},
	{"type": "fiber_optic_light_spray", "name": "Световолоконный фонтан на подставке", "size_m": Vector3(0.144, 0.169, 0.143), "mass_kg": 0.17},
	{"type": "desktop_plasma_globe", "name": "Настольный плазменный шар", "size_m": Vector3(0.120, 0.148, 0.119), "mass_kg": 0.19},
	{"type": "hanging_mirror_disco_ball", "name": "Зеркальный дискошар с подвесом", "size_m": Vector3(0.112, 0.133, 0.112), "mass_kg": 0.10},
	{"type": "gobo_pattern_wheel", "name": "Диск узорных масок для луча прожектора", "size_m": Vector3(0.109, 0.016, 0.108), "mass_kg": 0.038},
	{"type": "stage_gel_filter_frame", "name": "Рамка со светофильтром для софита", "size_m": Vector3(0.117, 0.022, 0.139), "mass_kg": 0.044},
	{"type": "four_leaf_light_barn_doors", "name": "Четырёхлепестковые шторки для прожектора", "size_m": Vector3(0.169, 0.167, 0.075), "mass_kg": 0.094},
	{"type": "studio_bounce_umbrella_model", "name": "Миниатюра отражающего фотозонта", "size_m": Vector3(0.179, 0.116, 0.173), "mass_kg": 0.072},
	{"type": "hinged_photo_bounce_board", "name": "Двустворчатый фотоотражатель на ножках", "size_m": Vector3(0.142, 0.139, 0.086), "mass_kg": 0.10},
	{"type": "rotary_wall_dimmer", "name": "Настенный диммер с поворотной ручкой", "size_m": Vector3(0.086, 0.083, 0.038), "mass_kg": 0.089},
	{"type": "dual_track_light_model", "name": "Миниатюра световой шины с двумя спотами", "size_m": Vector3(0.183, 0.099, 0.062), "mass_kg": 0.12},
	{"type": "rolled_flexible_led_tape", "name": "Катушка светодиодной ленты со штекером", "size_m": Vector3(0.123, 0.036, 0.107), "mass_kg": 0.068},
	{"type": "loop_handle_chamberstick", "name": "Подсвечник с ручкой и поддоном", "size_m": Vector3(0.117, 0.118, 0.091), "mass_kg": 0.115},
	{"type": "neon_zigzag_wall_sign", "name": "Неоновая вывеска в форме молнии", "size_m": Vector3(0.127, 0.161, 0.025), "mass_kg": 0.098},
	{"type": "solar_path_light_spike", "name": "Садовый фонарик с солнечной панелью и колышком", "size_m": Vector3(0.069, 0.213, 0.067), "mass_kg": 0.086},
	{"type": "emergency_exit_luminaire", "name": "Световое табло выхода с бегущей фигурой", "size_m": Vector3(0.156, 0.085, 0.033), "mass_kg": 0.12},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"studio_octabox_model":
			var hood := _cone(0.5, 0.15, 8)
			shapes._append(surface, hood, size, Vector3(0, 0.191, 0.095), Vector3(0.97, 0.66, 0.58), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(0, 0.191, 0.372), Vector3(0.94, 0.56, 0.12), 8, false, true)
			shapes._cylinder(surface, size, Vector3(0, -0.07, -0.167), Vector3(0.093, 0.54, 0.15), 6)
			for index in range(3):
				var spin := Basis(Vector3.UP, index * TAU / 3.0)
				shapes._append(surface, BoxMesh.new(), size, Vector3(0, -0.388, -0.167) + spin * Vector3(0.13, 0, 0), Vector3(0.29, 0.09, 0.080), spin)
		"phone_ring_light":
			shapes._append(surface, _rim(0.32, 0.50), size, Vector3(0, 0.191, 0), Vector3(0.96, 0.51, 0.59), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(0, -0.229, 0), Vector3(0.09, 0.37, 0.13), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.433, 0), Vector3(0.57, 0.103, 0.87), 8)
			shapes._box(surface, size, Vector3(0, 0.063, 0.02), Vector3(0.076, 0.32, 0.17))
			shapes._box(surface, size, Vector3(0, 0.177, 0.095), Vector3(0.39, 0.095, 0.18))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.18, 0.177, 0.193), Vector3(0.064, 0.095, 0.09))
		"tilting_camera_flash":
			size *= 0.96
			shapes._box(surface, size, Vector3(0, -0.176, -0.08), Vector3(0.77, 0.53, 0.71))
			shapes._box(surface, size, Vector3(0, -0.448, -0.08), Vector3(0.58, 0.095, 0.39))
			shapes._cylinder(surface, size, Vector3(0, 0.114, -0.085), Vector3(0.83, 0.25, 0.54), 8, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.305, 0.033), Vector3(0.96, 0.24, 0.79), Basis(Vector3.RIGHT, 0.23))
			shapes._box(surface, size, Vector3(0, 0.209, 0.436), Vector3(0.78, 0.177, 0.100))
		"mini_fresnel_stage_spot":
			shapes._cylinder(surface, size, Vector3(0, 0.13, -0.046), Vector3(0.81, 0.52, 0.74), 10, false, true)
			shapes._cylinder(surface, size, Vector3(0, 0.13, 0.335), Vector3(0.94, 0.61, 0.13), 10, false, true)
			shapes._append(surface, _rim(0.38, 0.50), size, Vector3(0, 0.13, 0.414), Vector3(0.76, 0.37, 0.47), Basis(Vector3.RIGHT, PI / 2))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.427, -0.082, 0), Vector3(0.094, 0.48, 0.16))
			shapes._box(surface, size, Vector3(0, -0.373, 0), Vector3(0.98, 0.16, 0.48))
		"upturned_wall_sconce":
			shapes._cylinder(surface, size, Vector3(0, -0.079, -0.379), Vector3(0.59, 0.72, 0.21), 8, false, true)
			shapes._box(surface, size, Vector3(0, -0.17, -0.16), Vector3(0.17, 0.17, 0.38))
			shapes._cylinder(surface, size, Vector3(0, -0.083, 0.112), Vector3(0.24, 0.28, 0.23), 8)
			var shade := _cone(0.50, 0.24, 8)
			shade.cap_top = false
			shapes._append(surface, shade, size, Vector3(0, 0.215, 0.049), Vector3(0.96, 0.45, 0.86))
		"branched_chandelier_model":
			shapes._cylinder(surface, size, Vector3(0, 0.422, 0), Vector3(0.22, 0.141, 0.22), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.13, 0), Vector3(0.090, 0.53, 0.090), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.109, 0), Vector3(0.24, 0.18, 0.24), 8)
			for index in range(4):
				var spin := Basis(Vector3.UP, index * TAU / 4.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.211, -0.132, 0), Vector3(0.43, 0.058, 0.067), spin)
				shapes._cylinder(surface, size, spin * Vector3(0.38, -0.021, 0), Vector3(0.18, 0.30, 0.18), 6)
				shapes._cone(surface, size, spin * Vector3(0.326, -0.243, 0), Vector3(0.099, 0.195, 0.099), false, true)
		"bottle_lava_light":
			shapes._append(surface, _cone(0.32, 0.50, 8), size, Vector3(0, -0.358, 0), Vector3(0.97, 0.26, 0.97))
			var bottle := _cone(0.25, 0.50, 10)
			shapes._append(surface, bottle, size, Vector3(0, 0.017, 0), Vector3(0.80, 0.58, 0.80))
			shapes._append(surface, _round_mesh(), size, Vector3(-0.141, -0.051, 0.235), Vector3(0.35, 0.27, 0.27))
			shapes._append(surface, _round_mesh(), size, Vector3(0.117, 0.139, 0.21), Vector3(0.27, 0.16, 0.24))
			shapes._append(surface, _cone(0.24, 0.42, 8), size, Vector3(0, 0.387, 0), Vector3(0.68, 0.19, 0.68))
		"fiber_optic_light_spray":
			shapes._cylinder(surface, size, Vector3(0, -0.339, 0), Vector3(0.51, 0.295, 0.52), 8)
			shapes._cylinder(surface, size, Vector3(0, -0.172, 0), Vector3(0.31, 0.133, 0.32), 8)
			for index in range(7):
				var spin := Basis(Vector3.UP, index * TAU / 7.0)
				var endpoint := Vector3(0.32, 0.358 + 0.030 * (index % 3), 0)
				shapes._append(surface, BoxMesh.new(), size, spin * endpoint * 0.5, Vector3(0.026, 0.66, 0.026), spin * Basis(Vector3.BACK, -0.548))
				shapes._append(surface, _round_mesh(6, 2), size, spin * endpoint, Vector3(0.067, 0.056, 0.067))
		"desktop_plasma_globe":
			shapes._cylinder(surface, size, Vector3(0, -0.404, 0), Vector3(0.87, 0.16, 0.87), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.299, 0), Vector3(0.26, 0.16, 0.26), 8)
			shapes._append(surface, _round_mesh(12, 6), size, Vector3(0, 0.087, 0), Vector3(0.97, 0.81, 0.97))
			shapes._box(surface, size, Vector3(0.272, -0.329, 0.307), Vector3(0.153, 0.06, 0.112))
		"hanging_mirror_disco_ball":
			var ball := _round_mesh(10, 5)
			shapes._append(surface, ball, size, Vector3(0, -0.031, 0), Vector3(0.95, 0.83, 0.95))
			for angle in [0.0, PI / 2, PI, PI * 1.5]:
				var spin := Basis(Vector3.UP, angle)
				shapes._box(surface, size, spin * Vector3(0.45, 0.02, 0), Vector3(0.069, 0.112, 0.126), angle)
			shapes._append(surface, _rim(0.25, 0.5), size, Vector3(0, 0.407, 0), Vector3(0.23, 0.22, 0.17), Basis(Vector3.RIGHT, PI / 2))
		"gobo_pattern_wheel":
			shapes._append(surface, _rim(0.42, 0.50), size, Vector3.ZERO, Vector3(0.99, 0.91, 0.99))
			shapes._ring(surface, size, Vector3.ZERO, Vector3(0.28, 0.64, 0.28))
			for index in range(5):
				var spin := Basis(Vector3.UP, index * TAU / 5.0)
				shapes._box(surface, size, spin * Vector3(0.26, 0, 0), Vector3(0.39, 0.48, 0.052), index * TAU / 5.0)
		"stage_gel_filter_frame":
			shapes._box(surface, size, Vector3(0, -0.093, -0.057), Vector3(0.81, 0.28, 0.72))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.435, -0.01, -0.057), Vector3(0.11, 0.71, 0.83))
				shapes._box(surface, size, Vector3(0, -0.01, -0.057 + side * 0.366), Vector3(0.82, 0.71, 0.10))
			shapes._ring(surface, size, Vector3(0, 0.01, 0.363), Vector3(0.31, 0.77, 0.27))
		"four_leaf_light_barn_doors":
			size *= 0.88
			shapes._append(surface, _rim(0.30, 0.50), size, Vector3(0, 0, -0.316), Vector3(0.63, 0.59, 0.61), Basis(Vector3.RIGHT, PI / 2))
			for index in range(4):
				var spin := Basis(Vector3.BACK, index * TAU / 4.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.365, 0, 0.062), Vector3(0.22, 0.46, 0.70), spin * Basis(Vector3.UP, 0.25))
		"studio_bounce_umbrella_model":
			var canopy := _cone(0.05, 0.5, 8)
			canopy.cap_bottom = false
			shapes._append(surface, canopy, size, Vector3(0, 0.182, 0), Vector3(0.98, 0.46, 0.98))
			shapes._cylinder(surface, size, Vector3(0, -0.036, 0), Vector3(0.066, 0.817, 0.067), 6)
			for index in range(4):
				var spin := Basis(Vector3.UP, index * TAU / 4.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.22, -0.098, 0), Vector3(0.48, 0.046, 0.037), spin * Basis(Vector3.BACK, 0.20))
		"hinged_photo_bounce_board":
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.212, 0.055, 0), Vector3(0.48, 0.81, 0.13), Basis(Vector3.UP, side * 0.64))
				shapes._box(surface, size, Vector3(side * 0.345, -0.413, 0), Vector3(0.21, 0.112, 0.84))
			shapes._cylinder(surface, size, Vector3(0, 0.055, 0.11), Vector3(0.081, 0.72, 0.106), 6)
		"rotary_wall_dimmer":
			shapes._box(surface, size, Vector3(0, 0, -0.287), Vector3(0.97, 0.97, 0.41))
			shapes._cylinder(surface, size, Vector3(0, -0.037, 0.111), Vector3(0.57, 0.55, 0.45), 10, false, true)
			shapes._box(surface, size, Vector3(0.076, 0.115, 0.384), Vector3(0.061, 0.18, 0.15), -0.41)
			shapes._box(surface, size, Vector3(0, 0.332, -0.036), Vector3(0.082, 0.042, 0.16))
		"dual_track_light_model":
			size *= 0.99
			shapes._box(surface, size, Vector3(0, 0.405, 0), Vector3(0.98, 0.16, 0.88))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.26, 0.232, 0), Vector3(0.10, 0.25, 0.33))
				shapes._append(surface, _cone(0.31, 0.50, 8), size, Vector3(side * 0.26, -0.062, 0), Vector3(0.33, 0.54, 0.91), Basis(Vector3.BACK, side * 0.32))
		"rolled_flexible_led_tape":
			size *= 0.94
			shapes._append(surface, _rim(0.17, 0.50), size, Vector3(-0.074, -0.248, 0), Vector3(0.82, 0.58, 0.96), Basis.IDENTITY)
			shapes._append(surface, _rim(0.21, 0.48), size, Vector3(-0.074, 0.154, 0), Vector3(0.77, 0.68, 0.91), Basis.IDENTITY)
			shapes._box(surface, size, Vector3(0.281, 0.076, 0.091), Vector3(0.30, 0.23, 0.16), 0.48)
			shapes._box(surface, size, Vector3(0.414, 0.082, -0.023), Vector3(0.159, 0.29, 0.19), 0.48)
		"loop_handle_chamberstick":
			size *= 0.92
			shapes._cylinder(surface, size, Vector3(-0.128, -0.412, 0), Vector3(0.72, 0.15, 0.96), 10)
			shapes._append(surface, _rim(0.29, 0.50), size, Vector3(0.319, -0.301, 0), Vector3(0.33, 0.22, 0.47), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(-0.128, -0.276, 0), Vector3(0.29, 0.26, 0.36), 8)
			shapes._cylinder(surface, size, Vector3(-0.128, 0.002, 0), Vector3(0.17, 0.51, 0.21), 8)
			shapes._cone(surface, size, Vector3(-0.128, 0.348, 0), Vector3(0.10, 0.22, 0.13))
		"neon_zigzag_wall_sign":
			shapes._box(surface, size, Vector3(0, 0, -0.293), Vector3(0.93, 0.97, 0.27))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.046, 0.227, 0.099), Vector3(0.105, 0.58, 0.44), Basis(Vector3.BACK, -0.66))
			shapes._box(surface, size, Vector3(0.006, -0.008, 0.099), Vector3(0.48, 0.097, 0.44))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.046, -0.227, 0.099), Vector3(0.105, 0.58, 0.44), Basis(Vector3.BACK, -0.66))
		"solar_path_light_spike":
			shapes._cone(surface, size, Vector3(0, -0.347, 0), Vector3(0.31, 0.27, 0.31), false, true)
			shapes._cylinder(surface, size, Vector3(0, -0.109, 0), Vector3(0.24, 0.29, 0.24), 6)
			shapes._cylinder(surface, size, Vector3(0, 0.128, 0), Vector3(0.76, 0.22, 0.76), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.311, 0), Vector3(0.97, 0.19, 0.97), 8)
			shapes._box(surface, size, Vector3(0, 0.434, 0), Vector3(0.65, 0.082, 0.65))
		"emergency_exit_luminaire":
			shapes._box(surface, size, Vector3(0, 0, -0.179), Vector3(0.98, 0.94, 0.61))
			shapes._box(surface, size, Vector3(0, 0, 0.165), Vector3(0.89, 0.84, 0.21))
			shapes._cylinder(surface, size, Vector3(0.107, 0.268, 0.324), Vector3(0.106, 0.179, 0.111), 8, false, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.062, 0.079, 0.321), Vector3(0.055, 0.26, 0.13), Basis(Vector3.BACK, -0.62))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.084, -0.09, 0.321), Vector3(0.055, 0.29, 0.13), Basis(Vector3.BACK, 0.71))
			shapes._append(surface, BoxMesh.new(), size, Vector3(-0.064, -0.129, 0.321), Vector3(0.055, 0.33, 0.13), Basis(Vector3.BACK, -0.72))
			shapes._box(surface, size, Vector3(0.139, 0.071, 0.321), Vector3(0.19, 0.067, 0.13))
			shapes._box(surface, size, Vector3(0.34, 0.0, 0.321), Vector3(0.054, 0.59, 0.13))
		_:
			return false
	return true


static func _cone(top: float, base: float, sides: int) -> CylinderMesh:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = top
	mesh.bottom_radius = base
	mesh.radial_segments = sides
	return mesh


static func _rim(inner: float, outer: float) -> TorusMesh:
	var mesh := TorusMesh.new()
	mesh.inner_radius = inner
	mesh.outer_radius = outer
	mesh.rings = 10
	mesh.ring_segments = 4
	return mesh


static func _round_mesh(sides := 8, rings := 4) -> SphereMesh:
	var mesh := SphereMesh.new()
	mesh.radial_segments = sides
	mesh.rings = rings
	return mesh
