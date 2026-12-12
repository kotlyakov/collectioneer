extends RefCounted

const WINDSOCK_CENTER := Vector3(0.042, 0.17, 0)
const WINDSOCK_ANGLE := -1.79
const WINDSOCK_STRIPES := [Vector2(-0.23, -0.10), Vector2(0.10, 0.24)]

const ITEMS := [
	{"type": "aneroid_wall_barometer", "name": "Круглый барометр-анероид", "size_m": Vector3(0.127, 0.121, 0.035), "mass_kg": 0.18},
	{"type": "wet_dry_psychrometer", "name": "Психрометр с двумя термометрами", "size_m": Vector3(0.081, 0.185, 0.045), "mass_kg": 0.12},
	{"type": "weather_windsock_model", "name": "Миниатюра полосатого ветроуказателя", "size_m": Vector3(0.183, 0.173, 0.091), "mass_kg": 0.087},
	{"type": "stevenson_screen_model", "name": "Миниатюра жалюзийной метеобудки", "size_m": Vector3(0.141, 0.174, 0.115), "mass_kg": 0.14},
	{"type": "balloon_radiosonde_model", "name": "Метеозонд под аэростатом", "size_m": Vector3(0.106, 0.232, 0.097), "mass_kg": 0.10},
	{"type": "weather_radar_radome_model", "name": "Модель метеорадара под сферическим обтекателем", "size_m": Vector3(0.129, 0.181, 0.127), "mass_kg": 0.20},
	{"type": "fog_visibility_sensor_model", "name": "Модель датчика видимости в тумане", "size_m": Vector3(0.167, 0.138, 0.085), "mass_kg": 0.084},
	{"type": "laser_ceilometer_model", "name": "Миниатюра лазерного облакомера", "size_m": Vector3(0.109, 0.173, 0.097), "mass_kg": 0.12},
	{"type": "dome_pyranometer", "name": "Пиранометр с защитным куполом", "size_m": Vector3(0.088, 0.058, 0.087), "mass_kg": 0.092},
	{"type": "graduated_snow_stake", "name": "Снегомерная рейка на опоре", "size_m": Vector3(0.071, 0.23, 0.063), "mass_kg": 0.088},
	{"type": "snow_core_sampler", "name": "Снегомерная трубка с режущим кольцом", "size_m": Vector3(0.079, 0.235, 0.060), "mass_kg": 0.14},
	{"type": "branched_snow_crystal_model", "name": "Модель шестилучевого снежного кристалла", "size_m": Vector3(0.119, 0.023, 0.127), "mass_kg": 0.040},
	{"type": "layered_hailstone_section", "name": "Учебный разрез слоистой градины", "size_m": Vector3(0.077, 0.070, 0.049), "mass_kg": 0.061},
	{"type": "icing_wire_collector_model", "name": "Макет гололёдного станка с проводами", "size_m": Vector3(0.155, 0.143, 0.082), "mass_kg": 0.093},
	{"type": "tornado_funnel_model", "name": "Модель воронки смерча", "size_m": Vector3(0.112, 0.159, 0.104), "mass_kg": 0.082},
	{"type": "anvil_cumulonimbus_model", "name": "Модель грозового облака с наковальней", "size_m": Vector3(0.151, 0.143, 0.085), "mass_kg": 0.067},
	{"type": "cold_front_cross_section", "name": "Рельефная схема холодного фронта", "size_m": Vector3(0.181, 0.096, 0.087), "mass_kg": 0.10},
	{"type": "mountain_rain_shadow_model", "name": "Рельефная модель дождевой тени гор", "size_m": Vector3(0.173, 0.108, 0.142), "mass_kg": 0.15},
	{"type": "hail_impact_pad", "name": "Пластина для фиксации ударов града", "size_m": Vector3(0.142, 0.048, 0.14), "mass_kg": 0.15},
	{"type": "atmospheric_field_mill_model", "name": "Модель ротора для измерения атмосферного электричества", "size_m": Vector3(0.094, 0.13, 0.092), "mass_kg": 0.11},
	{"type": "standard_evaporation_pan", "name": "Испарительный бассейн на решётке", "size_m": Vector3(0.149, 0.061, 0.142), "mass_kg": 0.13},
	{"type": "glass_sphere_sunshine_recorder", "name": "Шаровой гелиограф с дугой для ленты", "size_m": Vector3(0.126, 0.126, 0.107), "mass_kg": 0.19},
]


