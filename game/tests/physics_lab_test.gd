extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func require(condition: bool, message: String) -> bool:
	if not condition:
		push_error(message)
		quit(1)
	return condition

func _run() -> void:
	var scene := load("res://scenes/physics_lab.tscn") as PackedScene
	var lab: Node3D = scene.instantiate()
	root.add_child(lab)
	if not require(lab.items.size() == 1000, "Expected 1000 physics bodies"):
		return
	var initial := lab.items[20] as RigidBody3D
	var other: Node3D = scene.instantiate()
	root.add_child(other)
	var duplicate := other.items[20] as RigidBody3D
	if not require(initial.position == duplicate.position and initial.rotation == duplicate.rotation and initial.mass == duplicate.mass, "Fixture must be reproducible"):
		return
	other.free()
	var light := RigidBody3D.new()
	var heavy := RigidBody3D.new()
	light.mass = 0.25
	heavy.mass = 2.0
	light.position = Vector3(-2, 4, 0)
	heavy.position = Vector3(2, 4, 0)
	for body in [light, heavy]:
		var test_collision := CollisionShape3D.new()
		var test_shape := SphereShape3D.new()
		test_shape.radius = 0.1
		test_collision.shape = test_shape
		body.add_child(test_collision)
	lab.add_child(light)
	lab.add_child(heavy)
	await physics_frame
	await physics_frame
	light.apply_central_impulse(Vector3.RIGHT)
	heavy.apply_central_impulse(Vector3.RIGHT)
	for frame in range(16):
		await physics_frame
	if not require(absf(light.position.y - heavy.position.y) < 0.01 and light.position.y < 3.8, "Gravity must accelerate both masses equally"):
		return
	if not require(light.linear_velocity.x > heavy.linear_velocity.x * 5.0, "Equal impulse must move the lighter item faster"):
		return
	light.queue_free()
	heavy.queue_free()
	if not await _check_floor_drop(lab):
		return
	var hidden := 0
	for item: RigidBody3D in lab.items:
		var center := item.global_position
		var ray := PhysicsRayQueryParameters3D.create(center + Vector3.UP * 5.0, center)
		var hit := lab.get_world_3d().direct_space_state.intersect_ray(ray)
		if hit.get("collider") is RigidBody3D and hit.collider != item:
			hidden += 1
	if not require(hidden >= 150, "Expected at least 150 bodies occluded from above, observed %d" % hidden):
		return
	print("PASS: %d bodies occluded from above after the heap settles" % hidden)
	var parcel := lab.items.back() as RigidBody3D
	parcel.position = Vector3(-5.35, 0.16, 0.0)
	parcel.rotation = Vector3.ZERO
	parcel.linear_velocity = Vector3.ZERO
	parcel.angular_velocity = Vector3.ZERO
	for frame in range(45):
		await physics_frame
	var parcel_shape := parcel.get_node("Collision") as CollisionShape3D
	var parcel_mesh := parcel.get_node("Mesh") as MeshInstance3D
	var box := parcel_shape.shape as BoxShape3D
	var resting_size := box.size
	var resting_bottom := parcel_shape.position.y - resting_size.y * 0.5
	var load_body := RigidBody3D.new()
	load_body.mass = 4.0
	load_body.position = parcel.position + Vector3.UP * 0.30
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(0.20, 0.20, 0.20)
	collision.shape = shape
	load_body.add_child(collision)
	lab.add_child(load_body)
	var peak := 0.0
	var minimum_height := resting_size.y
	for frame in range(100):
		await physics_frame
		peak = maxf(peak, parcel.compression)
		minimum_height = minf(minimum_height, box.size.y)
		var visual_height := parcel_mesh.get_aabb().size.y * parcel_mesh.scale.y
		if not require(is_equal_approx(visual_height, box.size.y)
				and is_equal_approx(parcel_mesh.position.y, parcel_shape.position.y),
				"Visible parcel and collision bounds must agree under load"):
			return
		if not require(is_equal_approx(parcel_shape.position.y - box.size.y * 0.5, resting_bottom)
				and is_equal_approx(box.size.x, resting_size.x) and is_equal_approx(box.size.z, resting_size.z),
				"Compression must preserve the parcel floor face"):
			return
	if not require(peak > 0.05, "An actual overhead contact must compress the parcel, observed %.3f" % peak):
		return
	if not require(minimum_height < resting_size.y * 0.95, "The collision box must actually shrink under load"):
		return
	load_body.queue_free()
	for frame in range(70):
		await physics_frame
	if not require(parcel.compression < 0.01, "Unloaded parcel must recover"):
		return
	if not require(box.size.is_equal_approx(resting_size) and parcel_mesh.scale.is_equal_approx(Vector3.ONE)
			and is_zero_approx(parcel_shape.position.y) and is_zero_approx(parcel_mesh.position.y),
			"Collision box and visible mesh must return to the rest pose"):
		return
	print("PASS: soft parcel collision height %.3f → %.3f → %.3f m" % [resting_size.y, minimum_height, box.size.y])
	lab._disturb_and_measure()
	for frame in range(180):
		await physics_frame
	var names := {}
	for item in lab.items:
		if not require(item.position.is_finite() and item.position.y > -0.5 and not names.has(item.name), "A body disappeared, escaped the floor, or has a duplicate ID"):
			return
		names[item.name] = true
	print("PASS: 1000 unique bodies, reproducible placement, mass response, collision and reversible compression %.3f" % peak)
	quit(0)


