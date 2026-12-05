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
    var room := scene.instantiate()
    room.save_path = ""
    root.add_child(room)
    var camera := room.get_node_or_null("Camera3D") as Camera3D
    if not _require(camera != null and camera.current, "The playable room must have an active camera"):
        return
    if not _require(room._session.items.size() == 1000 and room._session.orders.size() == 100, "Launch must load the complete gameplay session"):
        return
    if not _require(not room.has_node("SampleBox"), "Launch must load the real room"):
        return
    print("PASS: default scene opens the playable room with 1000 items and 100 orders")
    quit(0)