static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"aneroid_wall_barometer":
			shapes._cylinder(surface, size, Vector3(0, -0.02, -0.11), Vector3(0.95, 0.92, 0.71), 12, false, true)
			shapes._append(surface, _rim(), size, Vector3(0, -0.02, 0.291), Vector3(0.91, 0.69, 0.87), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(0, -0.02, 0.275), Vector3(0.67, 0.64, 0.08), 12, false, true)
			shapes._append(surface, BoxMesh.new(), size, Vector3(0.091, 0.077, 0.35), Vector3(0.29, 0.03, 0.07), Basis(Vector3.BACK, 0.80))
		"wet_dry_psychrometer":
			shapes._box(surface, size, Vector3(0, 0, -0.304), Vector3(0.92, 0.97, 0.23))
			for side in [-1, 1]:
				shapes._cylinder(surface, size, Vector3(side * 0.22, 0.106, -0.08), Vector3(0.115, 0.61, 0.17), 6)
				shapes._cylinder(surface, size, Vector3(side * 0.22, -0.245, -0.08), Vector3(0.195, 0.13, 0.27), 8)
			shapes._cylinder(surface, size, Vector3(0.215, -0.373, 0.132), Vector3(0.39, 0.205, 0.65), 8)
		"weather_windsock_model":
			shapes._cylinder(surface, size, Vector3(-0.334, -0.44, 0), Vector3(0.28, 0.10, 0.88), 8)
			shapes._cylinder(surface, size, Vector3(-0.334, -0.059, 0), Vector3(0.047, 0.74, 0.17), 6)
			var fabric := _taper(0.19, 0.5, 8)
			fabric.cap_top = false
			fabric.cap_bottom = false
			var fabric_rotation := Basis(Vector3.BACK, WINDSOCK_ANGLE)
			var fabric_axis := fabric_rotation * Vector3.UP
			shapes._append(surface, fabric, size, WINDSOCK_CENTER, Vector3(0.48, 0.79, 0.67), fabric_rotation)
			for stripe: Vector2 in WINDSOCK_STRIPES:
				var upper_radius := lerpf(0.50, 0.19, stripe.y / 0.79 + 0.5) + 0.008
				var lower_radius := lerpf(0.50, 0.19, stripe.x / 0.79 + 0.5) + 0.008
				var band := _taper(upper_radius, lower_radius, 8)
				band.cap_top = false
				band.cap_bottom = false
				var center := WINDSOCK_CENTER + fabric_axis * (stripe.x + stripe.y) * 0.5
				shapes._append(surface, band, size, center, Vector3(0.48, stripe.y - stripe.x, 0.67), fabric_rotation)
		"stevenson_screen_model":
			shapes._box(surface, size, Vector3(0, 0.425, 0), Vector3(0.97, 0.121, 0.95))
			shapes._box(surface, size, Vector3(0, 0.14, 0), Vector3(0.76, 0.47, 0.70))
			shapes._box(surface, size, Vector3(0, -0.13, 0), Vector3(0.90, 0.09, 0.86))
			for x in [-0.32, 0.32]:
				for z in [-0.29, 0.29]:
					shapes._box(surface, size, Vector3(x, -0.293, z), Vector3(0.081, 0.36, 0.09))
			for y in [-0.011, 0.084, 0.179, 0.274]:
				shapes._box(surface, size, Vector3(0, y, 0), Vector3(0.88, 0.037, 0.82))
		"balloon_radiosonde_model":
			shapes._append(surface, _round_mesh(), size, Vector3(0, 0.222, 0), Vector3(0.97, 0.54, 0.93))
			shapes._cone(surface, size, Vector3(0, -0.052, 0), Vector3(0.22, 0.12, 0.27), false, true)
			shapes._cylinder(surface, size, Vector3(0, -0.213, 0), Vector3(0.052, 0.235, 0.051), 6)
			shapes._box(surface, size, Vector3(0, -0.356, 0), Vector3(0.32, 0.11, 0.28))
			shapes._box(surface, size, Vector3(0.139, -0.444, 0), Vector3(0.035, 0.10, 0.028))
		"weather_radar_radome_model":
			shapes._append(surface, _round_mesh(), size, Vector3(0, 0.157, 0), Vector3(0.98, 0.67, 0.98))
			shapes._cylinder(surface, size, Vector3(0, -0.172, 0), Vector3(0.71, 0.17, 0.70), 8)
			shapes._cylinder(surface, size, Vector3(0, -0.309, 0), Vector3(0.37, 0.25, 0.36), 8)
			shapes._box(surface, size, Vector3(0, -0.446, 0), Vector3(0.76, 0.09, 0.76))
		"fog_visibility_sensor_model":
			shapes._box(surface, size, Vector3(0, -0.414, 0), Vector3(0.44, 0.15, 0.92))
			shapes._cylinder(surface, size, Vector3(0, -0.084, 0), Vector3(0.075, 0.61, 0.23), 6)
			for side in [-1, 1]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(side * 0.204, 0.236, 0.087), Vector3(0.41, 0.085, 0.14), Basis(Vector3.BACK, side * 0.31))
				shapes._cylinder(surface, size, Vector3(side * 0.344, 0.309, 0.073), Vector3(0.27, 0.31, 0.64), 8, true)
			shapes._box(surface, size, Vector3(0, 0.126, 0), Vector3(0.17, 0.23, 0.42))
		"laser_ceilometer_model":
			shapes._box(surface, size, Vector3(0, -0.408, 0), Vector3(0.96, 0.16, 0.95))
			shapes._box(surface, size, Vector3(0, -0.072, 0), Vector3(0.67, 0.63, 0.76))
			shapes._append(surface, BoxMesh.new(), size, Vector3(0, 0.297, -0.018), Vector3(0.73, 0.15, 0.75), Basis(Vector3.RIGHT, 0.19))
			shapes._cylinder(surface, size, Vector3(0, 0.396, 0.125), Vector3(0.44, 0.112, 0.43), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.468, 0.125), Vector3(0.31, 0.051, 0.31), 8)
		"dome_pyranometer":
			shapes._cylinder(surface, size, Vector3(0, -0.362, 0), Vector3(0.91, 0.26, 0.93), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.121, 0), Vector3(0.99, 0.26, 0.99), 10)
			var dome := _round_mesh()
			dome.is_hemisphere = true
			shapes._append(surface, dome, size, Vector3(0, -0.006, 0), Vector3(0.62, 0.47, 0.62))
			shapes._box(surface, size, Vector3(0.42, -0.318, 0), Vector3(0.15, 0.16, 0.25))
		"graduated_snow_stake":
			shapes._box(surface, size, Vector3(0, -0.427, 0), Vector3(0.96, 0.12, 0.89))
			shapes._box(surface, size, Vector3(0, 0, -0.10), Vector3(0.38, 0.95, 0.24))
			for index in range(7):
				var width := 0.31 if index % 2 == 0 else 0.19
				shapes._box(surface, size, Vector3(-0.15 + width * 0.5, -0.30 + index * 0.114, 0.055), Vector3(width, 0.027, 0.088))
		"snow_core_sampler":
			var tube := _taper(0.5, 0.5, 8)
			tube.cap_bottom = false
			shapes._append(surface, tube, size, Vector3(0, -0.034, 0), Vector3(0.65, 0.87, 0.76))
			shapes._cylinder(surface, size, Vector3(0, 0.434, 0), Vector3(0.98, 0.085, 0.38), 8, true)
			for index in range(6):
				var angle := index * TAU / 6.0
				var spin := Basis(Vector3.UP, angle)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.28, -0.457, 0), Vector3(0.081, 0.072, 0.10), spin)
		"branched_snow_crystal_model":
			shapes._cylinder(surface, size, Vector3.ZERO, Vector3(0.23, 0.80, 0.23), 6)
			for index in range(6):
				var spin := Basis(Vector3.UP, index * TAU / 6.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.224, 0, 0), Vector3(0.54, 0.67, 0.065), spin)
				for side in [-1, 1]:
					shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.313, 0, side * 0.099), Vector3(0.21, 0.67, 0.051), spin * Basis(Vector3.UP, -side * 0.68))
		"layered_hailstone_section":
			var half := _round_mesh()
			half.is_hemisphere = true
			shapes._append(surface, half, size, Vector3(0, -0.027, 0.113), Vector3(0.98, 0.55, 0.94), Basis(Vector3.RIGHT, -PI / 2))
			for radius in [0.39, 0.67]:
				shapes._append(surface, _rim(), size, Vector3(0.014, -0.027, 0.117), Vector3(radius, 0.33, radius), Basis(Vector3.RIGHT, PI / 2))
			shapes._cylinder(surface, size, Vector3(0.014, -0.027, 0.148), Vector3(0.19, 0.19, 0.06), 8, false, true)
		"icing_wire_collector_model":
			shapes._box(surface, size, Vector3(0, -0.44, 0), Vector3(0.98, 0.10, 0.91))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.425, -0.028, 0), Vector3(0.09, 0.78, 0.13))
				shapes._box(surface, size, Vector3(side * 0.425, 0.378, 0), Vector3(0.10, 0.065, 0.84))
				shapes._box(surface, size, Vector3(side * 0.425, 0.13, 0), Vector3(0.10, 0.065, 0.64))
			for z in [-0.32, 0.0, 0.32]:
				shapes._cylinder(surface, size, Vector3(0, 0.36, z), Vector3(0.85, 0.041, 0.112), 6, true)
				shapes._box(surface, size, Vector3(0, 0.134, z * 0.69), Vector3(0.85, 0.033, 0.087))
		"tornado_funnel_model":
			shapes._cylinder(surface, size, Vector3(0.075, -0.423, 0), Vector3(0.72, 0.125, 0.88), 10)
			shapes._append(surface, _taper(0.5, 0.34, 8), size, Vector3(-0.05, 0.334, 0), Vector3(0.87, 0.29, 0.91))
			shapes._append(surface, _taper(0.34, 0.18, 8), size, Vector3(-0.019, 0.067, 0), Vector3(0.87, 0.29, 0.82), Basis(Vector3.BACK, 0.16))
			shapes._append(surface, _taper(0.26, 0.076, 8), size, Vector3(0.067, -0.215, 0), Vector3(0.70, 0.35, 0.79), Basis(Vector3.BACK, 0.25))
		"anvil_cumulonimbus_model":
			var cloud := _round_mesh()
			shapes._append(surface, cloud, size, Vector3(-0.14, -0.07, 0), Vector3(0.56, 0.78, 0.87))
			shapes._append(surface, cloud, size, Vector3(0.06, 0.27, 0), Vector3(0.84, 0.44, 0.80))
			shapes._append(surface, cloud, size, Vector3(0.20, -0.15, 0), Vector3(0.52, 0.43, 0.94))
			shapes._append(surface, cloud, size, Vector3(-0.29, -0.22, 0.07), Vector3(0.38, 0.45, 0.80))
		"cold_front_cross_section":
			shapes._box(surface, size, Vector3(0, -0.409, 0), Vector3(0.97, 0.17, 0.92))
			shapes._append(surface, _taper(0.07, 0.5, 4), size, Vector3(-0.036, -0.042, 0), Vector3(0.68, 0.70, 0.72), Basis(Vector3.BACK, -1.22))
			shapes._append(surface, _taper(0.04, 0.5, 4), size, Vector3(0.214, 0.157, 0.025), Vector3(0.44, 0.62, 0.69), Basis(Vector3.BACK, -0.76))
			var cloud := _round_mesh()
			shapes._append(surface, cloud, size, Vector3(0.30, 0.277, 0), Vector3(0.24, 0.38, 0.53))
		"mountain_rain_shadow_model":
			shapes._box(surface, size, Vector3(0, -0.402, 0), Vector3(0.96, 0.18, 0.96))
			shapes._cone(surface, size, Vector3(0.126, 0.032, -0.073), Vector3(0.64, 0.75, 0.75))
			shapes._cone(surface, size, Vector3(-0.12, -0.031, 0.115), Vector3(0.65, 0.64, 0.65))
			shapes._append(surface, _round_mesh(), size, Vector3(-0.276, 0.293, -0.091), Vector3(0.37, 0.31, 0.54))
			for x in [-0.38, -0.25]:
				shapes._append(surface, BoxMesh.new(), size, Vector3(x, 0.049, -0.091), Vector3(0.051, 0.29, 0.077), Basis(Vector3.BACK, 0.22))
		"hail_impact_pad":
			shapes._box(surface, size, Vector3(0, -0.376, 0), Vector3(0.97, 0.23, 0.95))
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.429, -0.089, 0), Vector3(0.117, 0.41, 0.94))
				shapes._box(surface, size, Vector3(0, -0.089, side * 0.417), Vector3(0.86, 0.41, 0.12))
			for center in [Vector3(-0.21, -0.205, 0.12), Vector3(0.11, -0.205, -0.16), Vector3(0.24, -0.205, 0.23)]:
				shapes._append(surface, _rim(), size, center, Vector3(0.20, 0.52, 0.24))
		"atmospheric_field_mill_model":
			shapes._cylinder(surface, size, Vector3(0, -0.44, 0), Vector3(0.96, 0.10, 0.96), 10)
			shapes._cylinder(surface, size, Vector3(0, -0.13, 0), Vector3(0.57, 0.68, 0.59), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.23, 0), Vector3(0.87, 0.14, 0.87), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.393, 0), Vector3(0.19, 0.184, 0.19), 8)
			for index in range(3):
				var spin := Basis(Vector3.UP, index * TAU / 3.0)
				shapes._append(surface, BoxMesh.new(), size, spin * Vector3(0.184, 0.34, 0), Vector3(0.38, 0.085, 0.17), spin)
		"standard_evaporation_pan":
			var pan := _taper(0.50, 0.49, 12)
			pan.cap_top = false
			shapes._append(surface, pan, size, Vector3(0, 0.113, 0), Vector3(0.98, 0.69, 0.98))
			for x in [-0.37, 0.0, 0.37]:
				shapes._box(surface, size, Vector3(x, -0.372, 0), Vector3(0.082, 0.23, 0.90))
			for z in [-0.29, 0.29]:
				shapes._box(surface, size, Vector3(0, -0.235, z), Vector3(0.88, 0.069, 0.09))
		"glass_sphere_sunshine_recorder":
			shapes._box(surface, size, Vector3(0, -0.405, 0), Vector3(0.96, 0.16, 0.96))
			shapes._append(surface, _round_mesh(), size, Vector3(0, 0.12, 0), Vector3(0.64, 0.65, 0.73))
			shapes._cylinder(surface, size, Vector3(0, -0.263, 0), Vector3(0.28, 0.19, 0.32), 8)
			shapes._append(surface, _rim(), size, Vector3(0, 0.087, -0.12), Vector3(0.96, 0.22, 0.76), Basis(Vector3.RIGHT, PI / 2))
		_:
			return false
	return true


static func _taper(top: float, base: float, sides: int) -> CylinderMesh:
	var mesh := CylinderMesh.new()
	mesh.height = 1.0
	mesh.top_radius = top
	mesh.bottom_radius = base
	mesh.radial_segments = sides
	return mesh


static func _round_mesh() -> SphereMesh:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 4
	return mesh


static func _rim() -> TorusMesh:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.37
	mesh.outer_radius = 0.5
	mesh.rings = 8
	mesh.ring_segments = 4
	return mesh
