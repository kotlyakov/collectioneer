extends RefCounted

const Session = preload("res://session/order_session.gd")
const XYLOPHONE_BAR_COLORS := [
	Color("#c9504f"), Color("#dc8b40"), Color("#e8bf4d"), Color("#74a350"),
	Color("#499c9b"), Color("#507dba"), Color("#925eac"),
]

# Primitive parts use normalized dimensions, scaled to the catalog envelope.
static func make(type: String, size: Vector3, color: Color, primitives: Dictionary = {}) -> ArrayMesh:
	var surface := SurfaceTool.new()
	surface.begin(Mesh.PRIMITIVE_TRIANGLES)
	surface.set_meta(&"primitives", primitives)
	match type:
		"bolt":
			_cylinder(surface, size, Vector3(0.13, 0, 0), Vector3(0.74, 0.48, 0.48), 10, true)
			_cylinder(surface, size, Vector3(-0.37, 0, 0), Vector3(0.26, 1, 1), 6, true)
			for index in range(3):
				_cylinder(surface, size, Vector3(-0.17 + index * 0.21, 0, 0), Vector3(0.055, 0.67, 0.67), 6, true)
		"driver":
			_cylinder(surface, size, Vector3(-0.29, 0, 0), Vector3(0.42, 0.95, 0.95), 12, true)
			_cylinder(surface, size, Vector3(0.18, 0, 0), Vector3(0.54, 0.24, 0.24), 8, true)
			_box(surface, size, Vector3(0.46, 0, 0), Vector3(0.08, 0.12, 0.30))
		"banknote":
			_box(surface, size, Vector3.ZERO, Vector3(1, 0.7, 1))
			_box(surface, size, Vector3(0, 0.39, 0), Vector3(0.89, 0.12, 0.80))
			for side in [1.0, -1.0]:
				var print_y := 0.455 if side > 0 else -0.355
				_cylinder(surface, size, Vector3(-0.23 * side, print_y, 0), Vector3(0.32, 0.064, 0.60), 10)
				for row in [-0.25, 0.0, 0.25]:
					_box(surface, size, Vector3(0.25 * side, print_y, row), Vector3(0.34, 0.064, 0.105))
		"jacket":
			var outline := PackedVector2Array([
				Vector2(-0.10, -0.47), Vector2(0, -0.37), Vector2(0.10, -0.47),
				Vector2(0.249, -0.414), Vector2(0.489, -0.025), Vector2(0.478, 0.052),
				Vector2(0.373, 0.114), Vector2(0.246, -0.084), Vector2(0.252, 0.423),
				Vector2(0.199, 0.47), Vector2(-0.199, 0.47), Vector2(-0.252, 0.423),
				Vector2(-0.246, -0.084), Vector2(-0.373, 0.114), Vector2(-0.478, 0.052),
				Vector2(-0.489, -0.025), Vector2(-0.249, -0.414),
			])
			_append_cloth_outline(surface, size, outline, 0.19)
			for side in [-1, 1]:
				var lapel := PackedVector2Array([
					Vector2(side * 0.092, -0.417), Vector2(side * 0.17, -0.302),
					Vector2(side * 0.119, -0.218), Vector2(side * 0.158, -0.18),
					Vector2(side * 0.022, 0.035), Vector2(side * 0.060, -0.218),
				])
				_append_cloth_outline(surface, size, lapel, 0.04, 0.218)
			for z in [0.072, 0.198, 0.324]:
				_cylinder(surface, size, Vector3(0.017, 0.211, z), Vector3(0.032, 0.061, 0.039), 5)
		"toy_car":
			_box(surface, size, Vector3(0, -0.08, 0), Vector3(1, 0.40, 0.81))
			_box(surface, size, Vector3(-0.12, 0.24, 0), Vector3(0.52, 0.48, 0.65))
			for x in [-0.31, 0.31]:
				for z in [-0.40, 0.40]:
					_cylinder(surface, size, Vector3(x, -0.25, z), Vector3(0.25, 0.50, 0.18), 10, false, true)
		"book":
			_box(surface, size, Vector3.ZERO, Vector3(0.95, 0.73, 0.94))
			for y in [-0.44, 0.44]:
				_box(surface, size, Vector3(0, y, 0), Vector3(1, 0.12, 1))
			_box(surface, size, Vector3(-0.45, 0, 0), Vector3(0.09, 0.99, 1))
		"mug":
			var cup := TorusMesh.new()
			cup.inner_radius = 0.31
			cup.outer_radius = 0.49
			cup.rings = 8
			cup.ring_segments = 6
			_append(surface, cup, size, Vector3(-0.13, 0.15, 0), Vector3(0.74, 0.6, 1))
			# Join the body to the lower rim so the reduced mesh has no daylight seam.
			_cylinder(surface, size, Vector3(-0.13, -0.1775, 0), Vector3(0.72, 0.615, 0.95), 16)
			_append(surface, cup, size, Vector3(0.28, 0.02, 0), Vector3(0.43, 0.66, 0.31), Basis(Vector3.RIGHT, PI / 2))
		"ball":
			var ball := SphereMesh.new()
			ball.radial_segments = 8
			ball.rings = 4
			_append(surface, ball, size, Vector3.ZERO, Vector3.ONE)
		"pencil":
			_cylinder(surface, size, Vector3(-0.08, 0, 0), Vector3(0.82, 0.87, 0.87), 6, true)
			_cone(surface, size, Vector3(0.41, 0, 0), Vector3(0.18, 0.75, 0.75), true)
		"eraser":
			_box(surface, size, Vector3.ZERO, Vector3(0.98, 0.8, 0.80))
			_box(surface, size, Vector3(0.1, 0, 0), Vector3(0.45, 0.98, 0.98))
		"ruler":
			_box(surface, size, Vector3.ZERO, Vector3(1, 0.68, 0.90))
			for tick in range(7):
				_box(surface, size, Vector3(-0.39 + 0.13 * tick, 0.4, -0.29), Vector3(0.019, 0.14, 0.28))
		"scissors":
			for side in [-1, 1]:
				_ring(surface, size, Vector3(-0.27, 0, side * 0.24), Vector3(0.43, 0.88, 0.47))
				_box(surface, size, Vector3(0.19, side * 0.12, side * 0.06), Vector3(0.55, 0.30, 0.16), side * 0.22)
		"glue":
			_cylinder(surface, size, Vector3(0, -0.08, 0), Vector3(0.92, 0.78, 0.92), 8)
			_cylinder(surface, size, Vector3(0, 0.39, 0), Vector3(1, 0.22, 1), 8)
		"tape":
			_ring(surface, size, Vector3.ZERO, Vector3(0.98, 0.95, 0.98))
		"stapler":
			_box(surface, size, Vector3(0, -0.35, 0), Vector3(1, 0.23, 0.94))
			_box(surface, size, Vector3(-0.38, -0.05, 0), Vector3(0.18, 0.6, 0.86))
			_box(surface, size, Vector3(0.02, 0.32, 0), Vector3(0.96, 0.3, 0.84))
		"brush":
			_cylinder(surface, size, Vector3(-0.16, 0, 0), Vector3(0.67, 0.42, 0.42), 6, true)
			_box(surface, size, Vector3(0.30, 0, 0), Vector3(0.39, 0.66, 0.92))
		"paint_palette":
			_cylinder(surface, size, Vector3(-0.06, 0, 0), Vector3(0.83, 0.55, 0.98), 10)
			_ring(surface, size, Vector3(0.32, 0, -0.09), Vector3(0.35, 0.55, 0.56))
			for center: Vector3 in [Vector3(-0.26, 0.315, -0.20), Vector3(0.01, 0.315, -0.19), Vector3(-0.135, 0.315, 0.24)]:
				_cylinder(surface, size, center, Vector3(0.18, 0.10, 0.18), 8)
		"domino":
			_box(surface, size, Vector3.ZERO, Vector3(1, 0.81, 1))
			_box(surface, size, Vector3(0, 0.445, 0), Vector3(0.044, 0.11, 0.83))
			for pip: Vector2 in [Vector2(-0.36, -0.23), Vector2(-0.14, 0.23), Vector2(0.14, -0.23), Vector2(0.36, 0.23)]:
				_cylinder(surface, size, Vector3(pip.x, 0.44, pip.y), Vector3(0.12, 0.12, 0.18), 6)
		"dice":
			_box(surface, size, Vector3.ZERO, Vector3(0.94, 0.92, 0.94))
			var positive_faces := [1, 3, 2]
			for axis in 3:
				var pip_size := Vector3(0.15, 0.15, 0.15)
				pip_size[axis] = 0.044
				for side in [1, -1]:
					var count: int = positive_faces[axis] if side == 1 else 7 - positive_faces[axis]
					var pips: Array[Vector2] = []
					if count >= 2:
						pips.append_array([Vector2(-0.25, -0.25), Vector2(0.25, 0.25)])
					if count >= 4:
						pips.append_array([Vector2(-0.25, 0.25), Vector2(0.25, -0.25)])
					if count == 6:
						pips.append_array([Vector2(-0.25, 0), Vector2(0.25, 0)])
					elif count % 2 == 1:
						pips.append(Vector2.ZERO)
					for pip in pips:
						var center := Vector3.ZERO
						center[axis] = side * 0.476
						center[(axis + 1) % 3] = pip.x
						center[(axis + 2) % 3] = pip.y
						_cylinder(surface, size, center, pip_size, 6, axis == 0, axis == 2)
		"spinning_top":
			_cylinder(surface, size, Vector3(0, 0.04, 0), Vector3(0.96, 0.25, 0.96), 10)
			_cone(surface, size, Vector3(0, -0.19, 0), Vector3(0.96, 0.44, 0.96), false, true)
			_cylinder(surface, size, Vector3(0, 0.27, 0), Vector3(0.23, 0.39, 0.23), 6)
		"train":
			_box(surface, size, Vector3(0, -0.18, 0), Vector3(1, 0.31, 0.82))
			_box(surface, size, Vector3(-0.25, 0.15, 0), Vector3(0.40, 0.64, 0.79))
			_cylinder(surface, size, Vector3(0.17, 0.05, 0), Vector3(0.61, 0.42, 0.61), 8, true)
			_cylinder(surface, size, Vector3(0.3, 0.35, 0), Vector3(0.14, 0.28, 0.24), 6)
			for x in [-0.34, -0.03, 0.28]:
				for z in [-0.448, 0.448]:
					_cylinder(surface, size, Vector3(x, -0.327, z), Vector3(0.24, 0.346, 0.10), 8, false, true)
		"rocket":
			_cylinder(surface, size, Vector3(0, -0.04, 0), Vector3(0.56, 0.65, 0.56), 8)
			_cone(surface, size, Vector3(0, 0.36, 0), Vector3(0.56, 0.27, 0.56))
			_box(surface, size, Vector3(0, -0.33, 0), Vector3(0.95, 0.28, 0.14))
			_box(surface, size, Vector3(0, -0.33, 0), Vector3(0.14, 0.28, 0.95))
		"airplane":
			_cylinder(surface, size, Vector3(0, 0, 0), Vector3(0.97, 0.48, 0.19), 6, true)
			_box(surface, size, Vector3(0.03, -0.02, 0), Vector3(0.31, 0.15, 0.99))
			_box(surface, size, Vector3(-0.37, 0.18, 0), Vector3(0.23, 0.61, 0.09))
		"boat":
			_box(surface, size, Vector3(-0.06, -0.29, 0), Vector3(0.85, 0.38, 0.9))
			_cone(surface, size, Vector3(0.37, -0.26, 0), Vector3(0.25, 0.35, 0.88), true)
			_box(surface, size, Vector3(-0.21, 0.08, 0), Vector3(0.39, 0.51, 0.6))
		"drum":
			_cylinder(surface, size, Vector3.ZERO, Vector3(0.87, 0.90, 0.87), 10)
			_cylinder(surface, size, Vector3(0, 0.44, 0), Vector3(1, 0.12, 1), 10)
			_cylinder(surface, size, Vector3(0, -0.45, 0), Vector3(0.96, 0.10, 0.96), 10)
			for index in 6:
				var angle := TAU * index / 6.0
				var center := Vector3(cos(angle), 0.0, sin(angle)) * 0.44
				_box(surface, size, center, Vector3(0.082, 0.58, 0.085), -angle)
		"whistle":
			_cylinder(surface, size, Vector3(-0.19, 0, 0), Vector3(0.59, 0.94, 0.92), 8)
			_box(surface, size, Vector3(0.22, -0.05, 0), Vector3(0.55, 0.49, 0.71))
			_box(surface, size, Vector3(0.218, 0.198, 0), Vector3(0.19, 0.025, 0.41))
			_box(surface, size, Vector3(0.492, -0.045, 0), Vector3(0.016, 0.14, 0.53))
		"spoon":
			_box(surface, size, Vector3(-0.175, 0.035, 0), Vector3(0.65, 0.14, 0.29))
			var shapes := load("res://art/item_meshes.gd") as Script
			Session.Garden._bowl(surface, shapes, size, Vector3(0.28, 0.05, 0), Vector3(0.43, 0.46, 0.99), 0.55)
		"bottle":
			_cylinder(surface, size, Vector3(0, -0.15, 0), Vector3(0.95, 0.69, 0.95), 10)
			_cone(surface, size, Vector3(0, 0.24, 0), Vector3(0.93, 0.18, 0.93))
			_cylinder(surface, size, Vector3(0, 0.38, 0), Vector3(0.43, 0.22, 0.43), 8)
		"comb":
			_box(surface, size, Vector3(0, 0, -0.27), Vector3(1, 0.93, 0.41))
			for tooth in range(8):
				_box(surface, size, Vector3(-0.44 + tooth * 0.12, 0, 0.14), Vector3(0.057, 0.71, 0.67))
		"flashlight":
			_cylinder(surface, size, Vector3(-0.14, 0, 0), Vector3(0.71, 0.64, 0.64), 8, true)
			_cylinder(surface, size, Vector3(0.32, 0, 0), Vector3(0.35, 0.97, 0.97), 10, true)
		"key":
			_ring(surface, size, Vector3(-0.28, 0, 0), Vector3(0.43, 0.93, 0.94))
			_box(surface, size, Vector3(0.18, 0, 0), Vector3(0.64, 0.82, 0.26))
			for x in [0.24, 0.41]:
				_box(surface, size, Vector3(x, 0, 0.24), Vector3(0.11, 0.72, 0.32))
		"hat":
			_cylinder(surface, size, Vector3(0, -0.43, 0), Vector3(0.99, 0.13, 0.99), 12)
			_cylinder(surface, size, Vector3(0, 0.01, 0), Vector3(0.69, 0.79, 0.67), 10)
		_:
			var shapes := load("res://art/item_meshes.gd") as Script
			var found := false
			for catalog: Script in Session.MODEL_CATALOGS:
				if catalog.append(surface, type, size, shapes):
					found = true
					break
			if not found:
				push_error("Missing mesh for catalog type " + type)
				_box(surface, size, Vector3.ZERO, Vector3.ONE)
	var material := StandardMaterial3D.new()
	if not ["upturned_wall_sconce", "dual_track_light_model", "rolled_flexible_led_tape", "gobo_pattern_wheel", "stage_gel_filter_frame", "fiber_optic_light_spray", "bottle_lava_light", "loop_handle_chamberstick", "mini_fresnel_stage_spot", "rotary_wall_dimmer", "phone_ring_light", "desktop_plasma_globe", "solar_path_light_spike", "emergency_exit_luminaire", "neon_zigzag_wall_sign", "jacket", "toy_car", "book", "mug", "banknote", "driver", "pencil", "dice", "eraser", "rocket", "glue", "domino", "stapler", "spinning_top", "airplane", "boat", "watch", "backpack", "bracelet", "sandal", "envelope", "long_spout_oiler", "manual_wheelchair_model", "air_hockey_striker", "rolled_picnic_mat", "yarn_swift_model", "spouted_hair_tint_bowl", "measuring_cup", "drum", "bottle", "whistle", "flashlight", "camera", "camp_lantern", "rubber_duck", "toy_turtle", "toy_penguin", "teddy_bear", "toy_robot", "toy_dinosaur", "toy_giraffe", "toy_elephant", "toy_owl", "toy_crab", "toy_submarine", "toy_helicopter", "toy_tractor", "toy_bus", "toy_skate", "toy_piano", "toy_guitar", "toy_kite", "toy_yoyo", "toy_kendama", "toy_xylophone", "toy_shuttlecock", "toy_trophy", "toy_pin", "headphones", "vinyl_record", "kalimba", "food_watermelon_slice", "food_strawberry", "food_grapes", "food_cherries", "food_carrot", "food_burger", "food_taco", "food_fried_egg", "food_popsicle", "food_pineapple", "food_corn", "food_eggplant", "potted_cactus", "bonsai", "garden_gnome", "mini_basketball_hoop", "rubber_boot", "toy_kick_scooter", "toy_hot_air_balloon", "bench_vise", "mini_laptop", "crt_tv_model", "desk_lamp", "model_windmill", "animal_ladybug", "toy_flat_mop", "tripod_survey_prism", "tomato_pincushion", "amateur_refractor", "kettle_grill_model", "ribbed_rolling_suitcase", "aquarium_hang_on_filter", "rodent_drinking_bottle", "capped_postbox_model", "book_spine_paste_brush", "weather_windsock_model", "turntable_record_weight", "film_sync_clapperboard", "backgammon_case", "bike_spoked_wheel_model", "bike_bar_end_mirror", "bike_spoke_reflector", "scissors", "brush", "ruler", "tape", "paint_palette", "train", "bike_saddle", "bike_clip_fender", "drop_handlebar", "bike_disc_rotor", "bike_crankset", "bike_shoe_cleat", "bike_kickstand", "bike_repair_stand_model", "bike_hub", "bike_rear_derailleur", "bike_chain_breaker", "bike_brake_lever", "bike_chain_whip", "bike_u_lock", "bike_suspension_fork_model", "rotary_fabric_cutter", "stand_bakery_mixer", "cubic_pyrite_matrix", "diver_down_signal_float", "winter_ski_goggles", "winter_snow_pusher_model", "segmented_white_cane_model", "tilting_camera_flash", "transparent_base_trim_router", "splayed_makeup_fan_brush", "beekeeping_smoker", "manual_typewriter_model", "cafe_two_group_espresso_model", "leaf_electroscope_model", "push_pin", "school_abacus", "toothbrush", "pocket_mirror", "remote_control", "wall_charger", "calculator", "computer_mouse", "lock", "spray_bottle", "travel_kettle", "light_switch", "rubber_stamp", "sponge", "salt_shaker", "alarm_clock", "hair_dryer", "egg_slicer", "iron", "clothes_peg", "french_press", "moka_pot", "butter_dish", "balloon_whisk", "pizza_wheel", "saucepan", "corkscrew", "can_opener", "kitchen_scale", "toaster", "waffle_iron", "bottomless_espresso_portafilter", "cafe_grounds_knock_box", "kitchen_order_ticket_rail", "cafe_hopper_grinder_model", "spindle_milkshake_mixer_model", "vacuum_coffee_brewer_model", "double_pass_heat_lamp_model", "restaurant_fryer_model", "salamander_broiler_model", "restaurant_bain_marie_model", "hood_glasswasher_model", "deli_slicer_model", "restaurant_ice_flaker_model", "dual_slush_dispenser_model", "whipped_cream_siphon", "plate_stack_dispenser_trolley", "bar_bottle_speed_rail", "barista_steaming_pitcher", "employee_time_clock_model", "mechanical_check_protector", "hand_crank_mimeograph_model", "upright_paper_shredder_model", "pouch_laminator", "comb_binding_machine_model", "gravity_coin_sorter_model", "banknote_counter_model", "queue_ticket_dispenser", "safe_with_open_door_model", "rack_key_custody", "receipt_spindle", "desktop_rubber_stamp_stand", "desk_business_card_holder", "acrylic_counter_pass_through_tray", "mechanical_tally_counter", "desk_telephone_switchboard_model", "executive_desk_pen_socket", "optical_rail_bench_model", "pinhole_camera_obscura", "newton_rings_apparatus_model", "crossed_polarizer_stand", "semicircle_refraction_stage", "concave_mirror_yoke_model", "gridded_light_projection_screen", "tangent_galvanometer_model", "graduated_lever_tower", "fixed_moving_pulley_tower", "inclined_cart_track_model", "three_direction_force_table", "ripple_tank_cutaway_model", "slotted_stroboscope_disk_model", "floating_ball_column_model", "magdeburg_hemispheres_model", "maxwell_axle_wheel_frame", "heat_conduction_bar_comparator"].has(type):
		material.albedo_color = color
		surface.set_material(material)
		return surface.commit()
	surface.set_material(material)
	var source := surface.commit()
	var arrays := source.surface_get_arrays(0)
	var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var colors := PackedColorArray()
	colors.resize(vertices.size())
	for index in vertices.size():
		colors[index] = _part_color(type, vertices[index] / size, color)
	arrays[Mesh.ARRAY_COLOR] = colors
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	material.albedo_color = Color.WHITE
	material.vertex_color_use_as_albedo = true
	mesh.surface_set_material(0, material)
	return mesh

