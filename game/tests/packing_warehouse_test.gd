extends SceneTree

const ItemMeshes = preload("res://art/item_meshes.gd")

func _initialize() -> void:
	call_deferred("_run")

func require(condition: bool, message: String) -> bool:
	if not condition:
		push_error(message)
		quit(1)
	return condition

func _run() -> void:
	root.size = Vector2i(960, 540)
	var game := (load("res://scenes/packing_warehouse.tscn") as PackedScene).instantiate()
	game.save_path = ""
	root.add_child(game)
	await process_frame
	await process_frame
	var inspection := game.get_node("OrderDock/InspectRoom") as Button
	var status_message := game.get_node("OrderDock/StatusToast/StatusMessage") as Label
	var packing_hint := status_message.text
	inspection.pressed.emit()
	if not require(status_message.text.contains("«Ящики»") and status_message.text != packing_hint, "Inspection must tell the player how to return to the hidden crates"):
		return
	inspection.pressed.emit()
	if not require(status_message.text == packing_hint, "Returning to the crates must restore the packing hint"):
		return
	var delivery_feedback := "Фен в ящике 1 · осталось 13"
	game.get_node("OrderDock").show_status(delivery_feedback)
	inspection.pressed.emit()
	if not require(status_message.text == delivery_feedback, "Entering inspection must preserve delivery feedback"):
		return
	inspection.pressed.emit()
	if not require(status_message.text == delivery_feedback, "Leaving inspection must preserve delivery feedback"):
		return
	var second := (load("res://scenes/packing_warehouse.tscn") as PackedScene).instantiate()
	second.save_path = ""
	root.add_child(second)
	var same_resources: bool = second._geometry["push_pin"][0] == game._geometry["push_pin"][0] \
			and second._geometry["push_pin"][1] == game._geometry["push_pin"][1]
	var same_lod: bool = second._item_render._meshes["push_pin"] == game._item_render._meshes["push_pin"]
	second.free()
	if not require(same_resources and same_lod, "A second warehouse must reuse the catalog mesh, shape and room LOD"):
		return
	var spoon_mesh := ItemMeshes.make("spoon", Vector3.ONE, Color("#92999a"))
	for spoon_variant: ArrayMesh in [spoon_mesh, ItemMeshes.make_room_mesh(spoon_mesh)]:
		var vertices: PackedVector3Array = spoon_variant.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
		var floor_height := -INF
		var rim_height := -INF
		for point in vertices:
			if absf(point.x - 0.28) < 0.045 and absf(point.z) < 0.045:
				floor_height = maxf(floor_height, point.y)
			if point.x > 0.15 and absf(point.z) > 0.36:
				rim_height = maxf(rim_height, point.y)
		if not require(is_finite(floor_height) and rim_height - floor_height > 0.20, "Spoon bowl floor must sit below the rim in the detailed mesh and LOD"):
			return
	var train_mesh := ItemMeshes.make("train", Vector3.ONE, Color("#6a8398"))
	for train_variant in [train_mesh, ItemMeshes.make_room_mesh(train_mesh)]:
		var train_arrays: Array = train_variant.surface_get_arrays(0)
		var train_vertices: PackedVector3Array = train_arrays[Mesh.ARRAY_VERTEX]
		var train_colors = train_arrays[Mesh.ARRAY_COLOR]
		var wheels := {}
		if train_colors != null:
			for vertex_index in train_vertices.size():
				var vertex := train_vertices[vertex_index]
				if vertex.y < -0.37 and absf(vertex.z) > 0.42 and train_colors[vertex_index].get_luminance() < 0.24:
					var axle := int(vertex.x > -0.185) + int(vertex.x > 0.125)
					wheels[Vector2i(axle, int(vertex.z > 0.0))] = true
		if not require(wheels.size() == 6, "Toy locomotive must have three dark wheels below the frame on each side"):
			return
	for type in ["jacket", "toy_car", "book", "mug", "banknote", "driver", "pencil", "dice", "eraser", "rocket", "glue", "domino", "stapler", "spinning_top", "airplane", "boat", "watch", "backpack", "bracelet", "sandal", "envelope", "long_spout_oiler", "manual_wheelchair_model", "air_hockey_striker", "rolled_picnic_mat", "yarn_swift_model", "spouted_hair_tint_bowl", "measuring_cup", "drum", "bottle", "whistle", "flashlight", "camera", "camp_lantern", "rubber_duck", "toy_turtle", "toy_penguin", "teddy_bear", "toy_robot", "toy_dinosaur", "toy_giraffe", "toy_elephant", "toy_owl", "toy_crab", "toy_submarine", "toy_helicopter", "toy_tractor", "toy_bus", "toy_skate", "toy_piano", "toy_guitar", "toy_kite", "toy_yoyo", "toy_kendama", "toy_xylophone", "toy_shuttlecock", "toy_trophy", "toy_pin", "headphones", "vinyl_record", "kalimba", "food_watermelon_slice", "food_strawberry", "food_grapes", "food_cherries", "food_carrot", "food_burger", "food_taco", "food_fried_egg", "food_popsicle", "food_pineapple", "food_corn", "food_eggplant", "potted_cactus", "bonsai", "garden_gnome", "mini_basketball_hoop", "rubber_boot", "toy_kick_scooter", "toy_hot_air_balloon", "bench_vise", "mini_laptop", "crt_tv_model", "desk_lamp", "model_windmill", "animal_ladybug", "toy_flat_mop", "tripod_survey_prism", "tomato_pincushion", "amateur_refractor", "kettle_grill_model", "ribbed_rolling_suitcase", "aquarium_hang_on_filter", "rodent_drinking_bottle", "capped_postbox_model", "book_spine_paste_brush", "weather_windsock_model", "turntable_record_weight", "film_sync_clapperboard", "backgammon_case", "bike_spoked_wheel_model", "bike_bar_end_mirror", "bike_spoke_reflector", "scissors", "brush", "ruler", "tape", "paint_palette", "bike_saddle", "bike_clip_fender", "drop_handlebar", "bike_disc_rotor", "bike_crankset", "bike_shoe_cleat", "bike_kickstand", "bike_repair_stand_model", "bike_hub", "bike_rear_derailleur", "bike_chain_breaker", "bike_brake_lever", "bike_chain_whip", "bike_u_lock", "bike_suspension_fork_model", "rotary_fabric_cutter", "stand_bakery_mixer", "cubic_pyrite_matrix", "diver_down_signal_float", "winter_ski_goggles", "winter_snow_pusher_model", "segmented_white_cane_model", "tilting_camera_flash", "transparent_base_trim_router", "splayed_makeup_fan_brush", "beekeeping_smoker", "manual_typewriter_model", "cafe_two_group_espresso_model", "leaf_electroscope_model", "push_pin", "school_abacus", "toothbrush", "pocket_mirror", "remote_control", "wall_charger", "calculator", "computer_mouse", "lock", "spray_bottle", "travel_kettle", "light_switch", "rubber_stamp", "upturned_wall_sconce", "dual_track_light_model", "rolled_flexible_led_tape", "gobo_pattern_wheel", "stage_gel_filter_frame", "fiber_optic_light_spray", "bottle_lava_light", "loop_handle_chamberstick", "mini_fresnel_stage_spot", "rotary_wall_dimmer", "phone_ring_light", "desktop_plasma_globe", "solar_path_light_spike", "emergency_exit_luminaire", "neon_zigzag_wall_sign", "sponge", "salt_shaker", "alarm_clock", "hair_dryer", "egg_slicer", "iron", "clothes_peg", "french_press", "moka_pot", "butter_dish", "balloon_whisk", "pizza_wheel", "saucepan", "corkscrew", "can_opener", "kitchen_scale", "toaster", "waffle_iron", "bottomless_espresso_portafilter", "cafe_grounds_knock_box", "kitchen_order_ticket_rail", "cafe_hopper_grinder_model", "spindle_milkshake_mixer_model", "vacuum_coffee_brewer_model", "double_pass_heat_lamp_model", "restaurant_fryer_model", "salamander_broiler_model", "restaurant_bain_marie_model", "hood_glasswasher_model", "deli_slicer_model", "restaurant_ice_flaker_model", "dual_slush_dispenser_model", "whipped_cream_siphon", "plate_stack_dispenser_trolley", "bar_bottle_speed_rail", "barista_steaming_pitcher", "employee_time_clock_model", "mechanical_check_protector", "hand_crank_mimeograph_model", "upright_paper_shredder_model", "pouch_laminator", "comb_binding_machine_model", "gravity_coin_sorter_model", "banknote_counter_model", "queue_ticket_dispenser", "safe_with_open_door_model", "rack_key_custody", "receipt_spindle", "desktop_rubber_stamp_stand", "desk_business_card_holder", "acrylic_counter_pass_through_tray", "mechanical_tally_counter", "desk_telephone_switchboard_model", "executive_desk_pen_socket", "optical_rail_bench_model", "pinhole_camera_obscura", "newton_rings_apparatus_model", "crossed_polarizer_stand", "semicircle_refraction_stage", "concave_mirror_yoke_model", "gridded_light_projection_screen", "tangent_galvanometer_model", "graduated_lever_tower", "fixed_moving_pulley_tower", "inclined_cart_track_model", "three_direction_force_table", "ripple_tank_cutaway_model", "slotted_stroboscope_disk_model", "floating_ball_column_model", "magdeburg_hemispheres_model", "maxwell_axle_wheel_frame", "heat_conduction_bar_comparator"]:
		var sample := ItemMeshes.make(type, Vector3.ONE, Color("#c34332"))
		var sample_material := sample.surface_get_material(0) as StandardMaterial3D
		var sample_arrays := sample.surface_get_arrays(0)
		var sample_vertices: PackedVector3Array = sample_arrays[Mesh.ARRAY_VERTEX]
		var sample_colors: PackedColorArray = sample_arrays[Mesh.ARRAY_COLOR] if sample_arrays[Mesh.ARRAY_COLOR] != null else PackedColorArray()
		var palette := {}
		for color in sample_colors:
			palette[color.to_html()] = true
		if not require(sample_colors.size() == sample_vertices.size() and palette.size() >= 2 and sample_material.vertex_color_use_as_albedo, "Composite item must render distinct realistic part colors: " + type):
			return
		if type == "banknote":
			var printed_regions := {}
			for index in sample_vertices.size():
				var point := sample_vertices[index]
				if (point.y > 0.475 or point.y < -0.375) and absf(point.x) > 0.06 and sample_colors[index].get_luminance() < 0.45:
					printed_regions[Vector2i(int(point.y > 0), int(point.x > 0))] = true
			if not require(printed_regions.size() == 4, "Banknote must show two dark printed regions on each side"):
				return
		if type == "drum":
			var lugs := {}
			for index in sample_vertices.size():
				var point := sample_vertices[index]
				var radial := Vector2(point.x, point.z)
				if absf(point.y) < 0.35 and radial.length() > 0.44 and sample_colors[index].to_html() == "bbc6caff":
					lugs[posmod(roundi(radial.angle() * 6.0 / TAU), 6)] = true
			if not require(lugs.size() == 6, "Drum must show six metal tension lugs around the shell"):
				return
		if type == "whistle":
			var has_top_opening := false
			var has_mouth_opening := false
			for index in sample_vertices.size():
				if sample_colors[index].get_luminance() >= 0.25:
					continue
				var point := sample_vertices[index]
				has_top_opening = has_top_opening or (point.x > 0.10 and point.x < 0.32 and point.y > 0.20)
				has_mouth_opening = has_mouth_opening or (point.x > 0.496 and absf(point.y) < 0.12)
			if not require(has_top_opening and has_mouth_opening, "Whistle must show a dark window and mouth opening"):
				return
		if type == "domino":
			var pip_quadrants := {}
			var divider_ends := {}
			for index in sample_vertices.size():
				var point := sample_vertices[index]
				if point.y <= 0.48 or sample_colors[index].get_luminance() >= 0.25:
					continue
				if absf(point.x) < 0.03 and absf(point.z) >= 0.4:
					divider_ends[int(point.z > 0.0)] = true
				if absf(point.x) > 0.07 and absf(point.z) > 0.12:
					pip_quadrants[Vector2i(int(point.x > 0.0), int(point.z > 0.0))] = true
			if not require(divider_ends.size() == 2 and pip_quadrants.size() == 4, "Domino must show a central divider and two diagonal pips in each half"):
				return
		if type == "dice":
			var expected_pips := [Vector2i(1, 6), Vector2i(3, 4), Vector2i(2, 5)]
			for axis in 3:
				for side in [1, -1]:
					var pips := {}
					for index in sample_vertices.size():
						var point := sample_vertices[index]
						if point[axis] * side > 0.48 and sample_colors[index].get_luminance() < 0.25:
							var row := roundi(point[(axis + 1) % 3] * 4.0)
							var column := roundi(point[(axis + 2) % 3] * 4.0)
							pips[Vector2i(row, column)] = true
					var expected: int = expected_pips[axis].x if side == 1 else expected_pips[axis].y
					if not require(pips.size() == expected, "Dice face must show %d distinct pips, got %d" % [expected, pips.size()]):
						return
		if type == "paint_palette":
			if not require(palette.has("bc4c45ff") and palette.has("dcb43eff") and palette.has("3f72a7ff"), "Paint palette must show red, yellow and blue dabs"):
				return
		if type == "animal_ladybug":
			var spot_vertices := 0
			for i in sample_vertices.size():
				var point := sample_vertices[i]
				if point.x >= 0.21 or point.y <= 0.20 or sample_colors[i].to_html() != Color("#29252a").to_html():
					continue
				var center := Vector3(-0.07, -0.02, signf(point.z) * 0.16)
				var radius := (point - center) / ItemMeshes.Session.Animal.LADYBUG_RADII
				if not require(radius.length_squared() > 1.005, "Ladybug spot pigment must not bleed onto its shell"):
					return
				spot_vertices += 1
			if not require(spot_vertices >= 36, "Ladybug must retain dark spot vertices"):
				return
		if type == "weather_windsock_model":
			for edge: float in [-0.23, -0.10, 0.10, 0.24]:
				var rim_vertices := 0
				for i in sample_vertices.size():
					var point := sample_vertices[i]
					var distance: float = (point - Vector3(0.042, 0.17, 0)).dot(Vector3.UP.rotated(Vector3.BACK, -1.79))
					if absf(distance - edge) < 0.002 and sample_colors[i].to_html() == Color("#eee8d8").to_html():
						rim_vertices += 1
				if not require(rim_vertices >= 8, "Each windsock stripe edge must have a light ring"):
					return
		if type == "bike_u_lock":
			for index in sample_vertices.size():
				var part_color := Color("#4c5868") if absf(sample_vertices[index].z) > 0.20 else Color("#abb8c0")
				if not require(sample_colors[index].to_rgba32() == part_color.to_rgba32(), "Bicycle lock must distinguish the steel shackle from the housing"):
					return
		var required_colors: Array[Color] = []
		var base_color := Color("#c34332")
		match type:
			"jacket":
				required_colors = [base_color, Color("#7290ad"), Color("#cfa35b")]
			"toy_car":
				required_colors = [Color("#292c30"), Color("#a8cbd0"), base_color]
			"book":
				required_colors = [Color("#e9dfca"), Color("#882e23"), Color("#d98a7f")]
			"mug":
				required_colors = [base_color, Color("#76503a")]
			"banknote":
				required_colors = [base_color, Color("#f0d7a3")]
			"driver":
				required_colors = [base_color, Color("#a4adb4")]
			"pencil":
				required_colors = [base_color, Color("#d7ad79"), Color("#303338")]
			"dice":
				required_colors = [Color("#eee4ca"), Color("#35312d")]
			"eraser":
				required_colors = [Color("#59738e"), Color("#e7a4aa")]
			"rocket":
				required_colors = [Color("#a53c35"), Color("#53667a"), Color("#e0d9c9")]
			"glue":
				required_colors = [Color("#f1a436"), Color("#ede5d4")]
			"domino":
				required_colors = [Color("#31302e"), Color("#e9dfc6")]
			"stapler":
				required_colors = [base_color, Color("#a4adb4")]
			"spinning_top":
				required_colors = [base_color, Color("#c58b54"), Color("#30596c")]
			"airplane":
				required_colors = [Color("#ba5841"), Color("#e8e4d7")]
			"drum":
				required_colors = [base_color, Color("#d9c8a9"), Color("#bbc6ca")]
			"push_pin":
				required_colors = [Color("#bac1c4"), Color("#b85448")]
			"splayed_makeup_fan_brush":
				required_colors = [Color("#ab8473"), Color("#b8a382"), Color("#4d4247")]
			"beekeeping_smoker":
				required_colors = [Color("#885f4c"), Color("#959c9c")]
			"manual_typewriter_model":
				required_colors = [Color("#e7ddc5"), Color("#b6aaa0"), Color("#454c4a")]
			"cafe_two_group_espresso_model":
				required_colors = [Color("#383638"), Color("#abb0ab"), Color("#79514b")]
			"leaf_electroscope_model":
				required_colors = [Color("#bf9950"), Color("#64767a")]
			"segmented_white_cane_model":
				required_colors = [Color("#36383a"), Color("#b85448"), Color("#e5e2d7")]
			"tilting_camera_flash":
				required_colors = [Color("#ded7bc"), Color("#3d4249")]
			"transparent_base_trim_router":
				required_colors = [Color("#a8c0bd"), Color("#3c4849"), Color("#51796c")]
			"cubic_pyrite_matrix":
				required_colors = [Color("#ba9d5a"), Color("#626360")]
			"diver_down_signal_float":
				required_colors = [Color("#eee8db"), Color("#b95145"), Color("#6d7476")]
			"winter_ski_goggles":
				required_colors = [Color("#c58548"), Color("#384352")]
			"winter_snow_pusher_model":
				required_colors = [Color("#d28737"), Color("#384957")]
			"bike_suspension_fork_model":
				required_colors = [Color("#d0ad60"), Color("#343d49")]
			"bike_chain_whip":
				required_colors = [Color("#48617a"), Color("#b4bfc6")]
			"bike_brake_lever":
				required_colors = [Color("#475362"), Color("#b8c2c7")]
			"bike_chain_breaker":
				required_colors = [Color("#596775"), Color("#bac4cb")]
			"bike_rear_derailleur":
				required_colors = [Color("#333b47"), Color("#a5afb8")]
				for height in [-0.02, -0.36]:
					var roller_painted := false
					for index in sample_vertices.size():
						roller_painted = roller_painted or (absf(sample_vertices[index].y - height) < 0.06 and sample_colors[index].to_rgba32() == Color("#333b47").to_rgba32())
					if not require(roller_painted, "Both derailleur rollers must retain the dark material"):
						return
			"bike_hub":
				required_colors = [Color("#4b657e"), Color("#bdc6cb")]
			"bike_repair_stand_model":
				required_colors = [Color("#454952"), Color("#648897")]
			"bike_kickstand":
				required_colors = [Color("#454750"), Color("#a5b0b8")]
			"bike_shoe_cleat":
				required_colors = [Color("#3e4655"), Color("#9a805c")]
			"bike_crankset":
				required_colors = [Color("#445668"), Color("#b5bec2")]
			"bike_disc_rotor":
				required_colors = [Color("#536277"), Color("#bec6ca")]
			"drop_handlebar":
				required_colors = [Color("#48617a"), Color("#bec6cd")]
			"bike_clip_fender":
				required_colors = [Color("#445d71"), Color("#aeb6bc")]
				for fender_mesh: Mesh in [sample, ItemMeshes.make_room_mesh(sample)]:
					var faces := fender_mesh.get_faces()
					var previous_height := INF
					for step in range(-21, 22):
						var z := step * 0.02
						var height := -INF
						for face in range(0, faces.size(), 3):
							var hit: Variant = Geometry3D.segment_intersects_triangle(
								Vector3(0.32, 1, z), Vector3(0.32, -1, z),
								faces[face], faces[face + 1], faces[face + 2])
							if hit != null:
								height = maxf(height, hit.y)
						var continuous := is_inf(previous_height) or absf(height - previous_height) < 0.10
						if not require(is_finite(height) and continuous, "Fender arch must stay continuous in the mesh and room LOD at z = %.2f" % z):
							return
						previous_height = height
			"brush":
				required_colors = [Color("#8c5940"), Color("#c8ad74")]
			"tape":
				required_colors = [Color("#b79769"), Color("#52768f")]
			"ruler":
				required_colors = [Color("#474446"), Color("#c4a878")]
			"scissors":
				required_colors = [Color("#ac5250"), Color("#bbc3c9")]
			"bike_saddle":
				required_colors = [Color("#454047"), Color("#aeb6bf")]
			"bike_spoke_reflector":
				required_colors = [Color("#e49a39"), Color("#51555a")]
			"bike_bar_end_mirror":
				required_colors = [Color("#c6dce5"), Color("#50545d")]
			"bike_spoked_wheel_model":
				required_colors = [Color("#36373a"), Color("#a3aaaf")]
			"rotary_fabric_cutter":
				required_colors = [Color("#aeb6ba"), Color("#47667b")]
			"stand_bakery_mixer":
				required_colors = [Color("#a5adb0"), Color("#aa5650")]
			"weather_windsock_model":
				required_colors = [Color("#707a7d"), Color("#eee8d8"), Color("#b64f43")]
			"film_sync_clapperboard":
				required_colors = [Color("#424b51"), Color("#ae9b7a"), Color("#f0e2bf")]
			"turntable_record_weight":
				required_colors = [Color("#33373b"), Color("#a3a9a7")]
			"backgammon_case":
				required_colors = [Color("#9f4b39"), Color("#e5d1a1"), Color("#8e684d")]
			"rodent_drinking_bottle":
				required_colors = [Color("#a5aeb1"), Color("#526672"), Color("#9dbbb4")]
			"capped_postbox_model":
				required_colors = [Color("#392f31"), Color("#d0b680"), Color("#a4453d")]
			"book_spine_paste_brush":
				required_colors = [Color("#b39968"), Color("#9a9d98"), Color("#7d5842")]
			"kettle_grill_model":
				required_colors = [Color("#353439"), Color("#a5aaab"), Color("#794541")]
			"ribbed_rolling_suitcase":
				required_colors = [Color("#34343c"), Color("#a2adb3"), Color("#527589")]
			"aquarium_hang_on_filter":
				required_colors = [Color("#3d4c50"), Color("#9ab7b2"), Color("#576c70")]
			"tripod_survey_prism":
				required_colors = [Color("#477589"), Color("#c38645"), Color("#656d72")]
			"tomato_pincushion":
				required_colors = [Color("#e8bf60"), Color("#57774b"), Color("#ae4b46")]
			"amateur_refractor":
				required_colors = [Color("#415b68"), Color("#deddd2"), Color("#626970")]
			"model_windmill":
				required_colors = [Color("#e0cba6"), Color("#845347"), Color("#b09976")]
			"animal_ladybug":
				required_colors = [base_color, Color("#29252a")]
			"toy_flat_mop":
				required_colors = [Color("#e2ddcd"), Color("#a3acaf"), Color("#467787")]
			"bench_vise":
				required_colors = [Color("#a3a9aa"), Color("#65564e")]
			"mini_laptop":
				required_colors = [Color("#335162"), Color("#313439"), Color("#858f98")]
			"crt_tv_model":
				required_colors = [Color("#374750"), Color("#8d674e")]
			"desk_lamp":
				required_colors = [Color("#eee0b7"), Color("#a47c42")]
			"mini_basketball_hoop":
				required_colors = [Color("#deddd3"), Color("#bf5a36"), Color("#d0c3ac")]
			"rubber_boot":
				required_colors = [Color("#313537"), Color("#526a53")]
			"toy_kick_scooter":
				required_colors = [Color("#34343a"), Color("#c2813e")]
			"toy_hot_air_balloon":
				required_colors = [Color("#886447"), Color("#e6bc62"), Color("#ad4b43")]
			"potted_cactus":
				required_colors = [Color("#a86147"), Color("#52794c")]
			"bonsai":
				required_colors = [Color("#775c4d"), Color("#577549"), Color("#947255")]
			"garden_gnome":
				required_colors = [Color("#a64839"), Color("#e6c6a9"), Color("#4c667b")]
			"toy_trophy":
				required_colors = [Color("#46382d"), Color("#d9ad54")]
			"toy_pin":
				required_colors = [Color("#f0e8d8"), Color("#b84b42")]
			"toy_shuttlecock":
				required_colors = [Color("#eee9dd"), Color("#bc9368")]
			"teddy_bear":
				required_colors = [Color("#c29a72"), Color("#876448")]
			"toy_robot":
				required_colors = [base_color, Color("#d38248")]
			"toy_dinosaur":
				required_colors = [Color("#668e60"), Color("#c4b57a")]
			"toy_giraffe":
				required_colors = [Color("#8d5434"), Color("#d6aa59")]
			"toy_elephant":
				required_colors = [Color("#b68e91"), Color("#7d8996")]
			"toothbrush":
				required_colors = [Color("#e8e4d8"), Color("#528193")]
			"pocket_mirror":
				required_colors = [Color("#b5c6cb"), Color("#517178")]
			"remote_control":
				required_colors = [Color("#ab514b"), Color("#9eaeb7"), Color("#3d4953")]
			"wall_charger":
				required_colors = [Color("#b7c3ca"), Color("#4b535b")]
			"calculator":
				required_colors = [Color("#819e84"), Color("#d3cdc1"), Color("#4c4847")]
			"computer_mouse":
				required_colors = [Color("#b1bbc2"), Color("#465763")]
			"lock":
				required_colors = [Color("#adb8bd"), Color("#b99657")]
			"spray_bottle":
				required_colors = [Color("#3d6267"), Color("#a5c6b8")]
			"travel_kettle":
				required_colors = [Color("#394149"), Color("#a3b0b6")]
			"light_switch":
				required_colors = [Color("#b0bfc5"), Color("#e8e2d5")]
			"rubber_stamp":
				required_colors = [Color("#453f3b"), Color("#a17551")]
			"upturned_wall_sconce":
				required_colors = [Color("#e6d9ba"), Color("#52616e")]
			"dual_track_light_model":
				required_colors = [Color("#414951"), Color("#d6cbb6")]
			"rolled_flexible_led_tape":
				required_colors = [Color("#e4e6df"), Color("#dbbd75"), Color("#404854")]
			"gobo_pattern_wheel":
				required_colors = [Color("#b5c3cc"), Color("#4c5968")]
			"stage_gel_filter_frame":
				required_colors = [Color("#b64163"), Color("#414951")]
			"fiber_optic_light_spray":
				required_colors = [Color("#8de6ed"), Color("#8f86b4"), Color("#404653")]
			"bottle_lava_light":
				required_colors = [Color("#dd6382"), Color("#64628a")]
			"loop_handle_chamberstick":
				required_colors = [Color("#efad52"), Color("#ede2bc"), Color("#87613e")]
			"mini_fresnel_stage_spot":
				required_colors = [Color("#e8d6a5"), Color("#414951")]
			"rotary_wall_dimmer":
				required_colors = [Color("#53606c"), Color("#e8e4d7")]
			"phone_ring_light":
				required_colors = [Color("#e8e4d7"), Color("#404750")]
			"desktop_plasma_globe":
				required_colors = [Color("#68549b"), Color("#30313e")]
			"solar_path_light_spike":
				required_colors = [Color("#344d76"), Color("#eedfba"), Color("#454b50")]
			"emergency_exit_luminaire":
				required_colors = [Color("#e6f4df"), Color("#27634a")]
			"neon_zigzag_wall_sign":
				required_colors = [Color("#f9db74"), Color("#393744")]
			"sponge":
				required_colors = [Color("#4c7550"), Color("#e0bb51")]
			"salt_shaker":
				required_colors = [Color("#879aa4"), Color("#efe9db")]
			"alarm_clock":
				required_colors = [Color("#282e34"), Color("#eee3c5"), Color("#526b7a")]
			"toy_owl":
				required_colors = [base_color, Color("#e6cca2")]
			"toy_crab":
				required_colors = [Color("#ac493e"), Color("#df7952")]
			"toy_submarine":
				required_colors = [base_color, Color("#b17c42")]
			"toy_helicopter":
				required_colors = [base_color, Color("#384148")]
			"toy_tractor":
				required_colors = [base_color, Color("#393638")]
			"toy_bus":
				required_colors = [base_color, Color("#39353a")]
			"toy_skate":
				required_colors = [base_color, Color("#655347")]
			"toy_guitar":
				required_colors = [base_color, Color("#49342c")]
			"toy_turtle":
				required_colors = [Color("#587440"), Color("#92ad64")]
			"toy_kite":
				required_colors = [Color("#528ca8"), Color("#b55d52")]
			"toy_yoyo":
				required_colors = [base_color, Color("#777f85")]
			"toy_kendama":
				required_colors = [base_color, Color("#b65748")]
			"toy_xylophone":
				required_colors = [base_color, Color("#c9504f"), Color("#dc8b40"), Color("#e8bf4d"),
					Color("#74a350"), Color("#499c9b"), Color("#507dba"), Color("#925eac")]
			"food_watermelon_slice":
				required_colors = [base_color, Color("#4f793d"), Color("#342624")]
			"food_strawberry":
				required_colors = [base_color, Color("#527b38")]
			"food_grapes":
				required_colors = [base_color, Color("#687341")]
			"food_cherries":
				required_colors = [base_color, Color("#55723c")]
			"food_carrot":
				required_colors = [base_color, Color("#4d7839")]
			"food_burger":
				required_colors = [base_color, Color("#efbd45"), Color("#79452e")]
			"food_taco":
				required_colors = [base_color, Color("#64964c")]
			"food_fried_egg":
				required_colors = [Color("#f3ac39"), Color("#fff3da")]
			"food_popsicle":
				required_colors = [base_color, Color("#c59b6b")]
			"food_pineapple":
				required_colors = [base_color, Color("#648744")]
			"food_corn":
				required_colors = [base_color, Color("#849b50")]
			"food_eggplant":
				required_colors = [base_color, Color("#5d7841")]
			"headphones":
				required_colors = [Color("#353439"), Color("#6a4e42")]
			"vinyl_record":
				required_colors = [Color("#ba6752"), Color("#2d2b2f")]
			"kalimba":
				required_colors = [Color("#a5adb0"), Color("#8f6341")]
			"rubber_duck":
				required_colors = [Color("#cc6230"), Color("#edbf4d")]
			"toy_penguin":
				required_colors = [Color("#d8863d"), Color("#ede5d3"), Color("#35404a")]
			"toy_piano":
				required_colors = [Color("#24272d"), Color("#f0e9d8"), Color("#815037")]
			"flashlight":
				required_colors = [Color("#bacdd0")]
			"camera":
				required_colors = [Color("#aeb6ba"), Color("#314957"), Color("#373b40")]
			"camp_lantern":
				required_colors = [Color("#eadbb0"), Color("#4b6155")]
			"measuring_cup":
				required_colors = [Color("#324d58"), Color("#c6d9d4")]
				for variant: ArrayMesh in [sample, ItemMeshes.make_room_mesh(sample)]:
					var arrays := variant.surface_get_arrays(0)
					var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
					var colors: PackedColorArray = arrays[Mesh.ARRAY_COLOR]
					var scale_levels := {}
					for index: int in arrays[Mesh.ARRAY_INDEX]:
						if colors[index].to_rgba32() == Color("#324d58").to_rgba32():
							scale_levels[roundi((vertices[index].y + 0.30) * 5.0)] = true
					if not require(scale_levels.has(0) and scale_levels.has(1) and scale_levels.has(2), "Measuring cup must show three indexed graduations in both meshes"):
						return
			"bracelet":
				required_colors = [Color("#a64b51"), Color("#b4c6cf")]
				for index in sample_vertices.size():
					var expected_color: Color = required_colors[0] if absf(sample_vertices[index].y) > 0.3 else required_colors[1]
					if not require(sample_colors[index].to_rgba32() == expected_color.to_rgba32(), "Bracelet pendant must stand out from its band"):
						return
			"spouted_hair_tint_bowl":
				required_colors = [Color("#303c48"), Color("#c34332")]
				var grip_vertices := 0
				for index in sample_vertices.size():
					var point := sample_vertices[index]
					var grip := absf(point.x + 0.481) < 0.001 or absf(point.x + 0.187) < 0.001
					var expected_color: Color = required_colors[0] if grip else required_colors[1]
					if not require(sample_colors[index].to_rgba32() == expected_color.to_rgba32(), "Hair tint bowl grip must stand out from its bowl and spout"):
						return
					grip_vertices += int(grip)
				if not require(grip_vertices > 0, "Hair tint bowl must retain grip vertices"):
					return
			"yarn_swift_model":
				required_colors = [Color("#3f5260"), Color("#c09868")]
				for index in sample_vertices.size():
					var point := sample_vertices[index]
					if point.y < -0.46 and not require(sample_colors[index].to_rgba32() == Color("#3f5260").to_rgba32(), "Yarn swift foot must read as dark metal"):
						return
					if maxf(absf(point.x), absf(point.z)) > 0.36 and not require(sample_colors[index].to_rgba32() == Color("#c09868").to_rgba32(), "Yarn swift arms must read as warm wood"):
						return
			"rolled_picnic_mat":
				required_colors = [Color("#4f9290"), Color("#bf793d")]
				var strap_sides := {}
				for index in sample_vertices.size():
					var point := sample_vertices[index]
					if sample_colors[index].to_rgba32() == Color("#bf793d").to_rgba32():
						strap_sides[int(signf(point.x))] = true
						if not require(absf(absf(point.x) - 0.26) < 0.05, "Picnic mat strap color must stay on the straps"):
							return
				if not require(strap_sides.has(-1) and strap_sides.has(1), "Picnic mat must show both retention straps"):
					return
			"air_hockey_striker":
				required_colors = [Color("#cf4e45"), Color("#3f6957")]
				for index in sample_vertices.size():
					var point := sample_vertices[index]
					if point.y > 0.15 and not require(sample_colors[index].to_rgba32() == Color("#cf4e45").to_rgba32(), "Air hockey striker handle must be red"):
						return
					if Vector2(point.x, point.z).length() > 0.47 and not require(sample_colors[index].to_rgba32() == Color("#3f6957").to_rgba32(), "Air hockey striker base must remain dark green"):
						return
			"manual_wheelchair_model":
				required_colors = [Color("#3b586e"), Color("#30343b"), Color("#a9b5b8")]
				for index in sample_vertices.size():
					var point := sample_vertices[index]
					if point.y > 0.41 and point.y < 0.42:
						if not require(sample_colors[index].to_rgba32() == Color("#3b586e").to_rgba32(), "Wheelchair backrest needs blue upholstery"):
							return
					elif absf(point.x) > 0.39 and absf(point.x) < 0.41:
						if not require(sample_colors[index].to_rgba32() == Color("#30343b").to_rgba32(), "Wheelchair rear wheels need dark rubber rims"):
							return
			"long_spout_oiler":
				required_colors = [Color("#ac5141"), Color("#aebfc2")]
				for index in sample_vertices.size():
					var point := sample_vertices[index]
					if point.y < -0.45 and not require(sample_colors[index].to_rgba32() == Color("#ac5141").to_rgba32(), "Oiler tank must be enamel red"):
						return
					if point.x > 0.35 and not require(sample_colors[index].to_rgba32() == Color("#aebfc2").to_rgba32(), "Oiler spout tip must be bare metal"):
						return
			"envelope":
				required_colors = [Color("#8e3841"), Color("#f5dfb8"), Color("#cba77e")]
				var seal_count := 0
				var flap_count := 0
				for index in sample_vertices.size():
					var point := sample_vertices[index]
					if point.y > 0.4:
						if not require(sample_colors[index].to_rgba32() == Color("#8e3841").to_rgba32(), "Envelope seal must be red"):
							return
						seal_count += 1
					elif point.y > 0.3 and point.z < -0.4:
						if not require(sample_colors[index].to_rgba32() == Color("#f5dfb8").to_rgba32(), "Envelope flap must be light paper"):
							return
						flap_count += 1
				if not require(seal_count > 0 and flap_count > 0, "Envelope must retain the raised seal and flap"):
					return
			"sandal":
				required_colors = [Color("#c6a47b"), Color("#874941")]
				for index in sample_vertices.size():
					var expected_color: Color = required_colors[0] if sample_vertices[index].y < -0.17 else required_colors[1]
					if not require(sample_colors[index].to_rgba32() == expected_color.to_rgba32(), "Sandal needs a light sole and darker straps"):
						return
			"backpack":
				required_colors = [Color("#4f7479"), Color("#d59558"), Color("#373642")]
			"watch":
				required_colors = [Color("#38464c"), Color("#8e9da2"), Color("#f4dfb6"), Color("#39323c")]
			"boat":
				required_colors = [Color("#31667c"), Color("#f0e2c9")]
			"bottle":
				required_colors = [Color("#e7e1d1"), Color("#548879")]
			"school_abacus":
				required_colors = [Color("#815737"), Color("#a3a39c"), Color("#c89959")]
			"hair_dryer":
				required_colors = [Color("#34343b"), Color("#975260")]
			"egg_slicer":
				required_colors = [Color("#a8b1b8"), Color("#ded7c5")]
			"iron":
				required_colors = [Color("#a7b2ba"), Color("#477c88")]
			"clothes_peg":
				required_colors = [Color("#a2aab0"), Color("#ba8a55")]
			"french_press":
				required_colors = [Color("#3d3836"), Color("#a7afb4"), Color("#a67e64")]
			"moka_pot":
				required_colors = [Color("#363537"), Color("#aeb6ba")]
			"butter_dish":
				required_colors = [Color("#846046"), Color("#799286"), Color("#ede2c9")]
				for index in sample_vertices.size():
					var vertex := sample_vertices[index]
					if vertex.y > 0.28 and absf(vertex.x) > 0.3:
						if not require(sample_colors[index].to_html() == Color("#ede2c9").to_html(), "The upper corners of the ceramic lid must stay cream"):
							return
			"balloon_whisk":
				required_colors = [Color("#90694b"), Color("#abb8c0")]
			"pizza_wheel":
				required_colors = [Color("#a24e3f"), Color("#abb8c0")]
			"saucepan":
				required_colors = [Color("#3d3b39"), Color("#a2afb4")]
			"corkscrew":
				required_colors = [Color("#99704f"), Color("#abb4bc")]
			"can_opener":
				required_colors = [Color("#456866"), Color("#aeb6ba")]
			"kitchen_scale":
				required_colors = [Color("#363b39"), Color("#b3bfc1"), Color("#68837b")]
			"toaster":
				required_colors = [Color("#383737"), Color("#aeb6ba"), Color("#a65c4d")]
			"waffle_iron":
				required_colors = [Color("#353638"), Color("#555b60"), Color("#a8614e")]
			"bottomless_espresso_portafilter":
				required_colors = [Color("#423833"), Color("#abb8be")]
			"cafe_grounds_knock_box":
				required_colors = [Color("#393735"), Color("#929fa3")]
			"kitchen_order_ticket_rail":
				required_colors = [Color("#8f9b9e"), Color("#666259"), Color("#eee3c5")]
				var front_corners := 0
				for index in sample_vertices.size():
					var vertex := sample_vertices[index]
					if absf(vertex.x) > 0.49 and vertex.z > 0:
						front_corners += 1
						if not require(sample_colors[index].to_html() == Color("#8f9b9e").to_html(), "Front rail corners must use the metal color"):
							return
				if not require(front_corners >= 4, "Expected four front rail corners"):
					return
			"cafe_hopper_grinder_model":
				required_colors = [Color("#363437"), Color("#80624d"), Color("#929ca0")]
			"spindle_milkshake_mixer_model":
				required_colors = [Color("#aebbbd"), Color("#52837b")]
			"vacuum_coffee_brewer_model":
				required_colors = [Color("#414746"), Color("#adc8cc"), Color("#a17756"), Color("#737d7b")]
			"double_pass_heat_lamp_model":
				required_colors = [Color("#ba7959"), Color("#777f83")]
			"restaurant_fryer_model":
				required_colors = [Color("#353638"), Color("#bac1bf"), Color("#7d898e")]
			"salamander_broiler_model":
				required_colors = [Color("#4b4d4d"), Color("#9ea7aa")]
			"restaurant_bain_marie_model":
				required_colors = [Color("#48494a"), Color("#b7c2c3"), Color("#76858b")]
			"hood_glasswasher_model":
				required_colors = [Color("#414a4d"), Color("#b5c3c6"), Color("#76868c")]
			"deli_slicer_model":
				required_colors = [Color("#414746"), Color("#bac4c6"), Color("#76838c")]
			"restaurant_ice_flaker_model":
				required_colors = [Color("#3d494e"), Color("#9fc1c8"), Color("#778890")]
			"dual_slush_dispenser_model":
				required_colors = [Color("#cc5865"), Color("#7299c1"), Color("#42484d")]
			"whipped_cream_siphon":
				required_colors = [Color("#e0d9c8"), Color("#414348"), Color("#a8b7bd")]
			"plate_stack_dispenser_trolley":
				required_colors = [Color("#eee8d7"), Color("#434748"), Color("#81969b")]
			"bar_bottle_speed_rail":
				required_colors = [Color("#566466"), Color("#a9b5b9")]
			"barista_steaming_pitcher":
				required_colors = [Color("#ccd4d5"), Color("#82979d")]
			"employee_time_clock_model":
				required_colors = [Color("#f0e5c7"), Color("#d6bf94"), Color("#687c7e")]
			"mechanical_check_protector":
				required_colors = [Color("#51433a"), Color("#87999c"), Color("#4c5556")]
			"hand_crank_mimeograph_model":
				required_colors = [Color("#647476"), Color("#59493d"), Color("#a19d87")]
			"upright_paper_shredder_model":
				required_colors = [Color("#648e69"), Color("#59666a"), Color("#a5abb0")]
			"pouch_laminator":
				required_colors = [Color("#819093"), Color("#4b5255")]
			"comb_binding_machine_model":
				required_colors = [Color("#aeb6b8"), Color("#637977")]
			"gravity_coin_sorter_model":
				required_colors = [Color("#bac8ca"), Color("#82979b"), Color("#47585b")]
			"banknote_counter_model":
				required_colors = [Color("#384844"), Color("#6a7475"), Color("#b5b5a6")]
			"queue_ticket_dispenser":
				required_colors = [Color("#eee4ca"), Color("#a65e50"), Color("#4e5556")]
			"safe_with_open_door_model":
				required_colors = [Color("#bac1be"), Color("#667a75"), Color("#4b5757")]
			"rack_key_custody":
				required_colors = [Color("#acaeaa"), Color("#916745")]
			"receipt_spindle":
				required_colors = [Color("#aab5bb"), Color("#62514a")]
			"desktop_rubber_stamp_stand":
				required_colors = [Color("#51433b"), Color("#b08461")]
			"desk_business_card_holder":
				required_colors = [Color("#eee5ce"), Color("#80624c")]
			"acrylic_counter_pass_through_tray":
				required_colors = [Color("#66838c"), Color("#a7c7cb")]
			"mechanical_tally_counter":
				required_colors = [Color("#383d3a"), Color("#666b6b"), Color("#a9b5b9")]
			"desk_telephone_switchboard_model":
				required_colors = [Color("#d2ccad"), Color("#596964")]
			"executive_desk_pen_socket":
				required_colors = [Color("#44494b"), Color("#ad935f"), Color("#855d45")]
			"optical_rail_bench_model":
				required_colors = [Color("#ebe8d8"), Color("#606d73"), Color("#a6b0b4")]
			"pinhole_camera_obscura":
				required_colors = [Color("#e8e4d7"), Color("#796352"), Color("#41434b")]
			"newton_rings_apparatus_model":
				required_colors = [Color("#b3cbd1"), Color("#9c8163"), Color("#515d62")]
			"crossed_polarizer_stand":
				required_colors = [Color("#858d9a"), Color("#474e61"), Color("#a4ada8")]
			"semicircle_refraction_stage":
				required_colors = [Color("#adced5"), Color("#394d56"), Color("#b9ac8f")]
			"concave_mirror_yoke_model":
				required_colors = [Color("#c6d5dc"), Color("#78858a"), Color("#4f666b")]
			"gridded_light_projection_screen":
				required_colors = [Color("#59696c"), Color("#e6e2d4"), Color("#62807b")]
			"tangent_galvanometer_model":
				required_colors = [Color("#aa7552"), Color("#c6c7b2"), Color("#52676a")]
			"graduated_lever_tower":
				required_colors = [Color("#514839"), Color("#d2b686"), Color("#718689")]
			"fixed_moving_pulley_tower":
				required_colors = [Color("#b08858"), Color("#728588")]
			"inclined_cart_track_model":
				required_colors = [Color("#b45b48"), Color("#a7b3b6"), Color("#635849")]
			"three_direction_force_table":
				required_colors = [Color("#b88458"), Color("#c8ba91"), Color("#506c75")]
			"ripple_tank_cutaway_model":
				required_colors = [Color("#78858a"), Color("#79bac3"), Color("#566f79")]
			"slotted_stroboscope_disk_model":
				required_colors = [Color("#b5a387"), Color("#444d56")]
			"floating_ball_column_model":
				required_colors = [Color("#c47a50"), Color("#9eaeb0"), Color("#536568")]
			"magdeburg_hemispheres_model":
				required_colors = [Color("#58686e"), Color("#adbbb9"), Color("#ac7856")]
			"maxwell_axle_wheel_frame":
				required_colors = [Color("#ab8155"), Color("#75878b")]
			"heat_conduction_bar_comparator":
				required_colors = [Color("#b27458"), Color("#bca165"), Color("#a6b0b4"), Color("#556768")]
		for expected_color in required_colors:
			if not require(palette.has(expected_color.to_html()), "Composite item part must use its intended color: " + type):
				return
	var order: Dictionary = game._session.orders[0]
	if not require(game.Session.CATALOG.size() == game.Session.ITEM_COUNT, "The playable catalog must contain exactly 1000 modeled types"):
		return
	var types := {}
	var names := {}
	var silhouettes := {}
	var material_colors := {}
	var lod_color_probe := false
	for entry: Dictionary in game.Session.CATALOG:
		var mesh: Mesh = game._geometry[entry.type][0]
		var envelope := AABB(-entry.size_m * 0.5, entry.size_m).grow(0.001)
		if not require(envelope.encloses(mesh.get_aabb()), "Model must fit catalog dimensions: " + entry.type):
			return
		var bounds := mesh.get_aabb()
		if not require(bounds.has_volume(), "Empty geometry: " + entry.type):
			return
		var material := mesh.surface_get_material(0) as StandardMaterial3D
		if not require(material != null, "Every item must use a visible physical-material color: " + entry.type):
			return
		var arrays := mesh.surface_get_arrays(0)
		var vertex_colors: PackedColorArray = arrays[Mesh.ARRAY_COLOR] if arrays[Mesh.ARRAY_COLOR] != null else PackedColorArray()
		if vertex_colors.is_empty():
			material_colors[material.albedo_color.to_html()] = true
		else:
			for vertex_color in vertex_colors:
				material_colors[vertex_color.to_html()] = true
		var vertices: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
		var indices: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
		if material.vertex_color_use_as_albedo:
			var room_mesh := ItemMeshes.make_room_mesh(mesh)
			var room_arrays := room_mesh.surface_get_arrays(0)
			var room_vertices: PackedVector3Array = room_arrays[Mesh.ARRAY_VERTEX]
			var room_colors: PackedColorArray = room_arrays[Mesh.ARRAY_COLOR]
			var batch_colors: PackedColorArray = game._item_render._meshes[entry.type].surface_get_arrays(0)[Mesh.ARRAY_COLOR]
			if not require(room_vertices == vertices and room_colors == vertex_colors, "Room LOD must preserve the source positions and their pigments: " + entry.type):
				return
			if not require(batch_colors == room_colors, "Room batching must preserve every painted part: " + entry.type):
				return
			if room_mesh != mesh:
				var room_indices: PackedInt32Array = room_arrays[Mesh.ARRAY_INDEX]
				var indexed_palette := {}
				for vertex_index in room_indices:
					indexed_palette[room_colors[vertex_index].to_rgba32()] = true
				for vertex_index in indices:
					if not require(indexed_palette.has(vertex_colors[vertex_index].to_rgba32()), "Room LOD triangles must retain every source pigment: " + entry.type):
						return
				lod_color_probe = true
		var normalized := PackedVector3Array()
		for vertex: Vector3 in vertices:
			normalized.append(((vertex - bounds.position) / bounds.size).snapped(Vector3.ONE * 0.0001))
		if not indices.is_empty():
			var rendered_positions := {}
			for index in indices:
				rendered_positions[normalized[index]] = true
			for position in normalized:
				if not require(rendered_positions.has(position), "Unindexed geometry part is invisible: " + entry.type):
					return
		var outline := hash(normalized)
		if not require(not types.has(entry.type) and not names.has(entry.name), "Duplicate catalog identity: " + entry.type):
			return
		if not require(not silhouettes.has(outline), "Identical normalized geometry: %s and %s" % [entry.type, silhouettes.get(outline)]):
			return
		types[entry.type] = true
		names[entry.name] = true
		silhouettes[outline] = entry.type
	if not require(material_colors.size() >= 40, "Material palette must give the 1000 models varied natural colors"):
		return
	if not require(lod_color_probe, "At least one detailed item must generate a lower-detail mesh while preserving color"):
		return
	for cell in game._item_render._cells:
		var expected := PackedColorArray()
		for body: RigidBody3D in game._item_render._cells[cell].values():
			var type: String = body.get_meta("item_type")
			expected.append_array(game._item_render._meshes[type].surface_get_arrays(0)[Mesh.ARRAY_COLOR])
		var visual: MeshInstance3D = game._item_render._cell_meshes[cell]
		var merged: PackedColorArray = visual.mesh.surface_get_arrays(0)[Mesh.ARRAY_COLOR]
		var material := visual.mesh.surface_get_material(0) as StandardMaterial3D
		if not require(merged == expected and material != null and material.vertex_color_use_as_albedo and material.vertex_color_is_srgb, "Rendered cell must preserve each item's pigments through merging: " + str(cell)):
			return

	var wanted: RigidBody3D
	var wanted_type := ""
	var bad: RigidBody3D
	var count := 0
	var zones := {}
	for body in game.get_children():
		if not body.has_meta("item_id"):
			continue
		count += 1
		zones[body.get_meta("room_zone")] = true
		if order.required.has(body.get_meta("item_type")):
			wanted = body
			wanted_type = body.get_meta("item_type")
		else:
			bad = body
	if not require(count == 1000 and zones.size() == 6 and wanted != null and bad != null, "Gameplay must contain matching and mismatched bodies in the heap"):
		return
	for frame in range(240):
		await physics_frame
	var hidden := 0
	var world := game.get_world_3d() as World3D
	for body in game.get_children():
		if not body.has_meta("item_id"):
			continue
		var point: Vector3 = body.global_position
		var ray := PhysicsRayQueryParameters3D.create(point + Vector3.UP * 5, point)
		var hit := world.direct_space_state.intersect_ray(ray)
		if hit.get("collider") is RigidBody3D and hit.collider != body:
			hidden += 1
	if not require(hidden >= 150, "The playable heap must keep at least 150 bodies covered, got %d" % hidden):
		return
	print("PASS: %d catalog bodies covered in the playable heap" % hidden)
	var initial: int = game._fulfillment.remaining(1)
	var dock := game.get_node("OrderDock")
	var icons: Dictionary = dock._item_icons
	if not require(icons.size() == game.Session.CATALOG.size() and icons[order.required.keys()[0]].atlas == icons[wanted_type].atlas, "Catalog thumbnails share a single 3D atlas"):
		return
	var drop: Vector2 = dock._buttons[1].get_global_rect().get_center()
	if not require(dock._buttons[1].size.x >= 150 and absf(drop.x - 480) <= 2, "Larger open box stays centered"):
		return
	bad.position = Vector3(5.1, 0.6, 0.0)
	game._index_resting(bad)
	game._rejection_random.seed = 17
	game.item_released.emit(bad, drop)
	await physics_frame
	await physics_frame
	if not require(bad.linear_velocity.x < -2.5, "An item rejected at the right boundary must bounce toward the heap"):
		return
	var rejection: PanelContainer = dock._rejection_panel as PanelContainer
	var rejection_text: Label = rejection.get_node("Message") as Label if rejection != null else null
	if not require(not bad.is_queued_for_deletion() and game._fulfillment.remaining(1) == initial, "Wrong type must stay in the warehouse without changing the order"):
		return
	if not require(rejection.visible and rejection_text.text.contains("не нужна") and not bad.freeze and bad.linear_velocity.y > 0.0 and game._moving.has(bad.get_instance_id()), "Wrong type must show a centered rejection and bounce back into active physics"):
		return
	for frame in range(8):
		await physics_frame
	if not require(bad.position.x < 4.9 and game._heap_bodies.has(bad), "The rejected item must move back into the room while remaining playable"):
		return
	var reached_heap := false
	for frame in range(60):
		await physics_frame
		if absf(bad.position.x) <= 2.4 and absf(bad.position.z) <= 1.6:
			reached_heap = true
			break
	if not require(reached_heap, "The rejected item must reach the heap from the right boundary"):
		return
	await create_timer(3.0).timeout
	if not require(not rejection.visible, "The outlined rejection message must dissolve after the bounce"):
		return
	# Exercise a drop over the pile separately from the boundary-direction check.
	bad.freeze = true
	bad.position = Vector3(0, 0.9, 0)
	bad.contact_monitor = true
	bad.max_contacts_reported = 8
	game._rejection_random.seed = 24
	game._index_resting(bad)
	game.item_released.emit(bad, drop)
	var touched_catalog_item := false
	var peak_active := 0
	for frame in range(180):
		await physics_frame
		peak_active = maxi(peak_active, game._moving.size())
		for collider in bad.get_colliding_bodies():
			if collider is RigidBody3D and collider.has_meta("item_id"):
				touched_catalog_item = true
	if not require(touched_catalog_item and peak_active <= game.MAX_ACTIVE_BODIES and game._fulfillment.remaining(1) == initial, "Rejected item must contact the heap inside the physics budget without changing the order"):
		return
	print("PASS: rejected item contacted the heap, peak active bodies: ", peak_active)
	bad.contact_monitor = false
	game.item_released.emit(wanted, Vector2(638, 200))
	if not require(not wanted.is_queued_for_deletion() and game._fulfillment.remaining(1) == initial, "Dropping outside the box must leave the item on the floor"):
		return
	wanted.freeze = true
	wanted.position = Vector3(3.35, 0.8, -1.0)
	var camera := game.get_node("Camera3D") as Camera3D
	for frame in range(3):
		await physics_frame
	# The real screen release must respect the visible edge of the active crate.
	var active_rect: Rect2 = dock._buttons[1].get_global_rect().intersection(dock._queue.get_global_rect())
	var edge := Vector2(active_rect.get_center().x, active_rect.position.y)
	var inactive: Vector2 = dock._buttons[2].get_global_rect().get_center()
	if not require(dock._queue.get_global_rect().has_point(inactive) and dock._buttons[2].get_global_rect().has_point(inactive), "Inactive crate must be visible for the drop check"):
		return
	for outside: Vector2 in [edge - Vector2(0, 0.5), inactive]:
		var outside_press := InputEventScreenTouch.new()
		outside_press.position = camera.unproject_position(wanted.position)
		outside_press.pressed = true
		root.push_input(outside_press)
		for frame in range(3):
			await physics_frame
		if not require(game._grabbed == wanted, "Boundary check must start from a real grab"):
			return
		var outside_release := InputEventScreenTouch.new()
		outside_release.position = outside
		root.push_input(outside_release)
		if not require(game._grabbed == null and game._heap_bodies.has(wanted) and game._deliveries.is_empty()
				and game._fulfillment.remaining(1) == initial and game._packed[1].is_empty(),
				"Releasing above the active boundary or on an inactive crate must not pack the item"):
			return
		wanted.freeze = true
		wanted.position = Vector3(3.35, 0.8, -1.0)
		wanted.linear_velocity = Vector3.ZERO
		wanted.angular_velocity = Vector3.ZERO
		await physics_frame
		await physics_frame
	var neighbor := bad
	neighbor.freeze = true
	neighbor.position = wanted.position + Vector3(0.45, 0, 0)
	game._index_resting(neighbor)
	game.measure_gameplay()
	game._measure_start = Time.get_ticks_usec()
	var point := camera.unproject_position(wanted.position)
	var canceled := InputEventScreenTouch.new()
	canceled.position = point
	canceled.pressed = true
	root.push_input(canceled)
	canceled = InputEventScreenTouch.new()
	canceled.position = point
	canceled.canceled = true
	root.push_input(canceled)
	await physics_frame
	if not require(game._grab_latency_samples.is_empty(), "A canceled touch must not count as a grab"):
		return
	var press := InputEventScreenTouch.new()
	press.position = point
	press.pressed = true
	root.push_input(press)
	for frame in range(3):
		await physics_frame
	if not require(game._grabbed == wanted and not wanted.freeze and not neighbor.freeze, "Touch must pick the intended visible item"):
		return
	if not require(game._grab_latency_samples.size() == 1 and game._grab_latency_samples[0] >= 0.0,
			"A real grab must record exactly one nonnegative latency"):
		return
	game.set_process(false)
	var moving := InputEventScreenDrag.new()
	moving.position = point + Vector2(30, 0)
	root.push_input(moving)
	for frame in range(12):
		await physics_frame
	var id := wanted.get_instance_id()
	var moving_mesh := game._item_render._moving_meshes.get(id) as MeshInstance3D
	if not require(moving_mesh != null and moving_mesh.get_parent() == wanted and not game._item_render._body_cells.has(id), "Moving mesh must follow its body and leave the resting batch"):
		return
	game.item_released.emit(bad, drop)
	if not require(rejection.visible and game._fulfillment.remaining(1) == initial, "A fresh mismatch must still warn without counting a delivery"):
		return
	var release := InputEventScreenTouch.new()
	release.position = edge + Vector2(0, 0.5)
	root.push_input(release)
	if not require(wanted.is_queued_for_deletion() and game._fulfillment.remaining(1) == initial - 1 and game._packed[1].size() == 1 and game._packed[1][0].type == wanted_type, "Releasing just inside the active boundary must place exactly one item"):
		return
	if not require(not rejection.visible, "A successful delivery must dismiss the previous error"):
		return
	if not require(dock._packed_preview.get_child_count() == 1
			and dock._packed_preview.get_child(0).mesh == game._geometry[wanted_type][0],
			"The open crate must render the actual packed item"):
		return
	var delivered_line: Label
	for line: Label in dock._order_manifests[1].get_children():
		if line.get_meta("item_type") == wanted_type:
			delivered_line = line
			break
	if not require(delivered_line != null and delivered_line.text.ends_with(" 1/%d" % order.required[wanted_type]),
			"The manifest must show the item's delivered count"):
		return
	if not require(not game._item_render._body_cells.has(id) and not game._item_render._moving_meshes.has(id), "Packed object must leave both render paths"):
		return
	var slot: AABB = game._packed[1][0].slot
	if not require(slot.size == game._catalog[wanted_type].size_m and game._room.get_node("Table") is StaticBody3D and game._room.get_node("Chair") is StaticBody3D and game._room.get_node("OpenCabinet") is StaticBody3D, "Packed slot dimensions and immovable furniture"):
		return
	var swipe_press := InputEventScreenTouch.new()
	swipe_press.pressed = true
	swipe_press.position = drop
	root.push_input(swipe_press)
	var swipe_drag := InputEventScreenDrag.new()
	swipe_drag.position = drop - Vector2(112, 0)
	root.push_input(swipe_drag)
	var swipe_release := InputEventScreenTouch.new()
	swipe_release.position = swipe_drag.position
	root.push_input(swipe_release)
	await process_frame
	if not require(dock._packed_preview.get_child_count() == 0 and dock.selected_order == 2 and dock._title.text == "Ящик 2 из 100", "Centering the next card must switch its manifest"):
		return
	dock._show_order(0)
	for body: RigidBody3D in game._heap_bodies.duplicate():
		if game._fulfillment.required_count(1, body.get_meta("item_type")) > 0:
			game._pack(body, 1)
	if not require(dock._closing and not dock.accepts_drop(drop), "Full box must close and stop receiving"):
		return
	await create_timer(0.65).timeout
	if not require(not dock._buttons.has(1) and dock.selected_order == 2 and dock._buttons.size() == 99, "Closed box leaves the carousel and selects the next one"):
		return
	var queue_rect: Rect2 = dock._queue.get_global_rect().grow(1)
	for crate_order in [2, 3, 4]:
		if not require(queue_rect.encloses(dock._buttons[crate_order].get_global_rect()), "Three whole crates must fit at the remaining queue edge"):
			return
	neighbor.position = Vector3(3.2, 0.04, 1.8)
	neighbor.rotation = Vector3.ZERO
	neighbor.freeze = false
	neighbor.linear_velocity = Vector3(0.03, 0.0, 0.0)
	neighbor.angular_velocity = Vector3(0.1, 0.0, 0.0)
	game._quiet_ticks[neighbor.get_instance_id()] = 44
	game._quiet_origin[neighbor.get_instance_id()] = neighbor.position + Vector3(0.01, 0, 0)
	neighbor.angular_velocity = Vector3(2.0, 0.0, 0.0)
	game._stabilize_floor_contact(neighbor)
	if not require(neighbor.freeze and neighbor.linear_velocity.is_zero_approx(), "A near-stationary floor contact must settle"):
		return
	var neighbor_id := neighbor.get_instance_id()
	for frame in range(8):
		await physics_frame
	if not require(game._item_render._body_cells.has(neighbor_id) and not game._item_render._moving_meshes.has(neighbor_id), "A stabilized body must return to the resting batch"):
		return
	if not _check_performance_report(game):
		return
	print("PASS: heap, delivery, carousel snap, auto-close and removal, static room furniture")
	quit(0)


