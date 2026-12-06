extends SceneTree


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(800, 360)
	await process_frame
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	arena.set_process(false)
	arena.set_physics_process(false)
	var adapter: Node = arena.get_node("AttackAnimationVisuals")
	adapter.set_process(false)
	await process_frame
	var rendered := root.get_texture().get_image()
	if rendered.get_width() != 800 or rendered.get_height() != 360:
		push_error("Expected exact 800x360 Android landscape capture, got %dx%d" % [rendered.get_width(), rendered.get_height()])
		quit(1)
		return
	var output := ProjectSettings.globalize_path("res://.agent/evidence/android-rootstone-arena-background-alpha15-800x360.png")
	if rendered.save_png(output) != OK:
		push_error("Could not save Android arena background capture")
		quit(1)
		return
	print("capture_android_arena_background: PASS (exact 800x360 landscape runtime capture with combat roster and HUD)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
