extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	root.size = Vector2i(960, 540)
	var game := (load("res://scenes/packing_warehouse.tscn") as PackedScene).instantiate()
	game.save_path = ""
	root.add_child(game)
	await physics_frame
	var triangles := 0
	for batch: MultiMesh in game._batches.values():
		var mesh := batch.mesh
		var indices := mesh.surface_get_arrays(0)[Mesh.ARRAY_INDEX] as PackedInt32Array
		triangles += (indices.size() if not indices.is_empty() else mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX].size()) / 3 * batch.instance_count
	print("Heap triangles: ", triangles)
	var press := InputEventScreenTouch.new()
	press.pressed = true
	press.position = Vector2(480, 268)
	root.push_input(press)
	var earliest := -1
	var peak := 0
	var ticks: Array[float] = []
	for frame in range(120):
		var start := Time.get_ticks_usec()
		var drag := InputEventScreenDrag.new()
		drag.position = press.position + Vector2(minf(frame * 2.0, 115), 0)
		root.push_input(drag)
		await physics_frame
		ticks.append((Time.get_ticks_usec() - start) / 1000.0)
		if is_instance_valid(game._grabbed) and earliest < 0:
			earliest = frame
		peak = maxi(peak, game._moving.size())
	ticks.sort()
	print("Drag: picked at tick %d, peak active %d, headless p95 %.2f ms" % [earliest, peak, ticks[113]])
	if earliest < 0 or peak > game.MAX_ACTIVE_BODIES + 1 or triangles > 120_000:
		push_error("Drag activation or geometry exceeded the tested budget")
		quit(1)
		return
	quit(0)
