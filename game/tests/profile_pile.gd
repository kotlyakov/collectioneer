extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var scene := load("res://scenes/packing_warehouse.tscn") as PackedScene
	var start := Time.get_ticks_usec()
	var warehouse := scene.instantiate()
	warehouse.save_path = ""
	root.add_child(warehouse)
	print("Scene setup ms: ", (Time.get_ticks_usec() - start) / 1000.0)
	var intervals: Array[float] = []
	for frame in range(360):
		var tick := Time.get_ticks_usec()
		await physics_frame
		intervals.append((Time.get_ticks_usec() - tick) / 1000.0)
		if frame == 119 or frame == 359:
			intervals.sort()
			print("Headless physics %d ticks · p95 %.2f ms" % [intervals.size(), intervals[ceili(intervals.size() * 0.95) - 1]])
			intervals.clear()
	quit()