static func _part_color(type: String, point: Vector3, base: Color) -> Color:
	match type:
		"whistle":
			if point.x > 0.496 or (point.x > 0.11 and point.y > 0.20):
				return Color("#352d29")
		"jacket":
			if point.y > 0.23:
				return Color("#cfa35b") if point.z > 0.05 else Color("#7290ad")
		"measuring_cup":
			if point.z > 0.30 and point.y > -0.33 and point.y < 0.13:
				return Color("#324d58")
			return Color("#c6d9d4")
		"bracelet":
			return Color("#a64b51") if absf(point.y) > 0.3 else Color("#b4c6cf")
		"spouted_hair_tint_bowl":
			var grip := point.x < -0.18 and (absf(point.y + 0.076) < 0.001 or absf(point.y - 0.104) < 0.001)
			if grip:
				return Color("#303c48")
		"yarn_swift_model":
			var foot := point.y < -0.46 or absf(point.y + 0.37) < 0.001
			return Color("#3f5260") if foot else Color("#c09868")
		"rolled_picnic_mat":
			return Color("#bf793d") if absf(absf(point.x) - 0.26) < 0.045 else Color("#4f9290")
		"air_hockey_striker":
			var lower_pad := point.y < -0.3 or absf(point.y + 0.18) < 0.001
			return Color("#3f6957") if lower_pad else Color("#cf4e45")
		"manual_wheelchair_model":
			var side := absf(point.x)
			var seat := absf(side - 0.36) < 0.001 and point.y < 0.0
			var backrest := absf(side - 0.345) < 0.001
			if seat or backrest:
				return Color("#3b586e")
			var rear_tire := side > 0.383 and side < 0.407
			var caster := point.z > 0.23 and point.y < -0.32 and side > 0.23 and side < 0.382
			return Color("#30343b") if rear_tire or caster else Color("#a9b5b8")
		"long_spout_oiler":
			# The tank cylinder has vertices on its bottom and top rings only.
			var tank := point.y < -0.48 or absf(point.y + 0.022) < 0.001
			return Color("#ac5141") if tank else Color("#aebfc2")
		"envelope":
			if point.y > 0.18 and absf(point.x) < 0.057 and absf(point.z - 0.16) < 0.077:
				return Color("#8e3841")
			return Color("#f5dfb8") if point.y > 0.30 else Color("#cba77e")
		"sandal":
			return Color("#c6a47b") if point.y < -0.17 else Color("#874941")
		"backpack":
			if point.y > 0.22 and absf(point.z) < 0.25:
				return Color("#373642")
			if point.z > 0.25 and point.y > -0.40 and point.y < 0.10:
				return Color("#d59558")
			return Color("#4f7479")
		"watch":
			if point.y > 0.446:
				return Color("#39323c")
			if point.y > 0.42:
				return Color("#f4dfb6")
			return Color("#8e9da2") if point.y > 0.25 else Color("#38464c")
		"boat":
			return Color("#f0e2c9") if point.x < 0.0 and absf(point.z) < 0.35 else Color("#31667c")
		"train":
			return Color("#29282d") if absf(point.z) > 0.415 else Color("#428767")
		"paint_palette":
			if point.y <= 0.28:
				return Color("#ba9667")
			if point.z > 0.0:
				return Color("#3f72a7")
			return Color("#bc4c45") if point.x < -0.12 else Color("#dcb43e")
		"bottomless_espresso_portafilter":
			return Color("#423833") if point.x < -0.02 else Color("#abb8be")
		"cafe_grounds_knock_box":
			if point.y > 0.21 and absf(point.z) < 0.10:
				return Color("#393735")
			return Color("#929fa3")
		"double_pass_heat_lamp_model":
			if point.y > 0.14 and point.y < 0.40 and point.z > -0.18:
				return Color("#ba7959")
			return Color("#777f83")
		"restaurant_fryer_model":
			if point.y > 0.26 and point.z > 0.15 and absf(point.x) < 0.05:
				return Color("#353638")
			if point.y > 0.04 and absf(point.z) < 0.32:
				return Color("#bac1bf")
			return Color("#7d898e")
		"restaurant_bain_marie_model":
			if point.y > 0.19 and absf(point.z) < 0.03:
				return Color("#48494a")
			return Color("#b7c2c3") if point.y > 0.01 and absf(point.z) < 0.42 else Color("#76858b")
		"dual_slush_dispenser_model":
			if point.y > -0.14 and point.y < 0.365 and point.z < 0.34 and absf(point.x) < 0.46:
				return Color("#cc5865") if point.x < 0.0 else Color("#7299c1")
			return Color("#42484d")
		"plate_stack_dispenser_trolley":
			if point.y > 0.27 and Vector2(point.x, point.z).length() < 0.39:
				return Color("#eee8d7")
			if point.y < -0.398:
				return Color("#434748")
			return Color("#81969b")
		"safe_with_open_door_model":
			if point.z > 0.24 and absf(point.y - 0.06) < 0.085 and point.x < 0.29:
				return Color("#bac1be")
			return Color("#667a75") if point.z > 0.07 else Color("#4b5757")
		"rack_key_custody":
			return Color("#acaeaa") if point.z > -0.02 and point.y < 0.29 else Color("#916745")
		"desktop_rubber_stamp_stand":
			if absf(point.y) < 0.19 and Vector2(point.x, point.z).length() > 0.20:
				return Color("#51433b")
			return Color("#b08461")
		"desk_business_card_holder":
			if absf(point.x) < 0.365 and point.y > -0.32 and absf(point.z + 0.10) < 0.14:
				return Color("#eee5ce")
			return Color("#80624c")
		"acrylic_counter_pass_through_tray":
			if point.y < -0.26:
				return Color("#66838c")
			return Color("#a7c7cb")
		"mechanical_tally_counter":
			if point.z > 0.43 and absf(point.x) < 0.33:
				return Color("#383d3a")
			if point.y > 0.26 and point.x > 0.10:
				return Color("#666b6b")
			return Color("#a9b5b9")
		"desk_telephone_switchboard_model":
			if absf(point.x) < 0.32 and point.z > -0.055 and point.y > -0.23:
				return Color("#d2ccad")
			return Color("#596964")
		"executive_desk_pen_socket":
			if point.y > -0.07:
				return Color("#44494b")
			if point.y > -0.30 and absf(point.x) < 0.38:
				return Color("#ad935f")
			return Color("#855d45")
		"receipt_spindle":
			return Color("#aab5bb") if point.y > -0.25 else Color("#62514a")
		"gravity_coin_sorter_model":
			if point.z > 0.34 and point.y > -0.21:
				return Color("#bac8ca")
			if point.y > -0.325 and point.y < 0.24 and absf(point.x) < 0.42 and point.z > -0.07:
				return Color("#82979b")
			return Color("#47585b")
		"banknote_counter_model":
			if point.z > 0.06 and point.y > 0.115 and absf(point.x - 0.17) < 0.14:
				return Color("#384844")
			if point.y < -0.18:
				return Color("#6a7475")
			return Color("#b5b5a6")
		"queue_ticket_dispenser":
			if point.z > 0.427 and absf(point.x) < 0.17 and point.y < -0.16 and point.y > -0.34:
				return Color("#eee4ca")
			return Color("#a65e50") if point.y > -0.35 else Color("#4e5556")
		"upright_paper_shredder_model":
			if point.y > 0.44 and point.x > 0.18 and point.z > 0:
				return Color("#648e69")
			if point.z > 0.20 and point.y < -0.18 and absf(point.x) < 0.37:
				return Color("#59666a")
			return Color("#a5abb0")
		"pouch_laminator":
			if point.z > 0.27:
				return Color("#819093")
			return Color("#4b5255")
		"comb_binding_machine_model":
			if absf(point.x) < 0.36 and absf(point.z) < 0.18 and point.y > -0.12:
				return Color("#aeb6b8")
			return Color("#637977")
		"employee_time_clock_model":
			if point.z > 0.455:
				return Color("#f0e5c7")
			if point.y > 0.23 and absf(point.x) < 0.28:
				return Color("#d6bf94")
			return Color("#687c7e")
		"mechanical_check_protector":
			if point.y > 0.38:
				return Color("#51433a")
			return Color("#87999c") if point.y > -0.22 else Color("#4c5556")
		"hand_crank_mimeograph_model":
			if point.y > 0.24 and absf(point.x) < 0.34:
				return Color("#647476")
			if point.x > 0.415 and point.z > 0.12:
				return Color("#59493d")
			return Color("#a19d87")
		"barista_steaming_pitcher":
			if point.y > 0.28:
				return Color("#ccd4d5")
			return Color("#82979d")
		"bar_bottle_speed_rail":
			if absf(point.x) < 0.29 and absf(point.z) < 0.47 and point.y > -0.37:
				return Color("#566466")
			return Color("#a9b5b9")
		"whipped_cream_siphon":
			if point.y > 0.39:
				return Color("#e0d9c8")
			return Color("#414348") if point.y > 0.15 else Color("#a8b7bd")
		"deli_slicer_model":
			if point.x < -0.27 and point.y > -0.07 and point.z > -0.03:
				return Color("#414746")
			return Color("#bac4c6") if point.y > -0.01 else Color("#76838c")
		"restaurant_ice_flaker_model":
			if point.z > 0.398 and absf(point.x) < 0.31:
				return Color("#3d494e")
			if point.z > 0.25 and absf(point.x) < 0.44:
				return Color("#9fc1c8")
			return Color("#778890")
		"hood_glasswasher_model":
			if absf(point.x) < 0.41 and absf(point.y - 0.211) < 0.03 and point.z > 0.37:
				return Color("#414a4d")
			return Color("#b5c3c6") if point.y > 0.06 else Color("#76868c")
		"salamander_broiler_model":
			if point.y > -0.20 and point.y < -0.12 and absf(point.x) < 0.42:
				return Color("#4b4d4d")
			return Color("#9ea7aa")
		"vacuum_coffee_brewer_model":
			if point.y < -0.37 or point.x > 0.34:
				return Color("#414746")
			if point.y > 0.07:
				return Color("#adc8cc")
			if point.y < -0.08:
				return Color("#a17756")
			return Color("#737d7b")
		"cafe_hopper_grinder_model":
			if point.y > 0.44:
				return Color("#363437")
			if point.y > 0.10:
				return Color("#80624d")
			return Color("#929ca0")
		"spindle_milkshake_mixer_model":
			if point.z > 0.05 and point.y < 0.28:
				return Color("#aebbbd")
			return Color("#52837b")
		"kitchen_order_ticket_rail":
			if absf(point.x) > 0.46:
				return Color("#8f9b9e")
			if point.z > 0.245:
				return Color("#666259")
			return Color("#eee3c5")
		"waffle_iron":
			if point.x > 0.32:
				return Color("#353638")
			if point.y > -0.19 and point.y < -0.05 and absf(point.z) < 0.35 and point.x > -0.42:
				return Color("#555b60")
			return Color("#a8614e")
		"kitchen_scale":
			if point.y > 0.075 and point.z > 0.27 and absf(point.x) < 0.38:
				return Color("#363b39")
			if point.y >= 0.075 and absf(point.x) < 0.46:
				return Color("#b3bfc1")
			return Color("#68837b")
		"toaster":
			if point.x > 0.39 and absf(point.z) < 0.17:
				return Color("#383737")
			if point.y > 0.09:
				return Color("#aeb6ba")
			return Color("#a65c4d")
		"corkscrew":
			return Color("#99704f") if point.y > 0.275 else Color("#abb4bc")
		"can_opener":
			if point.y > 0.12 or point.x < 0.10:
				return Color("#456866")
			return Color("#aeb6ba")
		"balloon_whisk":
			return Color("#90694b") if point.x < -0.12 else Color("#abb8c0")
		"pizza_wheel":
			return Color("#a24e3f") if point.x < 0.05 else Color("#abb8c0")
		"saucepan":
			return Color("#3d3b39") if point.x > 0.04 else Color("#a2afb4")
		"moka_pot":
			if point.x > 0.26 or point.y > 0.40:
				return Color("#363537")
			return Color("#aeb6ba")
		"butter_dish":
			if point.y > 0.24 and absf(point.x) < 0.16 and absf(point.z) < 0.11:
				return Color("#846046")
			if point.y < -0.4 or absf(point.x) > 0.45:
				return Color("#799286")
			return Color("#ede2c9")
		"iron":
			if point.y < -0.26:
				return Color("#a7b2ba")
			return Color("#477c88")
		"clothes_peg":
			if point.x > -0.25 and point.x < 0.01:
				return Color("#a2aab0")
			return Color("#ba8a55")
		"french_press":
			if point.x > 0.18 or point.y < -0.47 or point.y > 0.42:
				return Color("#3d3836")
			if point.y > 0.18:
				return Color("#a7afb4")
			return Color("#a67e64")
		"school_abacus":
			if absf(point.x) >= 0.375 or absf(point.y) >= 0.375:
				return Color("#815737")
			if absf(point.z) < 0.10:
				return Color("#a3a39c")
			return Color("#c89959")
		"hair_dryer":
			if point.x > 0.15 or point.y < -0.32:
				return Color("#34343b")
			return Color("#975260")
		"egg_slicer":
			if point.y > -0.255:
				return Color("#a8b1b8")
			return Color("#ded7c5")
		"push_pin":
			if point.y < -0.005 and Vector2(point.x, point.z).length_squared() < 0.016:
				return Color("#bac1c4")
			return Color("#b85448")
		"splayed_makeup_fan_brush":
			if point.y > 0.145:
				return Color("#ab8473")
			if point.y > -0.035:
				return Color("#b8a382")
			return Color("#4d4247")
		"beekeeping_smoker":
			if point.x > 0.08 and point.y < 0.29:
				return Color("#885f4c")
			return Color("#959c9c")
		"manual_typewriter_model":
			if point.y > 0.14 and absf(point.x) < 0.36 and point.z < -0.37:
				return Color("#e7ddc5")
			if point.y > -0.05 and point.y < 0.075 and absf(point.x) < 0.36 and point.z > -0.02:
				return Color("#b6aaa0")
			return Color("#454c4a")
		"cafe_two_group_espresso_model":
			if point.z > 0.17 and point.y > -0.12 and point.y < 0.17:
				return Color("#383638")
			if point.y < -0.30 or point.z > 0.26:
				return Color("#abb0ab")
			return Color("#79514b")
		"optical_rail_bench_model":
			if point.y > 0.02 and absf(point.x - 0.17) < 0.025:
				return Color("#ebe8d8")
			if point.y > -0.33:
				return Color("#606d73")
			return Color("#a6b0b4")
		"pinhole_camera_obscura":
			if point.z > 0.49 and absf(point.x) < 0.38:
				return Color("#e8e4d7")
			if absf(point.z) > 0.40:
				return Color("#796352")
			return Color("#41434b")
		"newton_rings_apparatus_model":
			if absf(point.y - 0.145) < 0.041 and Vector2(point.x, point.z).length() < 0.35:
				return Color("#b3cbd1")
			if point.y > 0.20:
				return Color("#9c8163")
			return Color("#515d62")
		"crossed_polarizer_stand":
			if point.y > -0.012 and point.z > 0.19:
				return Color("#858d9a")
			if point.y > -0.08 and point.z < -0.15:
				return Color("#474e61")
			return Color("#a4ada8")
		"semicircle_refraction_stage":
			if point.y > 0.02:
				return Color("#adced5")
			if point.y > -0.154 and Vector2(point.x, point.z).length() > 0.34:
				return Color("#394d56")
			return Color("#b9ac8f")
		"concave_mirror_yoke_model":
			if point.y > -0.10 and absf(point.x) < 0.38 and point.z < 0.03:
				return Color("#c6d5dc")
			if point.y > -0.17:
				return Color("#78858a")
			return Color("#4f666b")
		"gridded_light_projection_screen":
			if point.y > -0.08 and point.z > -0.035 and absf(point.x) < 0.46:
				return Color("#59696c")
			if point.y >= -0.115:
				return Color("#e6e2d4")
			return Color("#62807b")
		"tangent_galvanometer_model":
			if point.y > -0.32 and absf(point.z + 0.069) < 0.16 and Vector2(point.x, point.y - 0.069).length() > 0.23:
				return Color("#aa7552")
			if point.y > 0.10 and point.z > 0.03:
				return Color("#c6c7b2")
			return Color("#52676a")
		"graduated_lever_tower":
			if point.z > 0.14 and point.y > 0.08:
				return Color("#514839")
			if absf(point.y - 0.14) < 0.055:
				return Color("#d2b686")
			return Color("#718689")
		"fixed_moving_pulley_tower":
			if absf(point.x) < 0.34 and point.y > -0.34 and point.y < 0.39 and (point.z > -0.09 or point.z < -0.15):
				return Color("#b08858")
			return Color("#728588")
		"inclined_cart_track_model":
			if point.y > 0.216 and point.x < -0.016 and absf(point.z) < 0.35:
				return Color("#b45b48")
			if absf(point.z) > 0.23 and point.y > -0.36:
				return Color("#a7b3b6")
			return Color("#635849")
		"three_direction_force_table":
			if point.y > 0.235:
				return Color("#b88458")
			if point.y > 0.04:
				return Color("#c8ba91")
			return Color("#506c75")
		"ripple_tank_cutaway_model":
			if point.y > 0.28:
				return Color("#78858a")
			if absf(point.x) < 0.35 and absf(point.z) < 0.35 and point.y < -0.07:
				return Color("#79bac3")
			return Color("#566f79")
		"slotted_stroboscope_disk_model":
			if point.y > -0.22 and point.z > -0.115:
				return Color("#b5a387")
			return Color("#444d56")
		"floating_ball_column_model":
			if point.y > 0.01 and point.y < 0.33 and Vector2(point.x, point.z).length() < 0.28:
				return Color("#c47a50")
			if point.y > -0.20:
				return Color("#9eaeb0")
			return Color("#536568")
		"magdeburg_hemispheres_model":
			if absf(point.x) > 0.39:
				return Color("#58686e")
			if absf(point.x) < 0.043 and Vector2(point.y, point.z).length() > 0.44:
				return Color("#adbbb9")
			return Color("#ac7856")
		"maxwell_axle_wheel_frame":
			if absf(point.x) < 0.38 and point.y < 0.08 and point.y > -0.35 and absf(point.z) < 0.315:
				return Color("#ab8155")
			return Color("#75878b")
		"heat_conduction_bar_comparator":
			if point.x > -0.20 and point.y > -0.28 and point.z < -0.215:
				return Color("#b27458")
			if point.x > -0.20 and point.y > -0.28 and point.z > 0.215:
				return Color("#bca165")
			if point.x > -0.20 and point.y > -0.28:
				return Color("#a6b0b4")
			return Color("#556768")
		"leaf_electroscope_model":
			if point.y > 0.38 or (absf(point.x) < 0.17 and absf(point.z) < 0.17 and point.y > -0.34 and point.y < 0.26):
				return Color("#bf9950")
			return Color("#64767a")
		"segmented_white_cane_model":
			if point.y > 0.21:
				return Color("#36383a")
			if point.y < -0.398:
				return Color("#b85448")
			return Color("#e5e2d7")
		"tilting_camera_flash":
			if point.z > 0.36 and point.y > 0.10:
				return Color("#ded7bc")
			return Color("#3d4249")
		"transparent_base_trim_router":
			if point.y < -0.29:
				return Color("#a8c0bd")
			if point.y > 0.27:
				return Color("#3c4849")
			return Color("#51796c")
		"cubic_pyrite_matrix":
			if point.y > 0.01:
				return Color("#ba9d5a")
			return Color("#626360")
		"diver_down_signal_float":
			if point.z > 0.03 and point.y > 0.04:
				return Color("#eee8db")
			if point.y < -0.24 or (point.y > 0.035 and absf(point.z) < 0.05 and point.x > -0.188):
				return Color("#b95145")
			return Color("#6d7476")
		"winter_snow_pusher_model":
			# The narrow upright handle meets the wider scoop at the rear.
			if point.y > -0.17 and absf(point.x) < 0.37:
				return Color("#384957")
			return Color("#d28737")
		"winter_ski_goggles":
			if point.z < -0.24 and absf(point.x) > 0.11 and point.y > -0.14:
				return Color("#c58548")
			return Color("#384352")
		"bike_suspension_fork_model":
			# The two exposed stanchions meet the darker cast lowers.
			if absf(point.x) > 0.23 and point.y > -0.09 and point.y < 0.175:
				return Color("#d0ad60")
			return Color("#343d49")
		"bike_u_lock":
			# The lock housing is deeper than the steel shackle.
			return Color("#4c5868") if absf(point.z) > 0.20 else Color("#abb8c0")
		"bike_chain_whip":
			# The grip is thicker than the steel shaft and links.
			return Color("#48617a") if absf(point.y) > 0.30 else Color("#b4bfc6")
		"bike_brake_lever":
			# The thin lever projects to the right of the handlebar clamp.
			return Color("#b8c2c7") if point.x > -0.14 and absf(point.y) < 0.09 else Color("#475362")
		"bike_chain_breaker":
			# The rigid body is wider than the screw and its handle.
			return Color("#596775") if absf(point.z) > 0.13 else Color("#bac4cb")
		"bike_rear_derailleur":
			# The two rollers have end faces between the cage rails.
			var depth := absf(point.z)
			return Color("#333b47") if depth > 0.17 and depth < 0.20 else Color("#a5afb8")
		"bike_hub":
			# The uncovered steel axle extends past both flanges.
			return Color("#bdc6cb") if absf(point.x) > 0.30 else Color("#4b657e")
		"bike_repair_stand_model":
			# Both clamp jaws sit outside the central support at the top.
			return Color("#454952") if point.y > 0.24 and absf(point.z) > 0.09 else Color("#648897")
		"bike_kickstand":
			# The rubber foot spreads out at the bottom of the metal leg.
			return Color("#454750") if point.y < -0.28 and absf(point.z - 0.11) > 0.14 else Color("#a5b0b8")
		"bike_shoe_cleat":
			# Both fastener heads sit just above the bronze body.
			return Color("#3e4655") if point.y > 0.36 else Color("#9a805c")
		"bike_crankset":
			# The crank arm projects below the steel chainring.
			return Color("#445668") if point.y < -0.08 and point.x > -0.23 else Color("#b5bec2")
		"bike_disc_rotor":
			# The steel braking track surrounds the darker inner carrier.
			return Color("#bec6ca") if Vector2(point.x, point.z).length_squared() > 0.09 else Color("#536277")
		"drop_handlebar":
			# Tape covers both curved grips and leaves the clamp area bare.
			return Color("#bec6cd") if point.y > 0.26 and absf(point.z - 0.25) < 0.07 else Color("#48617a")
		"bike_clip_fender":
			# The metal clip is narrower than the plastic guard.
			return Color("#aeb6bc") if absf(point.x) < 0.26 else Color("#445d71")
		"brush":
			return Color("#c8ad74") if point.x > 0.09 else Color("#8c5940")
		"tape":
			# The inner surface exposes the cardboard core.
			return Color("#b79769") if Vector2(point.x, point.z).length_squared() < 0.10 else Color("#52768f")
		"ruler":
			# The graduation marks are inset from the body's end vertices.
			return Color("#474446") if point.y > 0.32 and absf(point.x) < 0.45 else Color("#c4a878")
		"scissors":
			return Color("#ac5250") if point.x < -0.035 else Color("#bbc3c9")
		"bike_saddle":
			# The exposed rail and clamp sit below the padded saddle.
			return Color("#aeb6bf") if point.y < -0.15 else Color("#454047")
		"bike_spoke_reflector":
			if point.y > 0.16 and absf(point.x) < 0.25:
				return Color("#e49a39")
			return Color("#51555a")
		"bike_bar_end_mirror":
			if point.z > 0.30 and point.y > -0.10:
				return Color("#c6dce5")
			return Color("#50545d")
		"bike_spoked_wheel_model":
			if Vector2(point.x, point.y).length_squared() > 0.219:
				return Color("#36373a")
			return Color("#a3aaaf")
		"rotary_fabric_cutter":
			if point.y > 0.13 and absf(point.z) < 0.08:
				return Color("#aeb6ba")
			return Color("#47667b")
		"stand_bakery_mixer":
			if point.x > -0.11 and point.y > -0.39 and point.y < 0.19:
				return Color("#a5adb0")
			return Color("#aa5650")
		"weather_windsock_model":
			if point.y < -0.07 or (point.x < -0.30 and absf(point.z) < 0.091):
				return Color("#707a7d")
			var axis := Vector3.UP.rotated(Vector3.BACK, Session.Weather.WINDSOCK_ANGLE)
			var distance := (point - Session.Weather.WINDSOCK_CENTER).dot(axis)
			for stripe: Vector2 in Session.Weather.WINDSOCK_STRIPES:
				if distance >= stripe.x - 0.001 and distance <= stripe.y + 0.001:
					return Color("#eee8d8")
			return Color("#b64f43")
		"film_sync_clapperboard":
			if point.z > 0.40 and point.y > -0.23 and point.y < -0.15:
				return Color("#f0e2bf")
			if point.y > 0.145 and absf(point.x) < 0.45:
				return Color("#ae9b7a")
			return Color("#424b51")
		"turntable_record_weight":
			if point.y < -0.15 or point.y > 0.39:
				return Color("#33373b")
			return Color("#a3a9a7")
		"backgammon_case":
			if point.y > -0.18 and absf(point.x) > 0.10 and absf(point.x) < 0.448 and absf(point.z) > 0.14 and absf(point.z) < 0.42:
				return Color("#9f4b39") if (absf(point.x) > 0.275) == (point.z > 0.0) else Color("#e5d1a1")
			return Color("#8e684d")
		"rodent_drinking_bottle":
			if point.y < -0.29:
				return Color("#a5aeb1")
			if point.y < -0.09:
				return Color("#526672")
			return Color("#9dbbb4")
		"capped_postbox_model":
			if point.y < -0.36 or (point.z > 0.41 and point.y > 0.13 and point.y < 0.27):
				return Color("#392f31")
			if point.z > 0.42 and absf(point.y) < 0.12:
				return Color("#d0b680")
			return Color("#a4453d")
		"book_spine_paste_brush":
			if point.y < -0.23:
				return Color("#b39968")
			if point.y < -0.05 and absf(point.x) > 0.19:
				return Color("#9a9d98")
			return Color("#7d5842")
		"kettle_grill_model":
			if point.y > 0.39:
				return Color("#353439")
			if point.y < -0.07:
				return Color("#a5aaab")
			return Color("#794541")
		"ribbed_rolling_suitcase":
			if point.y > 0.38 or point.y < -0.36:
				return Color("#34343c")
			if point.y > 0.17 and point.z < -0.23 and absf(point.x) < 0.22:
				return Color("#a2adb3")
			return Color("#527589")
		"aquarium_hang_on_filter":
			if point.y > 0.36 and point.z < 0.20:
				return Color("#3d4c50")
			if point.z > 0.22:
				return Color("#9ab7b2")
			return Color("#576c70")
		"tripod_survey_prism":
			if point.y > 0.18 and point.z > 0.28:
				return Color("#477589")
			if point.y > 0.15:
				return Color("#c38645")
			return Color("#656d72")
		"tomato_pincushion":
			if point.y > 0.30 and point.x < -0.14:
				return Color("#e8bf60")
			if point.y > 0.21:
				return Color("#57774b")
			return Color("#ae4b46")
		"amateur_refractor":
			if point.x > 0.40 and point.y > 0.14:
				return Color("#415b68")
			if point.y > 0.16 and point.x > -0.37:
				return Color("#deddd2")
			return Color("#626970")
		"model_windmill":
			if point.z > 0.25:
				return Color("#e0cba6")
			if point.y > 0.15:
				return Color("#845347")
			return Color("#b09976")
		"animal_ladybug":
			var center := Vector3(-0.07, -0.02, signf(point.z) * 0.16)
			var radius := (point - center) / Session.Animal.LADYBUG_RADII
			if point.x > 0.32 or (point.y > 0.20 and radius.length_squared() > 1.005):
				return Color("#29252a")
			return base
		"toy_flat_mop":
			if point.y < -0.43:
				return Color("#e2ddcd")
			if point.y > -0.24 and point.y < 0.32:
				return Color("#a3acaf")
			return Color("#467787")
		"bench_vise":
			if point.y > 0.41 or (point.x > 0.41 and absf(point.y) < 0.05):
				return Color("#a3a9aa")
			return Color("#65564e")
		"mini_laptop":
			if point.y > -0.26 and absf(point.x) < 0.44:
				return Color("#335162") if point.z < -0.23 else Color("#313439")
			return Color("#858f98")
		"crt_tv_model":
			if point.z > 0.39 and point.x < 0.20:
				return Color("#374750")
			return Color("#8d674e")
		"desk_lamp":
			if point.y > 0.07 and point.y < 0.10 and point.x > -0.11:
				return Color("#eee0b7")
			return Color("#a47c42")
		"mini_basketball_hoop":
			if point.z < -0.34 and point.y > -0.06:
				return Color("#deddd3")
			if point.y > -0.025:
				return Color("#bf5a36")
			return Color("#d0c3ac")
		"rubber_boot":
			if point.y < -0.40:
				return Color("#313537")
			return Color("#526a53")
		"toy_kick_scooter":
			if point.y < -0.34 or (point.y > 0.37 and absf(point.z) > 0.40):
				return Color("#34343a")
			return Color("#c2813e")
		"toy_hot_air_balloon":
			if point.y < -0.10:
				return Color("#886447")
			if absf(point.x) < 0.17:
				return Color("#e6bc62")
			return Color("#ad4b43")
		"potted_cactus":
			if point.y < -0.29 or (point.y < -0.12 and absf(point.z) > 0.26):
				return Color("#a86147")
			return Color("#52794c")
		"bonsai":
			if point.y < -0.24:
				return Color("#775c4d")
			if point.y > 0.08:
				return Color("#577549")
			return Color("#947255")
		"garden_gnome":
			if point.y > 0.28:
				return Color("#a64839")
			if point.y > -0.08 and absf(point.x) < 0.30:
				return Color("#e6c6a9")
			return Color("#4c667b")
		"toy_trophy":
			return Color("#46382d") if point.y < -0.36 else Color("#d9ad54")
		"toy_pin":
			return Color("#b84b42") if point.y > -0.035 and Vector2(point.x, point.z).length() < 0.18 else Color("#f0e8d8")
		"toy_shuttlecock":
			return Color("#eee9dd") if point.y > -0.19 else Color("#bc9368")
		"teddy_bear":
			return Color("#c29a72") if point.y > 0.43 or (point.y < -0.29 and point.z > 0.42) else Color("#876448")
		"toy_robot":
			if point.y > 0.37 and absf(point.x) < 0.05 and absf(point.z) < 0.06:
				return Color("#d38248")
		"toy_dinosaur":
			return Color("#c4b57a") if point.y < -0.18 else Color("#668e60")
		"toy_giraffe":
			return Color("#8d5434") if point.y < -0.35 or (point.x > 0.30 and point.y > 0.30) else Color("#d6aa59")
		"toy_elephant":
			return Color("#b68e91") if absf(point.z) > 0.39 else Color("#7d8996")
		"toothbrush":
			return Color("#e8e4d8") if point.x > 0.19 and point.y > 0.05 else Color("#528193")
		"pocket_mirror":
			return Color("#b5c6cb") if point.x < 0.15 and point.y > 0.30 else Color("#517178")
		"remote_control":
			if point.y > 0.32:
				return Color("#ab514b") if point.x < -0.26 else Color("#9eaeb7")
			return Color("#3d4953")
		"wall_charger":
			return Color("#b7c3ca") if point.y > 0.20 else Color("#4b535b")
		"calculator":
			if point.y > 0.18:
				return Color("#819e84") if point.x < -0.17 else Color("#d3cdc1")
			return Color("#4c4847")
		"computer_mouse":
			return Color("#b1bbc2") if point.x > 0.16 and point.y > 0.10 and absf(point.z) < 0.12 else Color("#465763")
		"lock":
			return Color("#adb8bd") if point.y > 0.05 else Color("#b99657")
		"spray_bottle":
			return Color("#3d6267") if point.y > 0.18 or point.x > 0.23 else Color("#a5c6b8")
		"travel_kettle":
			return Color("#394149") if point.y > 0.38 else Color("#a3b0b6")
		"light_switch":
			return Color("#b0bfc5") if point.y > 0.135 else Color("#e8e2d5")
		"rubber_stamp":
			return Color("#453f3b") if point.y < -0.22 else Color("#a17551")
		"upturned_wall_sconce":
			return Color("#e6d9ba") if point.y > -0.02 and point.z > -0.25 else Color("#52616e")
		"dual_track_light_model":
			return Color("#414951") if point.y > 0.30 else Color("#d6cbb6")
		"rolled_flexible_led_tape":
			if point.x > 0.32 and point.z < 0.06:
				return Color("#e4e6df")
			return Color("#dbbd75") if point.y > -0.07 else Color("#404854")
		"gobo_pattern_wheel":
			return Color("#b5c3cc") if Vector2(point.x, point.z).length_squared() < 0.16 else Color("#4c5968")
		"stage_gel_filter_frame":
			return Color("#b64163") if absf(point.x) < 0.41 and point.y > -0.24 and point.y < 0.05 and point.z < 0.31 else Color("#414951")
		"fiber_optic_light_spray":
			if point.y > 0.32 and Vector2(point.x, point.z).length_squared() > 0.08:
				return Color("#8de6ed")
			return Color("#8f86b4") if point.y > -0.10 else Color("#404653")
		"bottle_lava_light":
			return Color("#dd6382") if point.z > 0.06 and point.y > -0.20 and point.y < 0.24 else Color("#64628a")
		"loop_handle_chamberstick":
			if point.y > 0.28:
				return Color("#efad52")
			return Color("#ede2bc") if point.y > -0.135 else Color("#87613e")
		"mini_fresnel_stage_spot":
			return Color("#e8d6a5") if point.z > 0.39 else Color("#414951")
		"rotary_wall_dimmer":
			return Color("#53606c") if point.z > -0.13 and absf(point.x) < 0.30 and point.y < 0.25 else Color("#e8e4d7")
		"phone_ring_light":
			var ring_position := Vector2(point.x / 0.96, (point.y - 0.191) / 0.51)
			return Color("#e8e4d7") if point.y >= -0.07 and ring_position.length_squared() > 0.08 else Color("#404750")
		"desktop_plasma_globe":
			return Color("#68549b") if point.y > -0.22 else Color("#30313e")
		"solar_path_light_spike":
			if point.y > 0.41:
				return Color("#344d76")
			if point.y > 0.015 and point.y < 0.24 and Vector2(point.x, point.z).length_squared() < 0.18:
				return Color("#eedfba")
			return Color("#454b50")
		"emergency_exit_luminaire":
			return Color("#e6f4df") if point.z > 0.24 and absf(point.x) < 0.40 and absf(point.y) < 0.39 else Color("#27634a")
		"neon_zigzag_wall_sign":
			return Color("#f9db74") if point.z > -0.14 else Color("#393744")
		"sponge":
			return Color("#4c7550") if point.y > 0.26 else Color("#e0bb51")
		"salt_shaker":
			return Color("#879aa4") if point.y > 0.22 else Color("#efe9db")
		"alarm_clock":
			if point.z > 0.435:
				return Color("#282e34")
			return Color("#eee3c5") if point.z > 0.42 else Color("#526b7a")
		"toy_owl":
			if point.z > 0.36:
				return Color("#e6cca2")
		"toy_crab":
			return Color("#df7952") if point.z > 0.27 and absf(point.x) > 0.28 else Color("#ac493e")
		"toy_submarine":
			if point.y > 0.30 or (point.x > 0.27 and absf(point.z) > 0.35):
				return Color("#b17c42")
		"toy_helicopter":
			if point.y > 0.38 or point.y < -0.32:
				return Color("#384148")
		"toy_tractor":
			if absf(point.z) > 0.35 or point.y < -0.27:
				return Color("#393638")
		"toy_bus":
			if point.y < -0.02 and absf(point.z) > 0.40:
				return Color("#39353a")
		"toy_skate":
			if point.y < 0.06:
				return Color("#655347")
		"toy_guitar":
			if point.x > 0.12:
				return Color("#49342c")
		"toy_turtle":
			return Color("#587440") if point.y > -0.20 and point.x < 0.18 else Color("#92ad64")
		"toy_kite":
			return Color("#b55d52") if point.x > 0.36 else Color("#528ca8")
		"toy_yoyo":
			if absf(point.y) < 0.23 and Vector2(point.x, point.z).length() < 0.25:
				return Color("#777f85")
		"toy_kendama":
			if point.y > 0.21:
				return Color("#b65748")
		"toy_xylophone":
			if point.y > -0.126:
				var bar := clampi(roundi((point.x + 0.42) / 0.14), 0, 6)
				return XYLOPHONE_BAR_COLORS[bar]
		"food_watermelon_slice":
			if point.y < -0.15:
				return Color("#4f793d")
			if point.y > 0.32:
				return Color("#342624")
		"food_strawberry":
			if point.y > 0.275:
				return Color("#527b38")
		"food_grapes":
			if point.y > 0.33:
				return Color("#687341")
		"food_cherries":
			if point.y > 0.09:
				return Color("#55723c")
		"food_carrot":
			if point.y > 0.23:
				return Color("#4d7839")
		"food_burger":
			var radius := Vector2(point.x, point.z).length()
			if radius > 0.495 and point.y >= -0.17 and point.y <= 0.01:
				return Color("#efbd45")
			if radius > 0.46 and point.y >= -0.26 and point.y < -0.06:
				return Color("#79452e")
		"food_taco":
			if point.y > 0.19 and absf(point.z) < 0.15:
				return Color("#64964c")
		"food_fried_egg":
			return Color("#f3ac39") if point.y > -0.10 else Color("#fff3da")
		"food_popsicle":
			if point.z > 0.08 and absf(point.x) < 0.13 and absf(point.y) < 0.25:
				return Color("#c59b6b")
		"food_pineapple":
			if point.y > 0.20:
				return Color("#648744")
		"food_corn":
			if point.y < -0.26 and absf(point.x) > 0.22:
				return Color("#849b50")
		"food_eggplant":
			if point.y > 0.34:
				return Color("#5d7841")
		"headphones":
			if point.y < -0.02 and absf(point.x) < 0.28:
				return Color("#353439")
			return Color("#6a4e42")
		"vinyl_record":
			if point.y > 0.26 and absf(point.x) < 0.18 and absf(point.z) < 0.18:
				return Color("#ba6752")
			return Color("#2d2b2f")
		"kalimba":
			if point.y > 0.42:
				return Color("#a5adb0")
			return Color("#8f6341")
		"rubber_duck":
			if point.x > 0.43 and point.y > 0.0:
				return Color("#cc6230")
			return Color("#edbf4d")
		"toy_penguin":
			if point.y > 0.18 and point.z > 0.44:
				return Color("#d8863d")
			if point.y < 0.17 and point.z > 0.29 and absf(point.x) < 0.30:
				return Color("#ede5d3")
			return Color("#35404a")
		"toy_piano":
			if point.y > 0.38:
				return Color("#24272d")
			if point.y > 0.22 and point.z > -0.05:
				return Color("#f0e9d8")
			return Color("#815037")
		"flashlight":
			if point.x > 0.46:
				return Color("#bacdd0")
		"camera":
			if point.y > 0.40:
				return Color("#aeb6ba")
			if point.z > 0.18:
				return Color("#314957")
			return Color("#373b40")
		"camp_lantern":
			if point.y > -0.36 and point.y < 0.04 and absf(point.x) < 0.37 and absf(point.z) < 0.37:
				return Color("#eadbb0")
			return Color("#4b6155")
		"toy_car":
			if point.y < -0.13 and absf(point.x) > 0.18 and absf(point.z) > 0.26:
				return Color("#292c30")
			if point.y > 0.05 and point.x > -0.39 and point.x < 0.15 and absf(point.z) < 0.34:
				return Color("#a8cbd0")
		"book":
			if point.x < -0.39:
				return base.darkened(0.30)
			if absf(point.y) > 0.39:
				return base.lightened(0.38)
			if absf(point.x) > 0.43 or absf(point.z) > 0.43:
				return Color("#e9dfca")
		"mug":
			if point.x > 0.19:
				return Color("#76503a")
		"banknote":
			if point.y > 0.465 or point.y < -0.365:
				return Color("#446053")
			if point.y > 0.32:
				return Color("#f0d7a3")
		"driver":
			if point.x > 0.0:
				return Color("#a4adb4")
		"pencil":
			if point.x > 0.47:
				return Color("#303338")
			if point.x > 0.315 and point.x < 0.325:
				return Color("#d7ad79")
		"dice":
			return Color("#35312d") if absf(point[point.abs().max_axis_index()]) > 0.475 else Color("#eee4ca")
		"eraser":
			if absf(point.y) > 0.41 or absf(point.z) > 0.41:
				return Color("#59738e")
			return Color("#e7a4aa")
		"rocket":
			if point.y > 0.20:
				return Color("#a53c35")
			if absf(point.x) > 0.29:
				return Color("#53667a")
			return Color("#e0d9c9")
		"glue":
			if point.y > 0.27:
				return Color("#f1a436")
			return Color("#ede5d4")
		"domino":
			if point.y > 0.41:
				return Color("#31302e")
			return Color("#e9dfc6")
		"stapler":
			if point.y < 0.16:
				return Color("#a4adb4")
		"spinning_top":
			if absf(point.x) < 0.15 and absf(point.z) < 0.15 and point.y > 0.0:
				return Color("#c58b54")
			if point.y < 0.0:
				return Color("#30596c")
		"airplane":
			if absf(point.z) > 0.3 or point.y > 0.33:
				return Color("#ba5841")
			return Color("#e8e4d7")
		"drum":
			if point.y > 0.47:
				return Color("#d9c8a9")
			if Vector2(point.x, point.z).length_squared() > 0.1936:
				return Color("#bbc6ca")
		"bottle":
			if point.y >= 0.27 and absf(point.x) < 0.23 and absf(point.z) < 0.23:
				return Color("#e7e1d1")
			return Color("#548879")
	return base

