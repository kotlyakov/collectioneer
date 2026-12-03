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
	for frame in range(75):
		await physics_frame
	var parcel := lab.items.back() as RigidBody3D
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
	for frame in range(100):
		await physics_frame
		peak = maxf(peak, parcel.compression)
	if not require(peak > 0.05, "An actual overhead contact must compress the parcel, observed %.3f" % peak):
		return
	load_body.queue_free()
	for frame in range(70):
		await physics_frame
	if not require(parcel.compression < 0.01, "Unloaded parcel must recover"):
		return
	lab._disturb_and_measure()
	for frame in range(180):
		await physics_frame
	var names := {}
	for item in lab.items:
		if not require(item.position.is_finite() and item.position.y > -0.5 and not names.has(item.name), "A body disappeared, escaped the floor, or has a duplicate ID"):
			return
		names[item.name] = true
	print("PASS: 1000 unique bodies, reproducible placement, collision and reversible compression %.3f" % peak)
	quit(0)