func _check_performance_report(game: Node) -> bool:
	var path := "user://performance-report-test-%d.cfg" % OS.get_process_id()
	game.performance_report_path = path
	var legacy := ConfigFile.new()
	legacy.set_value("100", "summary", "Legacy summary")
	if not require(legacy.save(path) == OK and game.performance_report() == "Legacy summary"
			and game.performance_report(true) == "Legacy summary",
			"Older reports without metadata must remain readable"):
		return false
	game.measure_gameplay(0.75)
	var probe: RigidBody3D
	for body: RigidBody3D in game._heap_bodies:
		if body.freeze and not game._moving.has(body.get_instance_id()):
			probe = body
			break
	if not require(probe != null, "Peak test needs a resting item to wake"):
		return false
	game._activate(probe)
	game._physics_process(0.0)
	if not require(game._active_bodies_peak == 0, "Warmup must not affect the measured peak"):
		return false
	# Exercise the normal completion path without a ten-second wall-clock delay.
	var now := Time.get_ticks_usec()
	game._measure_start = now - 11_000_000
	game._grab_completed(game._measure_start - 1, game._measure_start + 10_000)
	game._grab_completed(game._measure_start + 1_000, game._measure_start + 3_500)
	game._grab_completed(game._measure_start + 20_000, game._measure_start + 25_500)
	game._grab_completed(now - 1, now)
	if not require(game._grab_latency_samples.size() == 2, "Both grab timestamps must be inside the measured window"):
		return false
	var sampled_peak: int = game._moving.size()
	game._physics_process(0.0)
	probe.sleeping = true
	game._sync_sleep_state(probe)
	if not require(game._moving.size() < sampled_peak and game._active_bodies_peak == sampled_peak,
			"A wake that ends before the render sample must remain in the measured peak"):
		return false
	game._previous_frame = now - 16_666
	game._process(0.016)
	var report := ConfigFile.new()
	var loaded := report.load(path)
	var copied: String = game.performance_report(true)
	var viewport_size := Vector2i(root.get_visible_rect().size)
	if not require(loaded == OK and report.get_value("100", "summary", "") == "Legacy summary"
			and not report.has_section_key("100", "seed") and report.has_section_key("75", "summary")
			and not str(report.get_value("75", "build", "")).is_empty()
			and report.get_value("75", "os", "") == OS.get_name()
			and report.get_value("75", "os_version", "") == OS.get_version()
			and report.get_value("75", "viewport_width", 0) == viewport_size.x
			and report.get_value("75", "viewport_height", 0) == viewport_size.y
			and report.get_value("75", "seed", 0) == game._session.seed
			and not report.has_section_key("100", "active_bodies_peak")
			and not report.has_section_key("100", "grab_latency_count")
			and report.get_value("75", "grab_latency_count", -1) == 2
			and is_equal_approx(report.get_value("75", "grab_latency_p95_ms", -1.0), 5.5)
			and is_equal_approx(report.get_value("75", "grab_latency_p99_ms", -1.0), 5.5)
			and copied.contains("Захваты: 2 · p95 5.5 мс · p99 5.5 мс")
			and report.get_value("75", "active_bodies_peak", -1) == sampled_peak
			and copied.begins_with("Legacy summary\n\n")
			and copied.contains(report.get_value("75", "summary", ""))
			and copied.contains("ОС: %s %s" % [OS.get_name(), OS.get_version()])
			and copied.contains("Игровая область: %d×%d · seed %d" %
					[viewport_size.x, viewport_size.y, game._session.seed])
			and copied.contains("Пик активных тел: %d" % sampled_peak),
			"A new sample must record its own build, OS, viewport, seed and active body peak without changing legacy samples"):
		return false
	game.measure_gameplay(0.75)
	now = Time.get_ticks_usec()
	game._measure_start = now - 11_000_000
	game._previous_frame = now - 16_666
	game._process(0.016)
	report.clear()
	loaded = report.load(path)
	copied = game.performance_report(true)
	DirAccess.remove_absolute(path)
	return require(loaded == OK and report.get_value("75", "grab_latency_count", -1) == 0
			and not report.has_section_key("75", "grab_latency_p95_ms")
			and not report.has_section_key("75", "grab_latency_p99_ms")
			and copied.contains("Захваты: 0") and game.performance_report(true).is_empty(),
			"A measurement without grabs must clear earlier latency percentiles for the same scale")