# Keep the detailed mesh for the manifest and held-object preview. An
# item in the room occupies fewer pixels and can use the first simplified mesh.
static func make_room_mesh(detail: ArrayMesh) -> ArrayMesh:
	const DETAIL_TRIANGLE_THRESHOLD := 200
	var arrays := detail.surface_get_arrays(0)
	var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	if indices.size() <= DETAIL_TRIANGLE_THRESHOLD * 3:
		return detail

	var importer := ImporterMesh.new()
	importer.add_surface(Mesh.PRIMITIVE_TRIANGLES, arrays)
	importer.generate_lods(60.0, 25.0, [])
	if importer.get_surface_lod_count(0) == 0:
		return detail

	var simplified := importer.get_surface_arrays(0)
	var material := detail.surface_get_material(0) as StandardMaterial3D
	var required_colors := {}
	if material != null and material.vertex_color_use_as_albedo and arrays[Mesh.ARRAY_COLOR] != null and not arrays[Mesh.ARRAY_COLOR].is_empty():
		var detail_colors: PackedColorArray = arrays[Mesh.ARRAY_COLOR]
		# Vertices that are never indexed do not contribute to the displayed palette.
		for index in indices:
			required_colors[detail_colors[index].to_rgba32()] = true
	for level in importer.get_surface_lod_count(0):
		var lod_indices := importer.get_surface_lod_indices(0, level)
		if not required_colors.is_empty() and not _lod_preserves_colors(required_colors, simplified, lod_indices):
			continue
		simplified[Mesh.ARRAY_INDEX] = lod_indices
		var mesh := ArrayMesh.new()
		mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, simplified)
		mesh.surface_set_material(0, detail.surface_get_material(0))
		return mesh
	return detail

