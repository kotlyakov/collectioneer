extends RefCounted

const ITEMS := [
	{"type": "slotted_wood_miter_box", "name": "Стусло с косыми прорезями", "size_m": Vector3(0.23, 0.091, 0.118), "mass_kg": 0.24},
	{"type": "dovetail_router_comb_jig", "name": "Гребёнчатый шаблон для ласточкиного хвоста", "size_m": Vector3(0.18, 0.038, 0.11), "mass_kg": 0.19},
	{"type": "centering_dowel_drill_jig", "name": "Самоцентрирующийся кондуктор для шкантов", "size_m": Vector3(0.11, 0.079, 0.093), "mass_kg": 0.22},
	{"type": "inclined_pocket_hole_jig", "name": "Кондуктор для косых карманных отверстий", "size_m": Vector3(0.104, 0.084, 0.069), "mass_kg": 0.14},
	{"type": "double_bowtie_joinery_sample", "name": "Дощечка с двумя вставками-бабочками", "size_m": Vector3(0.16, 0.026, 0.121), "mass_kg": 0.11},
	{"type": "biscuit_joiner_scale_model", "name": "Миниатюра ламельного фрезера", "size_m": Vector3(0.18, 0.088, 0.094), "mass_kg": 0.15},
	{"type": "transparent_base_trim_router", "name": "Макет кромочного фрезера на квадратной подошве", "size_m": Vector3(0.10, 0.17, 0.10), "mass_kg": 0.18},
	{"type": "bearing_flush_trim_bit", "name": "Копировальная фреза с верхним подшипником", "size_m": Vector3(0.038, 0.103, 0.036), "mass_kg": 0.062},
	{"type": "rimmed_forstner_bit", "name": "Сверло Форстнера с кольцевым резцом", "size_m": Vector3(0.058, 0.103, 0.060), "mass_kg": 0.095},
	{"type": "hollow_square_mortiser_bit", "name": "Квадратное полое сверло для гнёзд", "size_m": Vector3(0.034, 0.113, 0.035), "mass_kg": 0.071},
	{"type": "roller_honing_guide", "name": "Каретка с роликом для заточки лезвий", "size_m": Vector3(0.092, 0.043, 0.067), "mass_kg": 0.15},
	{"type": "wrapped_shellac_polishing_pad", "name": "Тампон для шеллачной полировки с завязкой", "size_m": Vector3(0.071, 0.084, 0.067), "mass_kg": 0.033},
	{"type": "glue_spreader_reservoir", "name": "Ручной валик с бачком для столярного клея", "size_m": Vector3(0.122, 0.141, 0.079), "mass_kg": 0.16},
	{"type": "bench_dog_with_spring", "name": "Верстачный упор с боковой пружиной", "size_m": Vector3(0.039, 0.094, 0.043), "mass_kg": 0.08},
	{"type": "lathe_live_tailstock_center", "name": "Вращающийся центр для токарного станка", "size_m": Vector3(0.104, 0.046, 0.045), "mass_kg": 0.13},
	{"type": "four_jaw_woodturning_chuck", "name": "Модель четырёхкулачкового токарного патрона", "size_m": Vector3(0.093, 0.048, 0.093), "mass_kg": 0.19},
	{"type": "gooseneck_cabinet_scraper", "name": "Изогнутая столярная цикля", "size_m": Vector3(0.135, 0.012, 0.076), "mass_kg": 0.066},
	{"type": "burr_roller_burnisher", "name": "Цилиндрическая наводка заусенца для цикли", "size_m": Vector3(0.157, 0.043, 0.044), "mass_kg": 0.091},
	{"type": "comb_featherboard", "name": "Пружинный гребёнчатый прижим", "size_m": Vector3(0.16, 0.027, 0.11), "mass_kg": 0.12},
	{"type": "offset_push_stick", "name": "Деревянный толкатель с пяткой", "size_m": Vector3(0.212, 0.090, 0.029), "mass_kg": 0.093},
	{"type": "bench_sanding_downdraft_panel", "name": "Миниатюра вытяжной панели для шлифования", "size_m": Vector3(0.15, 0.055, 0.115), "mass_kg": 0.16},
	{"type": "wood_moisture_pin_meter", "name": "Влагомер древесины с двумя иглами", "size_m": Vector3(0.072, 0.159, 0.038), "mass_kg": 0.11},
]

