extends RefCounted

const ITEMS := [
	{"type": "aquarium_fish_net", "name": "Сачок для аквариума", "size_m": Vector3(0.10, 0.045, 0.25), "mass_kg": 0.033},
	{"type": "aquarium_hang_on_filter", "name": "Навесной аквариумный фильтр с водопадом", "size_m": Vector3(0.135, 0.175, 0.114), "mass_kg": 0.31},
	{"type": "aquarium_submersible_heater", "name": "Погружной нагреватель на присосках", "size_m": Vector3(0.060, 0.21, 0.040), "mass_kg": 0.12},
	{"type": "aquarium_air_pump", "name": "Аквариумный компрессор с двумя штуцерами", "size_m": Vector3(0.108, 0.059, 0.087), "mass_kg": 0.23},
	{"type": "aquarium_diffuser_bar", "name": "Трубка-распылитель для аэрации", "size_m": Vector3(0.176, 0.029, 0.037), "mass_kg": 0.051},
	{"type": "magnetic_aquarium_cleaner", "name": "Магнитный стеклоочиститель для аквариума", "size_m": Vector3(0.078, 0.058, 0.065), "mass_kg": 0.093},
	{"type": "ceramic_shrimp_tubes", "name": "Керамические укрытия для креветок", "size_m": Vector3(0.12, 0.071, 0.096), "mass_kg": 0.19},
	{"type": "rock_arch_aquarium_ornament", "name": "Каменная арка для аквариума", "size_m": Vector3(0.16, 0.124, 0.071), "mass_kg": 0.27},
	{"type": "forked_aquarium_driftwood", "name": "Разветвлённая аквариумная коряга", "size_m": Vector3(0.19, 0.143, 0.109), "mass_kg": 0.095},
	{"type": "aquarium_ribbon_plant", "name": "Ленточная аквариумная трава на грузике", "size_m": Vector3(0.096, 0.173, 0.067), "mass_kg": 0.058},
	{"type": "aquarium_co2_drop_checker", "name": "Каплевидный индикатор углекислого газа", "size_m": Vector3(0.065, 0.065, 0.041), "mass_kg": 0.031},
	{"type": "floating_feeding_ring", "name": "Плавающее кольцо для корма", "size_m": Vector3(0.11, 0.025, 0.118), "mass_kg": 0.029},
	{"type": "aquarium_gravel_siphon", "name": "Аквариумный сифон с грушей", "size_m": Vector3(0.073, 0.25, 0.071), "mass_kg": 0.13},
	{"type": "aquarium_hatching_cone", "name": "Глиняный конус для нереста", "size_m": Vector3(0.108, 0.168, 0.108), "mass_kg": 0.18},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"aquarium_fish_net":
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.422, 0.18, 0.211), Vector3(0.10, 0.11, 0.53))
				shapes._box(surface, size, Vector3(0, 0.18, 0.211 + side * 0.255), Vector3(0.83, 0.11, 0.057))
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.307, -0.085, 0.211), Vector3(0.047, 0.58, 0.48), Basis(Vector3.BACK, side * -0.41))
			shapes._box(surface, size, Vector3(0, -0.348, 0.211), Vector3(0.39, 0.051, 0.31))
			shapes._cylinder(surface, size, Vector3(0, 0.18, -0.25), Vector3(0.11, 0.14, 0.49), 6, false, true)
		"aquarium_hang_on_filter":
			shapes._box(surface, size, Vector3(0, 0.02, -0.155), Vector3(0.83, 0.77, 0.66))
			shapes._box(surface, size, Vector3(0, 0.416, -0.15), Vector3(0.93, 0.11, 0.67))
			shapes._box(surface, size, Vector3(0.18, 0.26, 0.26), Vector3(0.47, 0.10, 0.47))
			shapes._box(surface, size, Vector3(0.401, 0.32, 0.24), Vector3(0.09, 0.135, 0.47))
			shapes._cylinder(surface, size, Vector3(-0.25, -0.088, 0.31), Vector3(0.12, 0.71, 0.15), 6)
			shapes._cylinder(surface, size, Vector3(-0.25, -0.389, 0.31), Vector3(0.18, 0.20, 0.26), 8)
		"aquarium_submersible_heater":
			shapes._cylinder(surface, size, Vector3(0, -0.09, 0.06), Vector3(0.34, 0.74, 0.56), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.326, 0.06), Vector3(0.43, 0.14, 0.68), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.439, 0.06), Vector3(0.24, 0.11, 0.37), 6)
			for height in [-0.29, 0.10]:
				shapes._cylinder(surface, size, Vector3(0, height, -0.23), Vector3(0.77, 0.15, 0.19), 8, false, true)
				shapes._box(surface, size, Vector3(0, height, -0.125), Vector3(0.24, 0.08, 0.19))
		"aquarium_air_pump":
			shapes._box(surface, size, Vector3(0, -0.076, -0.062), Vector3(0.95, 0.63, 0.74))
			shapes._cylinder(surface, size, Vector3(-0.13, 0.274, -0.10), Vector3(0.60, 0.32, 0.59), 8)
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.25, -0.07, 0.378), Vector3(0.13, 0.20, 0.21), 6, false, true)
				shapes._box(surface, size, Vector3(side * 0.31, -0.39, -0.10), Vector3(0.16, 0.13, 0.52))
		"aquarium_diffuser_bar":
			shapes._cylinder(surface, size, Vector3(-0.06, 0.10, 0), Vector3(0.85, 0.65, 0.72), 8, true)
			shapes._cylinder(surface, size, Vector3(0.40, 0.10, 0), Vector3(0.18, 0.28, 0.29), 6, true)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.26 - 0.06, -0.29, 0), Vector3(0.087, 0.29, 0.94))
		"magnetic_aquarium_cleaner":
			shapes._box(surface, size, Vector3(0, -0.27, 0), Vector3(0.96, 0.32, 0.93))
			shapes._box(surface, size, Vector3(0, -0.032, 0), Vector3(0.92, 0.13, 0.89))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.285, 0.15, 0), Vector3(0.15, 0.29, 0.45))
			shapes._box(surface, size, Vector3(0, 0.358, 0), Vector3(0.71, 0.17, 0.49))
		"ceramic_shrimp_tubes":
			var tube := CylinderMesh.new()
			tube.radial_segments = 8
			tube.height = 1.0
			tube.top_radius = 0.5
			tube.bottom_radius = 0.5
			tube.cap_top = false
			tube.cap_bottom = false
			for position in [Vector3(-0.245, -0.23, 0), Vector3(0.245, -0.23, 0), Vector3(0, 0.214, 0)]:
				shapes._append(surface, tube, size, position, Vector3(0.46, 0.88, 0.51), Basis(Vector3.RIGHT, PI / 2))
		"rock_arch_aquarium_ornament":
			var rock := SphereMesh.new()
			rock.radial_segments = 5
			rock.rings = 2
			for side in [-1, 1]:
				shapes._append(surface, rock, size, Vector3(side * 0.338, -0.275, 0.02), Vector3(0.29, 0.44, 0.88), Basis(Vector3.BACK, side * 0.20))
				shapes._append(surface, rock, size, Vector3(side * 0.278, 0.063, -0.015), Vector3(0.32, 0.48, 0.82), Basis(Vector3.BACK, side * 0.40))
			shapes._append(surface, rock, size, Vector3(0, 0.299, 0.025), Vector3(0.62, 0.36, 0.90), Basis(Vector3.UP, 0.18))
		"forked_aquarium_driftwood":
			var branch := CylinderMesh.new()
			branch.height = 1.0
			branch.top_radius = 0.24
			branch.bottom_radius = 0.5
			branch.radial_segments = 6
			shapes._append(surface, branch, size, Vector3(-0.112, -0.10, -0.03), Vector3(0.31, 0.73, 0.53), Basis(Vector3.BACK, -0.98))
			shapes._append(surface, branch, size, Vector3(0.216, 0.022, -0.06), Vector3(0.26, 0.56, 0.48), Basis(Vector3.BACK, -1.17))
			shapes._append(surface, branch, size, Vector3(0.019, 0.153, 0.08), Vector3(0.22, 0.59, 0.44), Basis(Vector3.RIGHT, 0.58))
			shapes._append(surface, branch, size, Vector3(-0.19, 0.098, -0.16), Vector3(0.21, 0.59, 0.49), Basis(Vector3(0.57, 0, 0.82).normalized(), 0.6))
		"aquarium_ribbon_plant":
			shapes._cylinder(surface, size, Vector3(0, -0.419, 0), Vector3(0.94, 0.14, 0.92), 8)
			for index in range(5):
				var spin := Basis(Vector3.UP, index * TAU / 5.0)
				var lean := 0.23 + index * 0.05
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.155, -0.12, 0), Vector3(0.12, 0.56, 0.065), spin * Basis(Vector3.BACK, -lean))
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.270, 0.226 - index * 0.021, 0), Vector3(0.095, 0.29, 0.054), spin * Basis(Vector3.BACK, -lean - 0.25))
		"aquarium_co2_drop_checker":
			var bulb := SphereMesh.new()
			bulb.radial_segments = 8
			bulb.rings = 4
			shapes._append(surface, bulb, size, Vector3(0.14, 0.14, 0.045), Vector3(0.61, 0.68, 0.79))
			shapes._cylinder(surface, size, Vector3(0.16, -0.181, 0.045), Vector3(0.21, 0.23, 0.29), 8)
			shapes._cylinder(surface, size, Vector3(-0.042, -0.30, 0.045), Vector3(0.55, 0.21, 0.28), 8, true)
			shapes._cylinder(surface, size, Vector3(-0.29, -0.198, 0.045), Vector3(0.21, 0.24, 0.28), 8)
			shapes._cylinder(surface, size, Vector3(-0.31, 0.043, -0.25), Vector3(0.36, 0.48, 0.14), 8, false, true)
		"floating_feeding_ring":
			shapes._ring(surface, size, Vector3(0, 0, -0.10), Vector3(0.95, 0.91, 0.77))
			shapes._box(surface, size, Vector3(0, -0.035, 0.302), Vector3(0.15, 0.68, 0.13))
			shapes._cylinder(surface, size, Vector3(0, -0.11, 0.405), Vector3(0.69, 0.76, 0.18), 8)
		"aquarium_gravel_siphon":
			var nozzle := CylinderMesh.new()
			nozzle.height = 1.0
			nozzle.top_radius = 0.31
			nozzle.bottom_radius = 0.5
			nozzle.radial_segments = 8
			nozzle.cap_bottom = false
			shapes._append(surface, nozzle, size, Vector3(0, -0.30, 0), Vector3(0.98, 0.36, 0.98))
			shapes._cylinder(surface, size, Vector3(0, -0.004, 0), Vector3(0.22, 0.27, 0.22), 6)
			var bulb := SphereMesh.new()
			bulb.radial_segments = 8
			bulb.rings = 4
			shapes._append(surface, bulb, size, Vector3(0, 0.25, 0), Vector3(0.72, 0.31, 0.73))
			shapes._cylinder(surface, size, Vector3(0, 0.43, 0), Vector3(0.21, 0.12, 0.21), 6)
		"aquarium_hatching_cone":
			var cone := CylinderMesh.new()
			cone.height = 1.0
			cone.top_radius = 0.15
			cone.bottom_radius = 0.5
			cone.radial_segments = 10
			shapes._append(surface, cone, size, Vector3(0, 0.015, 0), Vector3(0.72, 0.90, 0.72))
			shapes._cylinder(surface, size, Vector3(0, -0.424, 0), Vector3(0.96, 0.13, 0.96), 10)
			shapes._ring(surface, size, Vector3(0, 0.427, 0), Vector3(0.25, 0.43, 0.25))
		_:
			return false
	return true