static func _lod_preserves_colors(required_colors: Dictionary, lod: Array, lod_indices: PackedInt32Array) -> bool:
	if lod[Mesh.ARRAY_COLOR] == null:
		return false
	var lod_colors: PackedColorArray = lod[Mesh.ARRAY_COLOR]
	var missing := required_colors.duplicate()
	for index in lod_indices:
		if missing.erase(lod_colors[index].to_rgba32()) and missing.is_empty():
			return true
	return false

# Extrude a flat garment outline in the XZ plane, leaving negative space around sleeves and cuffs.
static func _append_cloth_outline(surface: SurfaceTool, envelope: Vector3, outline: PackedVector2Array, half_depth: float, lift := 0.0) -> void:
	if Geometry2D.is_polygon_clockwise(outline):
		outline.reverse()
	var triangles := Geometry2D.triangulate_polygon(outline)
	var builder := SurfaceTool.new()
	builder.begin(Mesh.PRIMITIVE_TRIANGLES)
	builder.set_smooth_group(-1)
	var upper := PackedVector3Array()
	var lower := PackedVector3Array()
	for point in outline:
		upper.append(Vector3(point.x, lift + half_depth, point.y))
		lower.append(Vector3(point.x, lift - half_depth, point.y))
	for index in range(0, triangles.size(), 3):
		var a := triangles[index]
		var b := triangles[index + 1]
		var c := triangles[index + 2]
		for vertex in [upper[a], upper[b], upper[c], lower[a], lower[c], lower[b]]:
			builder.add_vertex(vertex)
	for index in range(outline.size()):
		var next := (index + 1) % outline.size()
		for vertex in [upper[index], lower[next], upper[next], upper[index], lower[index], lower[next]]:
			builder.add_vertex(vertex)
	builder.generate_normals()
	builder.index()
	_append(surface, builder.commit(), envelope, Vector3.ZERO, Vector3.ONE)

