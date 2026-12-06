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
	var frame_times := [0.0, 0.001, 0.1, 0.19]
	for index in range(arena.arena_roster.size()):
		arena.player_species_index = index
		var fighter: Dictionary = arena._current_fighter()
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			if frame_index == 0:
				arena.player_knockdown_timer = 0.7
				arena.player_recovery_invulnerability_timer = 0.0
				arena.player_animation_state = 13 # FighterAnim.KNOCKED_DOWN.
				arena.player_animation_time = 0.0
			else:
				arena.player_knockdown_timer = 0.0
				arena.player_recovery_invulnerability_timer = maxf(0.24 - frame_times[frame_index], 0.001)
				arena.player_animation_state = 14 # FighterAnim.RECOVER.
				arena.player_animation_time = frame_times[frame_index]
			adapter._process(0.0)
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected 800x360 landscape viewport, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			var destination := Vector2i((frame_index % 2) * 800, (frame_index / 2) * 360)
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
		var output := ProjectSettings.globalize_path("res://.agent/evidence/arena-%s-knockdown-recovery-frames-800x360.png" % fighter.id)
		if contact.save_png(output) != OK:
			push_error("could not save knockdown/recovery frame-cycle capture for %s" % fighter.id)
			arena.queue_free()
			await process_frame
			quit(1)
			return
	print("capture_knockdown_recovery_visuals: PASS (four 2x2 frame-cycle sheets at 800x360; all 16 species/state frames)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
