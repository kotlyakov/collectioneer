extends Node3D

signal item_grabbed(body: RigidBody3D)
signal item_released(body: RigidBody3D, screen_position: Vector2)

@onready var camera: Camera3D = $Camera3D
var _target := Vector3.ZERO
var _azimuth := 0.0
var _distance := 7.8
var _pinch_height := 0.0
var pinch_zoom_sensitivity := 1.0
var _touches: Dictionary[int, Vector2] = {}
var _grabbed: RigidBody3D
var _grab_plane: Plane
var _grab_offset := Vector3.ZERO
var _grab_screen := Vector2.ZERO
var _pick_screen := Vector2.ZERO
var _pick_started_usec := -1
var field_bounds := Vector2(4, 3)
var grab_lift := 0.0
const MIN_CAMERA_DISTANCE := 0.05
const MAX_CAMERA_DISTANCE := 15.0
const MIN_CAMERA_FOV := 1.0
const MAX_CAMERA_FOV := 75.0

func _ready() -> void:
	camera.near = 0.005
	_update_camera()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenDrag and is_instance_valid(_grabbed) and _touches.has(event.index):
		_touches[event.index] = event.position
	if event is InputEventScreenTouch and _touches.has(event.index):
		if event.canceled:
			_clear_input()
		elif not event.pressed:
			_touches.erase(event.index)
			var body := _grabbed
			_release()
			if _touches.size() == 2:
				_refresh_pinch_height()
			if is_instance_valid(body):
				item_released.emit(body, event.position)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed and not event.canceled:
			_touches[event.index] = event.position
			if _touches.size() == 1:
				_pick_started_usec = Time.get_ticks_usec()
				_pick_screen = event.position
			else:
				_release()
				if _touches.size() == 2:
					_refresh_pinch_height()
	elif event is InputEventScreenDrag and _touches.has(event.index):
		var previous: Vector2 = _touches[event.index]
		_touches[event.index] = event.position
		if _touches.size() == 2:
			var indices := _touches.keys()
			var other: Vector2 = _touches[indices[1] if indices[0] == event.index else indices[0]]
			var before := previous - other
			var after: Vector2 = event.position - other
			if before.length() > 5.0 and after.length() > 5.0:
				_zoom_at((previous + other) * 0.5, (event.position + other) * 0.5,
					pow(before.length() / after.length(), pinch_zoom_sensitivity), _pinch_height, before.angle_to(after))
		elif _touches.size() == 1 and _pick_started_usec < 0 and not is_instance_valid(_grabbed):
			var ground := Plane(Vector3.UP, _target.y)
			var old_point: Variant = _project(previous, ground)
			var new_point: Variant = _project(event.position, ground)
			if old_point != null and new_point != null:
				var shift: Vector3 = old_point - new_point
				_target += shift
				_target.x = clampf(_target.x, -field_bounds.x, field_bounds.x)
				_target.z = clampf(_target.z, -field_bounds.y, field_bounds.y)
				_update_camera()

func _refresh_pinch_height() -> void:
	var points := _touches.values()
	var midpoint: Vector2 = (points[0] + points[1]) * 0.5
	var hit := _ray_hit(midpoint)
	var surface: Vector3 = hit.get("position", Vector3.ZERO)
	_pinch_height = maxf(0.0, surface.y)

func _physics_process(_delta: float) -> void:
	if _touches.size() != 1:
		return
	var screen: Vector2 = _touches.values()[0]
	if _pick_started_usec >= 0:
		var started_usec := _pick_started_usec
		_pick_started_usec = -1
		var hit := _pick_visible(_pick_screen)
		if hit.get("collider") is RigidBody3D:
			_grabbed = hit.collider
			_grab_plane = Plane(Vector3.UP, hit.position.y)
			_grab_offset = _grabbed.global_position - hit.position
			_grab_screen = _pick_screen
			_grabbed.sleeping = false
			item_grabbed.emit(_grabbed)
			_grab_completed(started_usec, Time.get_ticks_usec())
	if is_instance_valid(_grabbed):
		var point: Variant = _project(screen, _grab_plane)
		if point != null:
			var goal: Vector3 = point + _grab_offset
			goal.y += grab_lift * clampf((_grab_screen.distance_to(screen) - 4.0) / 24.0, 0.0, 1.0)
			goal.x = clampf(goal.x, -field_bounds.x + 0.4, field_bounds.x - 0.4)
			goal.z = clampf(goal.z, -field_bounds.y + 0.4, field_bounds.y - 0.4)
			_grabbed.apply_central_force(((goal - _grabbed.global_position) * 55.0 - _grabbed.linear_velocity * 12.0).limit_length(90.0) * _grabbed.mass)

