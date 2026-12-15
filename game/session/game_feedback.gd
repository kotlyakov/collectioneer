extends AudioStreamPlayer

const SETTINGS_PATH := "user://feedback.cfg"
const ZOOM_PRESETS: Array[int] = [100, 125, 75]
const CUES := {
	"pickup": [220.0, 0.045, 10],
	"delivery": [310.0, 0.07, 15],
	"rejection": [145.0, 0.10, 25],
	"order_complete": [440.0, 0.14, 35],
}

var settings := read_settings(SETTINGS_PATH)
var _sounds := {}

static func read_settings(path: String) -> Vector2i:
	var config := ConfigFile.new()
	config.load(path)
	return Vector2i(
		int(bool(config.get_value("feedback", "sound", true))),
		int(bool(config.get_value("feedback", "vibration", true)))
	)

static func save_settings(path: String, values: Vector2i) -> Error:
	var config := ConfigFile.new()
	config.load(path)
	config.set_value("feedback", "sound", bool(values.x))
	config.set_value("feedback", "vibration", bool(values.y))
	return config.save(path)

static func read_zoom(path: String) -> int:
	var config := ConfigFile.new()
	config.load(path)
	var value: Variant = config.get_value("camera", "pinch_sensitivity", 100)
	return value if value is int and ZOOM_PRESETS.has(value) else 100

static func save_zoom(path: String, value: int) -> Error:
	var config := ConfigFile.new()
	config.load(path)
	config.set_value("camera", "pinch_sensitivity", value)
	return config.save(path)

static func describe(values: Vector2i) -> String:
	return "sound=%d vibration=%d" % [values.x, values.y]

func play_cue(cue: String) -> void:
	var spec: Array = CUES[cue]
	if settings.x:
		if not _sounds.has(cue):
			_sounds[cue] = _make_tone(spec[0], spec[1])
		stream = _sounds[cue]
		play()
	if settings.y and OS.has_feature("mobile"):
		Input.vibrate_handheld(spec[2])
	if OS.is_debug_build():
		print("COLLECTIONEER_FEEDBACK ", cue, " ", describe(settings))

func _make_tone(frequency: float, duration: float) -> AudioStreamWAV:
	const RATE := 16000
	var samples := PackedByteArray()
	var count := roundi(RATE * duration)
	samples.resize(count * 2)
	for i in count:
		var progress := float(i) / count
		var envelope := minf(progress * 16.0, 1.0) * (1.0 - progress) ** 2
		var angle := TAU * frequency * i / RATE
		var sample := sin(angle + sin(angle * 0.67) * (1.0 - progress))
		samples.encode_s16(i * 2, roundi(4200 * sample * envelope))
	var tone := AudioStreamWAV.new()
	tone.format = AudioStreamWAV.FORMAT_16_BITS
	tone.mix_rate = RATE
	tone.data = samples
	return tone
