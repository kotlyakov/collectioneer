extends RefCounted

const ITEMS := [
	{"type": "weather_vane", "name": "Флюгер со стрелкой", "size_m": Vector3(0.23, 0.21, 0.08), "mass_kg": 0.12},
	{"type": "floating_hydrometer", "name": "Поплавковый ареометр", "size_m": Vector3(0.038, 0.19, 0.038), "mass_kg": 0.06},
	{"type": "sextant", "name": "Модель секстанта", "size_m": Vector3(0.16, 0.13, 0.06), "mass_kg": 0.11},
	{"type": "hand_anemometer", "name": "Ручной анемометр с крыльчаткой", "size_m": Vector3(0.075, 0.155, 0.042), "mass_kg": 0.095},
	{"type": "insect_viewer", "name": "Баночка для наблюдения за насекомыми", "size_m": Vector3(0.082, 0.094, 0.084), "mass_kg": 0.055},
	{"type": "tripod_survey_prism", "name": "Модель геодезической призмы на треноге", "size_m": Vector3(0.16, 0.20, 0.14), "mass_kg": 0.098},
	{"type": "sun_dial", "name": "Настольные солнечные часы", "size_m": Vector3(0.145, 0.073, 0.145), "mass_kg": 0.17},
	{"type": "cloud_mirror", "name": "Зеркало для наблюдения за облаками", "size_m": Vector3(0.14, 0.033, 0.20), "mass_kg": 0.13},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"weather_vane":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.63, 0.22, 0.93))
			shapes._cylinder(surface, size, Vector3(0, -0.06, 0), Vector3(0.09, 0.72, 0.24), 8)
			shapes._box(surface, size, Vector3(0, 0.32, 0), Vector3(0.69, 0.07, 0.29))
			shapes._cylinder(surface, size, Vector3(0.34, 0.32, 0), Vector3(0.32, 0.24, 0.63), 8)
			shapes._box(surface, size, Vector3(-0.37, 0.32, 0), Vector3(0.26, 0.31, 0.15))
		"floating_hydrometer":
			shapes._cylinder(surface, size, Vector3(0, -0.25, 0), Vector3(0.94, 0.36, 0.94), 8)
			shapes._cone(surface, size, Vector3(0, -0.46, 0), Vector3(0.94, 0.08, 0.94), false, true)
			shapes._cone(surface, size, Vector3(0, 0, 0), Vector3(0.94, 0.14, 0.94))
			shapes._cylinder(surface, size, Vector3(0, 0.26, 0), Vector3(0.27, 0.48, 0.27), 8)
			shapes._box(surface, size, Vector3(0, 0.28, 0.13), Vector3(0.13, 0.37, 0.07))
		"sextant":
			shapes._box(surface, size, Vector3(-0.19, -0.32, 0), Vector3(0.62, 0.21, 0.68))
			shapes._box(surface, size, Vector3(0.2, -0.19, 0), Vector3(0.58, 0.18, 0.55))
			shapes._box(surface, size, Vector3(0.42, 0.06, 0), Vector3(0.16, 0.55, 0.49))
			shapes._box(surface, size, Vector3(-0.31, -0.08, 0), Vector3(0.17, 0.65, 0.38))
			shapes._cylinder(surface, size, Vector3(0, 0.38, 0), Vector3(0.68, 0.19, 0.76), 8, true)
			shapes._box(surface, size, Vector3(-0.04, 0.14, 0), Vector3(0.13, 0.45, 0.39))
		"hand_anemometer":
			shapes._box(surface, size, Vector3(0, -0.265, 0), Vector3(0.77, 0.47, 0.86))
			shapes._box(surface, size, Vector3(0, -0.21, 0.43), Vector3(0.41, 0.16, 0.13))
			shapes._cylinder(surface, size, Vector3(0, 0.22, 0), Vector3(0.97, 0.55, 0.38), 8)
			shapes._box(surface, size, Vector3(0, 0.23, 0.27), Vector3(0.12, 0.49, 0.39))
			shapes._box(surface, size, Vector3(0, 0.23, 0.27), Vector3(0.66, 0.08, 0.39))
		"insect_viewer":
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.85, 0.74, 0.85), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.31, 0), Vector3(1, 0.23, 1), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.43, 0), Vector3(0.63, 0.14, 0.63), 8)
			shapes._box(surface, size, Vector3(0.43, 0.01, 0), Vector3(0.14, 0.27, 0.54))
		"tripod_survey_prism":
			shapes._box(surface, size, Vector3(-0.35, -0.3, 0), Vector3(0.18, 0.4, 0.18))
			shapes._box(surface, size, Vector3(0.35, -0.3, 0), Vector3(0.18, 0.4, 0.18))
			shapes._box(surface, size, Vector3(0, -0.3, 0.39), Vector3(0.18, 0.4, 0.19))
			shapes._box(surface, size, Vector3(0, -0.04, 0.08), Vector3(0.83, 0.13, 0.63))
			shapes._box(surface, size, Vector3(0, 0.11, 0), Vector3(0.15, 0.23, 0.22))
			shapes._box(surface, size, Vector3(0, 0.34, 0), Vector3(0.61, 0.32, 0.49))
			shapes._cylinder(surface, size, Vector3(0, 0.34, 0.29), Vector3(0.41, 0.24, 0.33), 8)
		"sun_dial":
			shapes._cylinder(surface, size, Vector3(0, -0.36, 0), Vector3(1, 0.28, 1), 8)
			shapes._box(surface, size, Vector3(0, -0.14, 0), Vector3(0.07, 0.17, 0.64))
			shapes._box(surface, size, Vector3(0, 0.018, -0.13), Vector3(0.07, 0.16, 0.42))
			shapes._box(surface, size, Vector3(0, 0.18, -0.21), Vector3(0.07, 0.16, 0.25))
			shapes._box(surface, size, Vector3(0, 0.34, -0.27), Vector3(0.07, 0.16, 0.13))
		"cloud_mirror":
			shapes._box(surface, size, Vector3(0, -0.13, 0), Vector3(0.98, 0.51, 1))
			shapes._cylinder(surface, size, Vector3(0, 0.18, -0.02), Vector3(0.85, 0.22, 0.74), 8)
			shapes._box(surface, size, Vector3(0, 0.31, 0), Vector3(0.04, 0.11, 0.73))
			shapes._box(surface, size, Vector3(0, 0.31, 0), Vector3(0.79, 0.11, 0.03))
		_:
			return false
	return true
