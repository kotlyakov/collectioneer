extends RefCounted

const Fulfillment = preload("res://session/order_fulfillment.gd")

const VERSION := 31
const MAX_BYTES := 160_000

static func write(path: String, data: Dictionary) -> Error:
	var bytes := var_to_bytes(data)
	var hash := HashingContext.new()
	hash.start(HashingContext.HASH_SHA256)
	hash.update(bytes)
	var file := FileAccess.open(path + ".tmp", FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_buffer(hash.finish())
	file.store_buffer(bytes)
	file.flush()
	var error := file.get_error()
	file.close()
	if error != OK:
		return error
	return DirAccess.rename_absolute(path + ".tmp", path)

static func read(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null or file.get_length() <= 32 or file.get_length() > MAX_BYTES:
		return {}
	var digest := file.get_buffer(32)
	var bytes := file.get_buffer(file.get_length() - 32)
	var hash := HashingContext.new()
	hash.start(HashingContext.HASH_SHA256)
	hash.update(bytes)
	if digest != hash.finish():
		return {}
	var data: Variant = bytes_to_var(bytes)
	return data if data is Dictionary else {}

static func read_for_session(path: String, session: Dictionary) -> Dictionary:
	var state := read(path)
	if state.get("version") != VERSION or state.get("seed") != session.seed:
		return {}
	var deliveries: Variant = state.get("deliveries")
	var poses: Variant = state.get("poses")
	if not deliveries is Array or not poses is Dictionary or not state.get("selected") is int:
		return {}
	if deliveries.size() + poses.size() != session.items.size():
		return {}
	var valid_ids := {}
	for item: Dictionary in session.items:
		valid_ids[item.id] = true
	var trial := Fulfillment.new(session)
	for entry in deliveries:
		if not entry is Vector2i or poses.has(entry.x) or not trial.deliver(entry.x, entry.y):
			return {}
	for id in poses:
		if not id is int or not valid_ids.has(id) or not valid_pose(poses[id]):
			return {}
	return state

static func valid_pose(pose: Variant) -> bool:
	if not pose is Transform3D or not pose.origin.is_finite() or not pose.basis.is_finite():
		return false
	var point: Vector3 = pose.origin
	var determinant: float = pose.basis.determinant()
	return absf(point.x) <= 6.1 and absf(point.z) <= 4.6 and point.y >= -0.10 and point.y <= 3.5 and absf(determinant - 1.0) < 0.05
