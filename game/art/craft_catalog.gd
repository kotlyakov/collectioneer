extends RefCounted

const ITEMS := [
	{"type": "weaving_loom", "name": "Ручной ткацкий станок", "size_m": Vector3(0.23, 0.18, 0.07), "mass_kg": 0.19},
	{"type": "drop_spindle", "name": "Веретено с пряслицем", "size_m": Vector3(0.078, 0.22, 0.077), "mass_kg": 0.047},
	{"type": "tomato_pincushion", "name": "Игольница-помидор", "size_m": Vector3(0.08, 0.072, 0.077), "mass_kg": 0.029},
	{"type": "embroidery_hoop", "name": "Пяльцы с винтовым зажимом", "size_m": Vector3(0.15, 0.16, 0.026), "mass_kg": 0.043},
	{"type": "seam_ripper", "name": "Распарыватель швов", "size_m": Vector3(0.033, 0.13, 0.024), "mass_kg": 0.023},
	{"type": "knitting_needle_gauge", "name": "Калибр вязальных спиц", "size_m": Vector3(0.085, 0.12, 0.016), "mass_kg": 0.021},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	var sphere := SphereMesh.new()
	sphere.radial_segments = 8
	sphere.rings = 4
	match type:
		"weaving_loom":
			shapes._box(surface, size, Vector3(-0.43, 0, 0), Vector3(0.14, 1, 0.62))
			shapes._box(surface, size, Vector3(0.43, 0, 0), Vector3(0.14, 1, 0.62))
			shapes._box(surface, size, Vector3(0, -0.41, 0), Vector3(0.95, 0.18, 0.67))
			shapes._box(surface, size, Vector3(0, 0.39, 0), Vector3(0.95, 0.19, 0.61))
			for x in [-0.27, -0.16, -0.05, 0.06, 0.17, 0.28]:
				shapes._box(surface, size, Vector3(x, 0, 0), Vector3(0.025, 0.75, 0.19))
			shapes._box(surface, size, Vector3(0, -0.17, 0.23), Vector3(0.72, 0.19, 0.24))
		"drop_spindle":
			shapes._cylinder(surface, size, Vector3(0, -0.03, 0), Vector3(0.16, 0.84, 0.16), 6)
			shapes._cylinder(surface, size, Vector3(0, -0.29, 0), Vector3(1, 0.13, 1), 10)
			shapes._cone(surface, size, Vector3(0, 0.45, 0), Vector3(0.16, 0.1, 0.16))
			shapes._cylinder(surface, size, Vector3(0, 0.35, 0), Vector3(0.31, 0.1, 0.31), 8)
		"tomato_pincushion":
			shapes._append(surface, sphere, size, Vector3(0, -0.11, 0), Vector3(0.96, 0.64, 1))
			shapes._cone(surface, size, Vector3(0, 0.25, 0), Vector3(0.57, 0.15, 0.57))
			shapes._cylinder(surface, size, Vector3(0, 0.32, 0), Vector3(0.14, 0.28, 0.14), 5)
			shapes._cylinder(surface, size, Vector3(-0.22, 0.25, 0.19), Vector3(0.03, 0.38, 0.03), 5)
			shapes._append(surface, sphere, size, Vector3(-0.22, 0.46, 0.19), Vector3(0.13, 0.08, 0.13))
		"embroidery_hoop":
			_upright_ring(surface, size, shapes, Vector3(0, -0.055, 0), Vector3(1, 0.78, 0.62))
			shapes._box(surface, size, Vector3(-0.1, 0.42, 0), Vector3(0.1, 0.16, 0.7))
			shapes._box(surface, size, Vector3(0.1, 0.42, 0), Vector3(0.1, 0.16, 0.7))
			shapes._cylinder(surface, size, Vector3(0, 0.45, 0), Vector3(0.32, 0.08, 0.51), 6, true)
		"seam_ripper":
			shapes._cylinder(surface, size, Vector3(0, -0.24, 0), Vector3(0.89, 0.49, 0.93), 8)
			shapes._cone(surface, size, Vector3(0, 0.06, 0), Vector3(0.89, 0.12, 0.93))
			shapes._box(surface, size, Vector3(0, 0.19, 0), Vector3(0.27, 0.2, 0.33))
			shapes._box(surface, size, Vector3(-0.15, 0.33, 0), Vector3(0.17, 0.34, 0.23))
			shapes._box(surface, size, Vector3(0.17, 0.27, 0), Vector3(0.18, 0.22, 0.23))
			shapes._append(surface, sphere, size, Vector3(0.18, 0.39, 0), Vector3(0.23, 0.12, 0.34))
		"knitting_needle_gauge":
			shapes._box(surface, size, Vector3(-0.44, 0, 0), Vector3(0.12, 1, 1))
			shapes._box(surface, size, Vector3(0.44, 0, 0), Vector3(0.12, 1, 1))
			shapes._box(surface, size, Vector3(0, 0.44, 0), Vector3(0.8, 0.12, 1))
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.8, 0.12, 1))
			_upright_ring(surface, size, shapes, Vector3(-0.21, 0.19, 0), Vector3(0.34, 0.26, 0.88))
			_upright_ring(surface, size, shapes, Vector3(0.17, 0.14, 0), Vector3(0.4, 0.31, 0.89))
			_upright_ring(surface, size, shapes, Vector3(0, -0.22, 0), Vector3(0.55, 0.34, 0.92))
		_:
			return false
	return true


static func _upright_ring(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3, scale: Vector3) -> void:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.32
	mesh.outer_radius = 0.5
	mesh.rings = 12
	mesh.ring_segments = 5
	shapes._append(surface, mesh, size, center, Vector3(scale.x, scale.z, scale.y), Basis(Vector3.RIGHT, PI / 2))
