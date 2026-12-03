extends SceneTree

func _initialize() -> void:
    call_deferred("_run")

func _require(condition: bool, message: String) -> bool:
    if not condition:
        push_error(message)
        quit(1)
    return condition

func _run() -> void:
    if not _require(ProjectSettings.get_setting("application/boot_splash/show_image") == false, "Boot splash image must remain disabled"):
        return
    var scene := load(ProjectSettings.get_setting("application/run/main_scene")) as PackedScene
    if not _require(scene != null, "Project must load the warehouse scene"):
        return
    var warehouse := scene.instantiate()
    root.add_child(warehouse)
    var camera := warehouse.get_node_or_null("Camera3D") as Camera3D
    var box := warehouse.get_node_or_null("SampleBox") as RigidBody3D
    if not _require(camera != null and camera.current and box != null, "Active camera and dynamic sample required"):
        return
    var start_height := box.position.y
    for frame in range(120):
        await physics_frame
    if not _require(start_height > 1.0 and absf(box.position.y - 0.2) < 0.04, "Sample must fall and settle on the floor"):
        return
    print("PASS: warehouse loads, camera is active and the box settles at ", box.position.y)
    quit(0)
