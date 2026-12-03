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
var _previous_frame := 0

func _ready() -> void:
	var controls := Node3D.new()
	controls.set_script(Controls)
	var floor_body := StaticBody3D.new()
	floor_body.position.y = -0.1
	_attach_geometry(floor_body, FLOOR_SIZE, Color(0.24, 0.31, 0.35))
	add_child(floor_body)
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
	_add_button(controls_row, "Назад", func(): get_tree().change_scene_to_file("res://scenes/warehouse.tscn"))
	_add_button(controls_row, "Покой · 10 с", _begin_measurement)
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
	for index in ITEM_COUNT:
		var kind := index % ITEM_SIZES.size()
		var body := RigidBody3D.new()
		body.name = "Item%d" % index
		body.mass = ITEM_MASSES[kind]
		body.position = Vector3(
			(float(index % 20) - 9.5) * 0.45,
			0.27 + float(index / 400) * 0.15,
			(float((index / 20) % 20) - 9.5) * 0.41
		)
		body.rotation.y = random.randf_range(-0.2, 0.2)
		if index == ITEM_COUNT - 1:
			body.set_script(SoftParcel)
			body.contact_monitor = true
			body.max_contacts_reported = 8
			body.position = Vector3(-5.3, 0.16, 0.0)
		_attach_resources(body, meshes[kind], shapes[kind].duplicate() if index == ITEM_COUNT - 1 else shapes[kind])
		add_child(body)
		items.append(body)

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
	_begin_measurement()

func _begin_measurement() -> void:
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
		_label.text = "p95 %.1f мс  ·  p99 %.1f мс" % [p95, p99]
		print(_label.text)