static func _box(surface: SurfaceTool, envelope: Vector3, center: Vector3, scale: Vector3, yaw := 0.0) -> void:
	var primitives: Dictionary = surface.get_meta(&"primitives", {})
	var mesh := primitives.get(&"box") as BoxMesh
	if mesh == null:
		mesh = BoxMesh.new()
		primitives[&"box"] = mesh
	_append(surface, mesh, envelope, center, scale, Basis(Vector3.UP, yaw))

static func _cylinder(surface: SurfaceTool, envelope: Vector3, center: Vector3, scale: Vector3, sides: int, along_x := false, along_z := false) -> void:
	var primitives: Dictionary = surface.get_meta(&"primitives", {})
	var mesh := primitives.get(sides) as CylinderMesh
	if mesh == null:
		mesh = CylinderMesh.new()
		mesh.height = 1.0
		mesh.top_radius = 0.5
		mesh.bottom_radius = 0.5
		mesh.radial_segments = sides
		mesh.rings = 0
		primitives[sides] = mesh
	var rotation := Basis.IDENTITY
	var local_scale := scale
	if along_x:
		rotation = Basis(Vector3.BACK, PI / 2)
		local_scale = Vector3(scale.y, scale.x, scale.z)
	elif along_z:
		rotation = Basis(Vector3.RIGHT, PI / 2)
		local_scale = Vector3(scale.x, scale.z, scale.y)
	_append(surface, mesh, envelope, center, local_scale, rotation)