static func append(surface: SurfaceTool, type: String, size: Vector3, shapes: Script) -> bool:
	match type:
		"slotted_wood_miter_box":
			shapes._box(surface, size, Vector3(0, -0.37, 0), Vector3(0.97, 0.23, 0.95))
			for z in [-0.39, 0.39]:
				shapes._box(surface, size, Vector3(0, -0.16, z), Vector3(0.96, 0.29, 0.16))
				for x in [-0.36, -0.11 + z * 0.28, 0.16 + z * 0.28, 0.39]:
					shapes._box(surface, size, Vector3(x, 0.155, z), Vector3(0.17, 0.63, 0.16))
		"dovetail_router_comb_jig":
			shapes._box(surface, size, Vector3(0, -0.15, -0.22), Vector3(0.98, 0.45, 0.50))
			shapes._box(surface, size, Vector3(0, 0.24, -0.39), Vector3(0.96, 0.44, 0.15))
			for i in 6:
				var x := -0.40 + i * 0.16
				shapes._box(surface, size, Vector3(x, 0, 0.12), Vector3(0.10, 0.36, 0.54))
				shapes._box(surface, size, Vector3(x, 0, 0.40), Vector3(0.068, 0.36, 0.13))
		"centering_dowel_drill_jig":
			shapes._box(surface, size, Vector3(0, -0.29, 0), Vector3(0.95, 0.31, 0.74))
			for x in [-0.34, 0.34]:
				shapes._box(surface, size, Vector3(x, 0.05, 0), Vector3(0.21, 0.47, 0.94))
				shapes._cylinder(surface, size, Vector3(x, 0.34, 0.03), Vector3(0.23, 0.26, 0.40), 7)
			shapes._box(surface, size, Vector3(0, 0.21, -0.04), Vector3(0.52, 0.28, 0.57))
			shapes._ring(surface, size, Vector3(0, 0.38, -0.04), Vector3(0.37, 0.21, 0.44))
		"inclined_pocket_hole_jig":
			shapes._box(surface, size, Vector3(0, -0.37, 0), Vector3(0.96, 0.23, 0.94))
			shapes._box(surface, size, Vector3(0, -0.13, -0.26), Vector3(0.85, 0.43, 0.34))
			for x in [-0.23, 0.23]:
				_bar(surface, size, shapes, Vector3(x, -0.30, 0.31), Vector3(x, 0.38, -0.24), 0.35, 0.24)
				shapes._append(surface, _tube, size, Vector3(x, 0.34, -0.17), Vector3(0.26, 0.31, 0.24), Basis(Vector3.RIGHT, -0.62))
		"double_bowtie_joinery_sample":
			shapes._box(surface, size, Vector3(-0.25, -0.09, 0), Vector3(0.47, 0.79, 0.96))
			shapes._box(surface, size, Vector3(0.25, -0.09, 0.013), Vector3(0.47, 0.79, 0.93))
			for z in [-0.24, 0.22]:
				_bowtie(surface, size, shapes, Vector3(0, 0.30, z))
		"biscuit_joiner_scale_model":
			shapes._box(surface, size, Vector3(0.16, -0.24, 0), Vector3(0.60, 0.30, 0.87))
			shapes._box(surface, size, Vector3(0.39, -0.03, 0), Vector3(0.16, 0.49, 0.91))
			shapes._cylinder(surface, size, Vector3(-0.16, 0.01, 0), Vector3(0.57, 0.47, 0.51), 8, true)
			shapes._box(surface, size, Vector3(0.04, 0.36, 0), Vector3(0.55, 0.15, 0.27))
			for x in [-0.19, 0.20]:
				shapes._box(surface, size, Vector3(x, 0.23, 0), Vector3(0.14, 0.21, 0.26))
		"transparent_base_trim_router":
			shapes._box(surface, size, Vector3(0, -0.39, 0), Vector3(0.97, 0.19, 0.94))
			shapes._cylinder(surface, size, Vector3(0, 0.02, 0), Vector3(0.67, 0.68, 0.68), 10)
			shapes._cylinder(surface, size, Vector3(0, 0.35, 0), Vector3(0.61, 0.25, 0.61), 8)
			for x in [-0.37, 0.37]:
				shapes._cylinder(surface, size, Vector3(x, -0.15, 0.23), Vector3(0.11, 0.43, 0.12), 6)
			shapes._box(surface, size, Vector3(0.34, 0.07, 0), Vector3(0.20, 0.15, 0.35))
		"bearing_flush_trim_bit":
			shapes._cylinder(surface, size, Vector3(0, -0.18, 0), Vector3(0.36, 0.59, 0.35), 7)
			shapes._cylinder(surface, size, Vector3(0, 0.11, 0), Vector3(0.65, 0.30, 0.65), 8)
			for side in [-1, 1]:
				shapes._box(surface, size, Vector3(side * 0.31, 0.09, side * 0.15), Vector3(0.17, 0.49, 0.26), 0.3)
			shapes._cylinder(surface, size, Vector3(0, 0.36, 0), Vector3(0.95, 0.17, 0.95), 10)
		"rimmed_forstner_bit":
			shapes._cylinder(surface, size, Vector3(0, -0.12, 0), Vector3(0.27, 0.70, 0.27), 8)
			shapes._cylinder(surface, size, Vector3(0, 0.25, 0), Vector3(0.91, 0.18, 0.91), 10)
			shapes._ring(surface, size, Vector3(0, 0.36, 0), Vector3(0.97, 0.23, 0.97))
			shapes._cone(surface, size, Vector3(0, 0.39, 0), Vector3(0.26, 0.19, 0.24))
		"hollow_square_mortiser_bit":
			shapes._cylinder(surface, size, Vector3(0, -0.29, 0), Vector3(0.53, 0.39, 0.54), 7)
			for x in [-0.38, 0.38]:
				shapes._box(surface, size, Vector3(x, 0.12, 0), Vector3(0.22, 0.61, 0.96))
			for z in [-0.39, 0.39]:
				shapes._box(surface, size, Vector3(0, 0.14, z), Vector3(0.67, 0.64, 0.19))
			shapes._cylinder(surface, size, Vector3(0, 0.26, 0), Vector3(0.30, 0.44, 0.31), 6)
		"roller_honing_guide":
			shapes._cylinder(surface, size, Vector3(0, -0.24, 0.24), Vector3(0.88, 0.44, 0.43), 9, true)
			for x in [-0.35, 0.35]:
				shapes._box(surface, size, Vector3(x, 0.09, 0), Vector3(0.22, 0.72, 0.88))
			shapes._cylinder(surface, size, Vector3(0, 0.24, -0.22), Vector3(0.96, 0.16, 0.17), 6, true)
			shapes._box(surface, size, Vector3(0, 0.18, 0.16), Vector3(0.45, 0.24, 0.22))
		"wrapped_shellac_polishing_pad":
			shapes._append(surface, _low_sphere, size, Vector3(0, -0.17, 0), Vector3(0.97, 0.62, 0.91))
			shapes._cylinder(surface, size, Vector3(0, 0.15, 0), Vector3(0.52, 0.19, 0.52), 7)
			shapes._ring(surface, size, Vector3(0, 0.24, 0), Vector3(0.47, 0.14, 0.49))
			_bar(surface, size, shapes, Vector3(-0.19, 0.22, 0.03), Vector3(-0.28, 0.45, 0.12), 0.083, 0.083)
			_bar(surface, size, shapes, Vector3(0, 0.22, -0.09), Vector3(0.26, 0.40, -0.12), 0.088, 0.088)
		"glue_spreader_reservoir":
			size *= 0.88
			shapes._cylinder(surface, size, Vector3(0, -0.28, -0.01), Vector3(0.89, 0.35, 0.53), 10, true)
			shapes._box(surface, size, Vector3(0, -0.02, -0.16), Vector3(0.84, 0.31, 0.64))
			shapes._box(surface, size, Vector3(0, 0.17, -0.20), Vector3(0.74, 0.14, 0.47))
			shapes._cylinder(surface, size, Vector3(0.27, 0.26, -0.13), Vector3(0.18, 0.17, 0.20), 8)
			_bar(surface, size, shapes, Vector3(-0.07, 0.23, -0.22), Vector3(0.16, 0.45, 0.23), 0.14, 0.19)
		"bench_dog_with_spring":
			shapes._cylinder(surface, size, Vector3(-0.03, -0.06, 0), Vector3(0.56, 0.82, 0.59), 8)
			shapes._box(surface, size, Vector3(-0.01, 0.34, -0.05), Vector3(0.90, 0.30, 0.76))
			_bar(surface, size, shapes, Vector3(0.19, -0.34, 0), Vector3(0.42, 0.02, 0), 0.072, 0.22)
			_bar(surface, size, shapes, Vector3(0.42, 0.02, 0), Vector3(0.20, 0.19, 0), 0.072, 0.22)
		"lathe_live_tailstock_center":
			shapes._cylinder(surface, size, Vector3(-0.23, 0, 0), Vector3(0.53, 0.38, 0.39), 8, true)
			shapes._cylinder(surface, size, Vector3(0.12, 0, 0), Vector3(0.23, 0.94, 0.94), 11, true)
			shapes._cone(surface, size, Vector3(0.33, 0, 0), Vector3(0.33, 0.74, 0.73), true)
		"four_jaw_woodturning_chuck":
			shapes._cylinder(surface, size, Vector3(0, -0.22, 0), Vector3(0.94, 0.48, 0.94), 12)
			shapes._cylinder(surface, size, Vector3(0, 0.08, 0), Vector3(0.89, 0.18, 0.89), 10)
			for i in 4:
				var angle := TAU * i / 4.0
				shapes._box(surface, size, Vector3(0.29 * cos(angle), 0.24, 0.29 * sin(angle)), Vector3(0.30, 0.34, 0.18), -angle)
				shapes._box(surface, size, Vector3(0.18 * cos(angle), 0.37, 0.18 * sin(angle)), Vector3(0.16, 0.18, 0.15), -angle)
		"gooseneck_cabinet_scraper":
			var outline: Array[Vector2] = [Vector2(-0.49, -0.21), Vector2(-0.29, -0.39),
				Vector2(0.01, -0.30), Vector2(0.33, -0.12), Vector2(0.44, 0.06),
				Vector2(0.48, 0.32), Vector2(0.26, 0.45), Vector2(0.04, 0.24),
				Vector2(-0.19, 0.15), Vector2(-0.44, 0.27)]
			_plate(surface, size, shapes, outline, 0.72)
		"burr_roller_burnisher":
			shapes._cylinder(surface, size, Vector3(-0.23, 0, 0), Vector3(0.51, 0.92, 0.91), 9, true)
			shapes._cylinder(surface, size, Vector3(0.05, 0, 0), Vector3(0.13, 0.58, 0.58), 8, true)
			shapes._cylinder(surface, size, Vector3(0.26, 0, 0), Vector3(0.42, 0.31, 0.31), 8, true)
			shapes._append(surface, _low_sphere, size, Vector3(0.46, 0, 0), Vector3(0.065, 0.30, 0.30))
		"comb_featherboard":
			size *= 0.9
			shapes._box(surface, size, Vector3(-0.16, -0.07, -0.18), Vector3(0.63, 0.72, 0.56))
			for i in 6:
				var x := -0.40 + i * 0.139
				_bar(surface, size, shapes, Vector3(x, -0.07, -0.05), Vector3(x + 0.14, -0.07, 0.43), 0.046, 0.66)
			shapes._ring(surface, size, Vector3(-0.29, 0.29, -0.21), Vector3(0.21, 0.24, 0.31))
		"offset_push_stick":
			_bar(surface, size, shapes, Vector3(-0.39, 0.33, 0), Vector3(-0.11, 0.29, 0), 0.17, 0.86)
			_bar(surface, size, shapes, Vector3(-0.16, 0.30, 0), Vector3(0.30, -0.25, 0), 0.16, 0.77)
			shapes._box(surface, size, Vector3(0.31, -0.33, 0), Vector3(0.28, 0.23, 0.89))
			shapes._box(surface, size, Vector3(0.40, -0.44, 0), Vector3(0.11, 0.11, 0.89))
		"bench_sanding_downdraft_panel":
			shapes._box(surface, size, Vector3(0, -0.25, 0), Vector3(0.98, 0.45, 0.96))
			for x in [-0.44, 0.44]:
				shapes._box(surface, size, Vector3(x, 0.18, 0), Vector3(0.10, 0.41, 0.94))
			for z in [-0.43, 0.43]:
				shapes._box(surface, size, Vector3(0, 0.18, z), Vector3(0.90, 0.41, 0.12))
			for z in [-0.30, -0.15, 0.0, 0.15, 0.30]:
				shapes._box(surface, size, Vector3(0, 0.20, z), Vector3(0.86, 0.35, 0.056))
			shapes._cylinder(surface, size, Vector3(0.08, -0.10, 0.44), Vector3(0.34, 0.47, 0.10), 8, false, true)
		"wood_moisture_pin_meter":
			shapes._box(surface, size, Vector3(0, -0.14, -0.03), Vector3(0.91, 0.64, 0.83))
			shapes._box(surface, size, Vector3(0, 0.16, 0), Vector3(0.80, 0.18, 0.77))
			shapes._box(surface, size, Vector3(0, 0.01, 0.39), Vector3(0.69, 0.16, 0.12))
			shapes._cylinder(surface, size, Vector3(0, -0.18, 0.39), Vector3(0.25, 0.14, 0.12), 7, false, true)
			for x in [-0.23, 0.23]:
				shapes._cylinder(surface, size, Vector3(x, 0.32, 0), Vector3(0.11, 0.29, 0.18), 6)
				shapes._cone(surface, size, Vector3(x, 0.45, 0), Vector3(0.11, 0.09, 0.17))
		_:
			return false
	return true

