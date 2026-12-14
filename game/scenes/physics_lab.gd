extends Node3D

const ITEM_COUNT := 1000
const FLOOR_SIZE := Vector3(12, 0.2, 9)
const ITEM_SIZES := [
	Vector3(0.21, 0.16, 0.24), Vector3(0.29, 0.19, 0.32),
	Vector3(0.36, 0.22, 0.28), Vector3(0.25, 0.32, 0.28),
]
const ITEM_MASSES := [0.2, 0.5, 1.2, 0.25]
const SoftParcel = preload("res://scenes/soft_parcel.gd")
const Controls = preload("res://scenes/warehouse_controls.gd")

var items: Array[RigidBody3D] = []
var _label: Label
var _camera: Camera3D
var _frame_times: Array[float] = []
var _measuring := false
var _measure_start := 0
var _measurement := ""
var _previous_frame := 0

func _ready() -> void:
	var controls := Node3D.new()
	controls.set_script(Controls)
	var floor_body := StaticBody3D.new()
	floor_body.position.y = -0.1
	_attach_geometry(floor_body, FLOOR_SIZE, Color(0.24, 0.31, 0.35))
	add_child(floor_body)
	_add_floor_edge(Vector3(0, 0.5, 4.48), Vector3(12, 1, 0.04))
	_add_floor_edge(Vector3(0, 0.5, -4.48), Vector3(12, 1, 0.04))
	_add_floor_edge(Vector3(5.98, 0.5, 0), Vector3(0.04, 1, 9))
	_add_floor_edge(Vector3(-5.98, 0.5, 0), Vector3(0.04, 1, 9))
	var sunlight := DirectionalLight3D.new()
	sunlight.rotation_degrees = Vector3(-54, -32, 0)
	add_child(sunlight)
	_camera = Camera3D.new()
	_camera.name = "Camera3D"
	controls.add_child(_camera)
	add_child(controls)
	_camera.current = true
	_camera.position = Vector3(0, 8, 10)
	_camera.look_at(Vector3.ZERO)
	_spawn_items()
	print("COLLECTIONEER_PHYSICS_READY ", items.size())
	var hud := CanvasLayer.new()
	add_child(hud)
	var controls_row := HBoxContainer.new()
	controls_row.position = Vector2(16, 16)
	hud.add_child(controls_row)
	_add_button(controls_row, "Назад", func(): get_tree().change_scene_to_file("res://scenes/packing_warehouse.tscn"))
	_add_button(controls_row, "Покой · 10 с", func(): _begin_measurement("rest"))
	_add_button(controls_row, "Столкновение · 10 с", _disturb_and_measure)
	_label = Label.new()
	controls_row.add_child(_label)
	_label.text = "%d тел" % items.size()

func _spawn_items() -> void:
	var meshes: Array[BoxMesh] = []
	var shapes: Array[BoxShape3D] = []
	for kind in ITEM_SIZES.size():
		var pair := _make_geometry(ITEM_SIZES[kind], Color.from_hsv(0.06 + 0.13 * kind, 0.56, 0.87))
		meshes.append(pair[0])
		shapes.append(pair[1])
	var random := RandomNumberGenerator.new()
	random.seed = 71192
	var positions := _heap_positions(random)
	for index in ITEM_COUNT:
		var kind := index % ITEM_SIZES.size()
		var body := RigidBody3D.new()
		body.name = "Item%d" % index
		body.mass = ITEM_MASSES[kind]
		body.position = positions[index]
		body.rotation.y = random.randf_range(-0.42, 0.42)
		if index == ITEM_COUNT - 1:
			body.set_script(SoftParcel)
			body.contact_monitor = true
			body.max_contacts_reported = 8
		_attach_resources(body, meshes[kind], shapes[kind].duplicate() if index == ITEM_COUNT - 1 else shapes[kind])
		add_child(body)
		items.append(body)

static func _heap_positions(random: RandomNumberGenerator) -> Array[Vector3]:
	var positions: Array[Vector3] = []
	var layer := 0
	while positions.size() < ITEM_COUNT:
		var horizontal_scale := maxf(0.55, 1.0 - layer * 0.055)
		var offset := Vector2(0.20, 0.20) if layer % 2 == 1 else Vector2.ZERO
		for z in range(-8, 9):
			for x in range(-10, 11):
				var radius := Vector2(x / (10.0 * horizontal_scale), z / (8.0 * horizontal_scale))
				if radius.length_squared() > random.randf_range(0.85, 1.10):
					continue
				var jitter := Vector2(random.randf_range(-0.025, 0.025), random.randf_range(-0.025, 0.025))
				var point := Vector2(x, z) * 0.43 + offset + jitter
				positions.append(Vector3(point.x, 0.22 + layer * 0.36, point.y))
				if positions.size() == ITEM_COUNT:
					return positions
		layer += 1
	return positions

func _add_floor_edge(location: Vector3, size: Vector3) -> void:
	var edge := StaticBody3D.new()
	edge.position = location
	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	edge.add_child(collision)
	add_child(edge)

func _attach_geometry(body: PhysicsBody3D, size: Vector3, color: Color) -> void:
	var pair := _make_geometry(size, color)
	_attach_resources(body, pair[0], pair[1])

func _make_geometry(size: Vector3, color: Color) -> Array:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = material
	var shape := BoxShape3D.new()
	shape.size = size
	return [mesh, shape]

func _attach_resources(body: PhysicsBody3D, mesh: BoxMesh, shape: BoxShape3D) -> void:
	var visual := MeshInstance3D.new()
	visual.name = "Mesh"
	visual.mesh = mesh
	body.add_child(visual)
	var collision := CollisionShape3D.new()
	collision.name = "Collision"
	collision.shape = shape
	body.add_child(collision)

func _add_button(row: HBoxContainer, title: String, action: Callable) -> void:
	var button := Button.new()
	button.text = title
	button.custom_minimum_size.y = 48
	button.pressed.connect(action)
	row.add_child(button)

func _disturb_and_measure() -> void:
	for index in range(0, ITEM_COUNT, 5):
		var body := items[index]
		body.apply_central_impulse(Vector3(0.8, 1.0, 0.6) * body.mass)
	_begin_measurement("collision")

func _begin_measurement(scenario: String) -> void:
	_measurement = scenario
	_frame_times.clear()
	_measure_start = Time.get_ticks_usec()
	_previous_frame = _measure_start
	_measuring = true
	_label.text = "Замер…"

func _process(_delta: float) -> void:
	if not _measuring:
		return
	var now := Time.get_ticks_usec()
	_frame_times.append((now - _previous_frame) / 1000.0)
	_previous_frame = now
	if now - _measure_start >= 10_000_000:
		_measuring = false
		_frame_times.sort()
		var p95 := _frame_times[ceili(_frame_times.size() * 0.95) - 1]
		var p99 := _frame_times[ceili(_frame_times.size() * 0.99) - 1]
		_label.text = "p95 %.1f мс  ·  p99 %.1f мс  ·  %d кадров" % [p95, p99, _frame_times.size()]
		print("COLLECTIONEER_PHYSICS_RESULT ", _measurement, " ", _label.text)