static func _ring(surface: SurfaceTool, envelope: Vector3, center: Vector3, scale: Vector3) -> void:
	var primitives: Dictionary = surface.get_meta(&"primitives", {})
	var mesh := primitives.get(&"ring") as TorusMesh
	if mesh == null:
		mesh = TorusMesh.new()
		mesh.inner_radius = 0.27
		mesh.outer_radius = 0.5
		mesh.rings = 8
		mesh.ring_segments = 5
		primitives[&"ring"] = mesh
	_append(surface, mesh, envelope, center, scale)

static func _cone(surface: SurfaceTool, envelope: Vector3, center: Vector3, scale: Vector3, along_x := false, upside_down := false) -> void:
	var primitives: Dictionary = surface.get_meta(&"primitives", {})
	var mesh := primitives.get(&"cone") as CylinderMesh
	if mesh == null:
		mesh = CylinderMesh.new()
		mesh.height = 1.0
		mesh.top_radius = 0.0
		mesh.bottom_radius = 0.5
		mesh.radial_segments = 8
		mesh.rings = 0
		primitives[&"cone"] = mesh
	var rotation := Basis.IDENTITY
	var local_scale := scale
	if along_x:
		rotation = Basis(Vector3.BACK, PI / 2 if upside_down else -PI / 2)
		local_scale = Vector3(scale.y, scale.x, scale.z)
	elif upside_down:
		rotation = Basis(Vector3.RIGHT, PI)
	_append(surface, mesh, envelope, center, local_scale, rotation)

static func _append(surface: SurfaceTool, mesh: Mesh, envelope: Vector3, center: Vector3, scale: Vector3, rotation := Basis.IDENTITY) -> void:
	var basis := Basis.from_scale(envelope) * rotation * Basis.from_scale(scale)
	surface.append_from(mesh, 0, Transform3D(basis, center * envelope))