static var _tube := _make_tube()
static var _low_sphere := _make_sphere()

static func _make_tube() -> TorusMesh:
	var mesh := TorusMesh.new()
	mesh.inner_radius = 0.28
	mesh.outer_radius = 0.50
	mesh.rings = 8
	mesh.ring_segments = 4
	return mesh

static func _make_sphere() -> SphereMesh:
	var mesh := SphereMesh.new()
	mesh.radial_segments = 8
	mesh.rings = 2
	return mesh

static func _bar(surface: SurfaceTool, size: Vector3, shapes: Script, from: Vector3, to: Vector3, width: float, depth: float) -> void:
	var direction := to - from
	var basis := Basis(Quaternion(Vector3.UP, direction.normalized()))
	shapes._append(surface, BoxMesh.new(), size, (from + to) * 0.5, Vector3(width, direction.length(), depth), basis)

static func _bowtie(surface: SurfaceTool, size: Vector3, shapes: Script, center: Vector3) -> void:
	var outline: Array[Vector2] = [Vector2(-0.22, -0.10), Vector2(0, -0.04), Vector2(0.22, -0.10),
		Vector2(0.22, 0.10), Vector2(0, 0.04), Vector2(-0.22, 0.10)]
	_plate(surface, size, shapes, outline, 0.35, center)

