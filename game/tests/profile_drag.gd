extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	root.size = Vector2i(960, 540)
	var game := (load("res://scenes/packing_warehouse.tscn") as PackedScene).instantiate()
	game.save_path = ""
	root.add_child(game)
	await physics_frame
	await process_frame
	var rest_meshes: Dictionary = game._item_render._cell_meshes
	print("Room item draw instances at rest: ", rest_meshes.size())
	if rest_meshes.size() > 120 or game._item_render._body_cells.size() != game.Session.ITEM_COUNT:
		push_error("A resting room must batch every distinct item mesh")
		quit(1)
		return
	var triangles := 0
	for batch: MeshInstance3D in rest_meshes.values():
		var indices: PackedInt32Array = batch.mesh.surface_get_arrays(0)[Mesh.ARRAY_INDEX]
		triangles += indices.size() / 3
	print("Heap triangles: ", triangles)
	game._item_render.start_batch_profile()
	var resting: RigidBody3D = game._heap_bodies[0]
	var renderer: Node = game._item_render
	renderer.show_resting(resting)
	await process_frame
	if not renderer.finish_batch_profile().begins_with("cells=0 "):
		push_error("Registering an unchanged resting body must skip the mesh rebuild")
		quit(1)
		return
	var original_pose := resting.transform
	resting.position.y += 0.001
	renderer.start_batch_profile()
	renderer.show_resting(resting)
	await process_frame
	if not renderer.finish_batch_profile().begins_with("cells=1 "):
		push_error("A changed resting pose must rebuild its mesh")
		quit(1)
		return
	resting.transform = original_pose
	renderer.show_resting(resting)
	await process_frame
	var trio: Array = []
	for neighbors: Dictionary in renderer._cells.values():
		if neighbors.size() >= 3:
			trio = neighbors.values().slice(0, 3)
			break
	if trio.size() != 3:
		push_error("The baked heap must have three items in a render cell")
		quit(1)
		return
	for body: RigidBody3D in trio:
		renderer.show_moving(body)
	await process_frame
	renderer.start_batch_profile()
	renderer.settle_resting(trio[0])
	await physics_frame
	renderer.settle_resting(trio[1])
	renderer.settle_resting(trio[2])
	renderer.show_moving(trio[2])
	for frame in range(8):
		await physics_frame
	if not renderer.finish_batch_profile().begins_with("cells=1 ") or not renderer._moving_meshes.has(trio[2].get_instance_id()):
		push_error("Settling must batch updates and cancel for a reactivated item")
		quit(1)
		return
	renderer.show_resting(trio[2])
	await process_frame
	renderer.start_batch_profile()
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
	print("Batch CPU during drag: ", game._item_render.finish_batch_profile())
	ticks.sort()
	print("Drag: picked at tick %d, peak active %d, headless p95 %.2f ms" % [earliest, peak, ticks[113]])
	if earliest < 0 or peak > game.MAX_ACTIVE_BODIES + 1 or triangles > 120_000:
		push_error("Drag activation or geometry exceeded the tested budget")
		quit(1)
		return
	quit(0)
