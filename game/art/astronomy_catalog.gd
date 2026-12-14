extends RefCounted

const ITEMS := [
	{"type": "amateur_refractor", "name": "Телескоп-рефрактор на треноге", "size_m": Vector3(0.27, 0.26, 0.19), "mass_kg": 0.35},
	{"type": "armillary_model", "name": "Модель армиллярной сферы", "size_m": Vector3(0.16, 0.21, 0.16), "mass_kg": 0.19},
	{"type": "desktop_orrery", "name": "Настольная модель орбит планет", "size_m": Vector3(0.23, 0.11, 0.19), "mass_kg": 0.28},
	{"type": "rotating_planisphere", "name": "Вращающаяся карта звёздного неба", "size_m": Vector3(0.18, 0.017, 0.18), "mass_kg": 0.06},
	{"type": "meteorite_fragment_model", "name": "Слепок осколка метеорита", "size_m": Vector3(0.091, 0.070, 0.079), "mass_kg": 0.17},
	{"type": "desk_spectroscope", "name": "Настольный спектроскоп", "size_m": Vector3(0.18, 0.115, 0.09), "mass_kg": 0.19},
	{"type": "lunar_lander_model", "name": "Модель лунного посадочного модуля", "size_m": Vector3(0.17, 0.13, 0.17), "mass_kg": 0.14},
	{"type": "panel_satellite_model", "name": "Модель спутника с солнечными панелями", "size_m": Vector3(0.23, 0.094, 0.096), "mass_kg": 0.11},
	{"type": "lunar_crater_relief", "name": "Рельефная плитка с лунным кратером", "size_m": Vector3(0.145, 0.036, 0.135), "mass_kg": 0.15},
	{"type": "telescope_star_diagonal", "name": "Зеркальный угольник телескопа", "size_m": Vector3(0.074, 0.069, 0.055), "mass_kg": 0.09},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"amateur_refractor":
			shapes._cylinder(surface, size, Vector3(0, 0.27, 0), Vector3(0.72, 0.17, 0.18), 8, true)
			shapes._cylinder(surface, size, Vector3(0.34, 0.27, 0), Vector3(0.19, 0.28, 0.28), 10, true)
			shapes._cylinder(surface, size, Vector3(-0.41, 0.27, 0), Vector3(0.12, 0.09, 0.09), 8, true)
			shapes._cylinder(surface, size, Vector3(0, 0.11, 0), Vector3(0.19, 0.22, 0.22), 6)
			for index in range(3):
				var spin := Basis(Vector3.UP, TAU * index / 3.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.22, -0.17, 0), Vector3(0.065, 0.63, 0.068), spin * Basis(Vector3.BACK, 0.57))
		"armillary_model":
			shapes._cylinder(surface, size, Vector3(0, -0.42, 0), Vector3(0.62, 0.13, 0.62), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.25, 0), Vector3(0.20, 0.25, 0.20), 8)
			_orbit(surface, size, shapes, Vector3(0, 0.08, 0), Vector3(0.91, 0.12, 0.86), Basis.IDENTITY)
			_orbit(surface, size, shapes, Vector3(0, 0.08, 0), Vector3(0.90, 0.13, 0.78), Basis(Vector3.RIGHT, PI / 2))
			_orbit(surface, size, shapes, Vector3(0, 0.08, 0), Vector3(0.82, 0.12, 0.69), Basis(Vector3.BACK, PI / 3))
			shapes._append(surface, _sphere(), size, Vector3(0, 0.08, 0), Vector3(0.29, 0.24, 0.29))
		"desktop_orrery":
			shapes._cylinder(surface, size, Vector3(0, -0.39, 0), Vector3(0.96, 0.20, 0.94), 12)
			shapes._cylinder(surface, size, Vector3(0, -0.1, 0), Vector3(0.095, 0.41, 0.095), 6)
			shapes._append(surface, _sphere(), size, Vector3(0, 0.25, 0), Vector3(0.23, 0.47, 0.27))
			var positions := [Vector3(0.29, 0.03, 0), Vector3(-0.15, 0.09, 0.28), Vector3(-0.30, 0.16, -0.20)]
			for index in range(positions.size()):
				var planet: Vector3 = positions[index]
				var horizontal := Vector3(planet.x, 0, planet.z)
				shapes._box(surface, size, Vector3(horizontal.x * 0.5, planet.y - 0.12, horizontal.z * 0.5), Vector3(horizontal.length(), 0.05, 0.035), -atan2(horizontal.z, horizontal.x))
				shapes._append(surface, _sphere(), size, planet, Vector3(0.09, 0.15, 0.10) * (1.0 + index * 0.15))
		"rotating_planisphere":
			shapes._cylinder(surface, size, Vector3(0, -0.32, 0), Vector3(0.99, 0.30, 0.99), 16)
			shapes._cylinder(surface, size, Vector3(0, 0.05, 0), Vector3(0.88, 0.35, 0.88), 16)
			_orbit(surface, size, shapes, Vector3(0.03, 0.26, 0.03), Vector3(0.79, 0.42, 0.61), Basis(Vector3.UP, -0.5))
			shapes._box(surface, size, Vector3(0.36, 0.22, -0.32), Vector3(0.13, 0.23, 0.13), -0.5)
		"meteorite_fragment_model":
			var stone := _sphere()
			stone.radial_segments = 5
			stone.rings = 2
			shapes._append(surface, stone, size, Vector3(-0.06, 0, -0.02), Vector3(0.70, 0.81, 0.83), Basis(Vector3(1, 1, 0).normalized(), 0.72))
			shapes._append(surface, stone, size, Vector3(0.21, 0.14, 0.11), Vector3(0.47, 0.49, 0.61), Basis(Vector3(0, 1, 1).normalized(), 0.56))
			shapes._append(surface, stone, size, Vector3(-0.29, -0.12, 0.11), Vector3(0.32, 0.40, 0.59))
		"desk_spectroscope":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.94, 0.19, 0.90))
			shapes._cylinder(surface, size, Vector3(0, -0.14, 0), Vector3(0.17, 0.40, 0.21), 8)
			shapes._box(surface, size, Vector3(0, 0.12, 0), Vector3(0.34, 0.43, 0.42), 0.34)
			shapes._cylinder(surface, size, Vector3(-0.31, 0.11, 0), Vector3(0.31, 0.22, 0.29), 8, true)
			shapes._cylinder(surface, size, Vector3(0.29, 0.13, 0), Vector3(0.38, 0.29, 0.34), 8, true)
			shapes._box(surface, size, Vector3(-0.48, 0.11, 0), Vector3(0.04, 0.062, 0.17))
			shapes._cylinder(surface, size, Vector3(0, 0.39, 0), Vector3(0.23, 0.17, 0.28), 8)
		"lunar_lander_model":
			shapes._cylinder(surface, size, Vector3(0, -0.02, 0), Vector3(0.54, 0.36, 0.54), 8)
			shapes._box(surface, size, Vector3(0, 0.26, 0), Vector3(0.37, 0.26, 0.37))
			shapes._box(surface, size, Vector3(0.10, 0.08, 0.23), Vector3(0.12, 0.38, 0.06))
			for index in range(4):
				var spin := Basis(Vector3.UP, TAU * index / 4.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.31, -0.22, 0), Vector3(0.076, 0.42, 0.071), spin * Basis(Vector3.BACK, 0.59))
				shapes._cylinder(surface, size, spin * Vector3(0.42, -0.43, 0), Vector3(0.15, 0.11, 0.15), 6)
		"panel_satellite_model":
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(0.25, 0.58, 0.58), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.34, 0), Vector3(0.19, 0.18, 0.58), 8)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.18, 0.01, 0), Vector3(0.16, 0.08, 0.13))
				shapes._box(surface, size, Vector3(side * 0.34, 0.01, 0), Vector3(0.31, 0.07, 0.85))
				for ridge in [-0.28, 0.0, 0.28]:
					shapes._box(surface, size, Vector3(side * 0.34, 0.06, ridge), Vector3(0.31, 0.046, 0.028))
		"lunar_crater_relief":
			shapes._box(surface, size, Vector3(0, -0.36, 0), Vector3(0.98, 0.26, 0.98))
			_orbit(surface, size, shapes, Vector3(-0.10, 0.04, 0.02), Vector3(0.64, 0.85, 0.65), Basis.IDENTITY)
			_orbit(surface, size, shapes, Vector3(0.32, -0.10, -0.25), Vector3(0.25, 0.52, 0.25), Basis.IDENTITY)
			_orbit(surface, size, shapes, Vector3(0.29, -0.14, 0.27), Vector3(0.24, 0.46, 0.21), Basis.IDENTITY)
		"telescope_star_diagonal":
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.05, -0.12, 0), Vector3(0.49, 0.52, 0.83), Basis(Vector3.BACK, PI / 4))
			shapes._cylinder(surface, size, Vector3(-0.29, -0.12, 0), Vector3(0.41, 0.51, 0.61), 10, true)
			shapes._cylinder(surface, size, Vector3(0.06, 0.31, 0), Vector3(0.40, 0.32, 0.57), 10)
			shapes._box(surface, size, Vector3(0.35, 0.26, 0), Vector3(0.21, 0.11, 0.15))
		_:
			return false
	return true


static func _sphere() -> SphereMesh:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 4
	return mesh


static func _orbit(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3, rotation: Basis) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.38
	mesh.outer_radius = 0.5
	mesh.rings = 10
	mesh.ring_segments = 4
	shapes._append(surface, mesh, size, center, scale, rotation)