static func _plate(surface: SurfaceTool, size: Vector3, shapes: Script, outline: Array[Vector2], thickness: float, center := Vector3.ZERO) -> void:
	var geometry := SurfaceTool.new()
	geometry.begin(Mesh.PRIMITIVE_TRIANGLES)
	geometry.set_smooth_group(-1)
	var half := thickness * 0.5
	var top := Vector3(0, half, 0)
	var bottom := Vector3(0, -half, 0)
	for i in outline.size():
		var a := outline[i]
		var b := outline[(i + 1) % outline.size()]
		var a_top := Vector3(a.x, half, a.y)
		var b_top := Vector3(b.x, half, b.y)
		var a_bottom := Vector3(a.x, -half, a.y)
		var b_bottom := Vector3(b.x, -half, b.y)
		_triangle(geometry, top, a_top, b_top)
		_triangle(geometry, bottom, b_bottom, a_bottom)
		_triangle(geometry, a_top, a_bottom, b_top)
		_triangle(geometry, b_top, a_bottom, b_bottom)
	geometry.generate_normals()
	geometry.index()
	shapes._append(surface, geometry.commit(), size, center, Vector3.ONE)

static func _triangle(geometry: SurfaceTool, a: Vector3, b: Vector3, c: Vector3) -> void:
	geometry.add_vertex(a)
	geometry.add_vertex(b)
	geometry.add_vertex(c)
