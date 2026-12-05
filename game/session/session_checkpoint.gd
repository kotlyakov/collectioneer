extends RefCounted

const VERSION := 26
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