func _grab_completed(_started_usec: int, _completed_usec: int) -> void:
	pass

func _pick_visible(screen: Vector2) -> Dictionary:
	var direct := _ray_hit(screen)
	if direct.get("collider") is RigidBody3D:
		return direct
	for radius in [5.0, 10.0, 15.0]:
		var best: Dictionary = {}
		var distance := INF
		for direction in [Vector2.RIGHT, Vector2.LEFT, Vector2.DOWN, Vector2.UP, Vector2(0.707, 0.707), Vector2(-0.707, 0.707), Vector2(0.707, -0.707), Vector2(-0.707, -0.707)]:
			var hit := _ray_hit(screen + direction * radius)
			if not hit.get("collider") is RigidBody3D:
				continue
			var target: Vector3 = hit.position
			var depth := camera.global_position.distance_squared_to(target)
			if depth < distance:
				distance = depth
				best = hit
		if not best.is_empty():
			return best
	return {}

func _ray_hit(screen: Vector2) -> Dictionary:
	var origin := camera.project_ray_origin(screen)
	var direction := camera.project_ray_normal(screen)
	var query := PhysicsRayQueryParameters3D.create(origin, origin + direction * 40.0)
	return get_world_3d().direct_space_state.intersect_ray(query)

func _project(screen: Vector2, plane: Plane) -> Variant:
	return plane.intersects_ray(camera.project_ray_origin(screen), camera.project_ray_normal(screen))

func zoom_by(factor: float, screen_point := Vector2(-1.0, -1.0)) -> void:
	var focus := get_viewport().get_visible_rect().get_center() if screen_point == Vector2(-1.0, -1.0) else screen_point
	_zoom_at(focus, focus, factor, _target.y)

func _zoom_at(previous: Vector2, current: Vector2, factor: float, height: float, rotation := 0.0) -> void:
	if factor <= 0.0:
		return
	var plane := Plane(Vector3.UP, height)
	var focus_before: Variant = _project(previous, plane)
	var scale_factor := sqrt(factor)
	var distance := clampf(_distance * scale_factor, MIN_CAMERA_DISTANCE, MAX_CAMERA_DISTANCE)
	_target.y = clampf(lerpf(height, _target.y, distance / _distance), 0.0, maxf(height, _target.y))
	_distance = distance
	_azimuth -= rotation
	camera.fov = clampf(camera.fov * scale_factor, MIN_CAMERA_FOV, MAX_CAMERA_FOV)
	_update_camera()
	var focus_after: Variant = _project(current, plane)
	if focus_before != null and focus_after != null:
		var shift: Vector3 = focus_before - focus_after
		_target += shift
		_target.x = clampf(_target.x, -field_bounds.x, field_bounds.x)
		_target.z = clampf(_target.z, -field_bounds.y, field_bounds.y)
		_update_camera()

func _update_camera() -> void:
	var direction := Vector3(0, 0.64, 0.77).normalized().rotated(Vector3.UP, _azimuth)
	camera.global_position = _target + direction * _distance
	camera.look_at(_target)

func _release() -> void:
	_pick_started_usec = -1
	_grabbed = null

func _clear_input() -> void:
	if is_instance_valid(_grabbed) and OS.is_debug_build():
		print("COLLECTIONEER_GRAB_CANCELLED ", _grabbed.get_meta("item_type", "unknown"))
	_touches.clear()
	_release()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
		_clear_input()