func _check_floor_drop(lab: Node3D) -> bool:
	const RADIUS := 0.1
	const DROP_HEIGHT := 3.9
	const PENETRATION_TOLERANCE := 0.035
	const REST_TOLERANCE := 0.012
	var probes: Array[RigidBody3D] = []
	var contacts := {}
	var lowest_points := []
	for mass in [0.25, 2.0]:
		var probe := RigidBody3D.new()
		probe.mass = mass
		# Both lanes sit outside the central heap and inside the floor edges.
		probe.position = Vector3(-5.35 if probes.is_empty() else 5.35, DROP_HEIGHT + RADIUS, 0)
		probe.contact_monitor = true
		probe.max_contacts_reported = 4
		var collider := CollisionShape3D.new()
		var sphere := SphereShape3D.new()
		sphere.radius = RADIUS
		collider.shape = sphere
		probe.add_child(collider)
		probe.body_entered.connect(func(body: Node):
			if body is StaticBody3D and body.position.y < 0.0 and not contacts.has(probe.mass):
				contacts[probe.mass] = Engine.get_physics_frames()
		)
		lab.add_child(probe)
		probes.append(probe)
		lowest_points.append(probe.position.y - RADIUS)

	var started := Engine.get_physics_frames()
	for frame in range(240):
		await physics_frame
		for index in probes.size():
			lowest_points[index] = minf(lowest_points[index], probes[index].position.y - RADIUS)

	var floor_contact_frames: Array[int] = []
	for index in probes.size():
		var probe := probes[index]
		if not require(contacts.has(probe.mass), "A dropped probe must contact the floor"):
			return false
		var contact_frame: int = contacts[probe.mass] - started
		var rest_bottom := probe.position.y - RADIUS
		if not require(lowest_points[index] >= -PENETRATION_TOLERANCE
				and absf(rest_bottom) <= REST_TOLERANCE and probe.linear_velocity.length() < 0.02,
				"Drop must settle at the floor without tunneling, mass %.2f minimum %.4f rest %.4f" %
				[probe.mass, lowest_points[index], rest_bottom]):
			return false
		floor_contact_frames.append(contact_frame)
		print("PASS: drop %.2f kg from %.2f m, floor contact tick %d, lowest %.4f m, rested %.4f m" %
				[probe.mass, DROP_HEIGHT, contact_frame, lowest_points[index], rest_bottom])
		probe.queue_free()
	return require(abs(floor_contact_frames[0] - floor_contact_frames[1]) <= 1,
			"Both masses dropped from the same height must contact the floor on the same physics tick")
