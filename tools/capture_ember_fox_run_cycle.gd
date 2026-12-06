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
	arena.player_species_index = 0
	arena.player_is_moving = true
	arena.player_animation_state = 1 # FighterAnim.MOVE
	var sheet := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
	for frame_index in range(4):
		arena.player_animation_time = float(frame_index) * 0.12
		adapter._process(0.0)
		await process_frame
		var rendered := root.get_texture().get_image()
		if rendered.get_width() != 800 or rendered.get_height() != 360:
			push_error("Expected 800x360 landscape viewport, got %dx%d" % [rendered.get_width(), rendered.get_height()])
			quit(1)
			return
		sheet.blit_rect(rendered, Rect2i(0, 0, 800, 360), Vector2i((frame_index % 2) * 800, (frame_index / 2) * 360))
	var path := ProjectSettings.globalize_path("res://.agent/evidence/android-ember-fox-run-cycle-800x360.png")
	if sheet.save_png(path) != OK:
		push_error("Could not save Android landscape animation capture")
		quit(1)
		return
	print("capture_ember_fox_run_cycle: PASS (four runtime run poses captured at 800x360 landscape)")
	arena.queue_free()
	await process_frame
	quit(0)
