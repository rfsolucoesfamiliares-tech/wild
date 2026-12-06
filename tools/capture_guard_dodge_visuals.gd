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
	var state_names := ["guard", "dodge"]
	for index in range(arena.arena_roster.size()):
		arena.player_species_index = index
		var fighter: Dictionary = arena._current_fighter()
		for state_name in state_names:
			var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
			for frame_index in range(4):
				arena.player_guarding = state_name == "guard"
				arena.player_dash_animation_timer = 0.18 if state_name == "dodge" else 0.0
				arena.player_dash_animation_elapsed = float(frame_index) * 0.045 + 0.001 if state_name == "dodge" else 0.0
				arena.player_animation_state = 6 if state_name == "guard" else 3 # FighterAnim.GUARD / DASH.
				arena.player_animation_time = float(frame_index) * 0.12 + 0.001 if state_name == "guard" else 0.0
				adapter._process(0.0)
				await process_frame
				var rendered := root.get_texture().get_image()
				if rendered.get_width() != 800 or rendered.get_height() != 360:
					push_error("Expected 800x360 landscape viewport, got %dx%d" % [rendered.get_width(), rendered.get_height()])
					quit(1)
					return
				var destination := Vector2i((frame_index % 2) * 800, (frame_index / 2) * 360)
				contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
			var output := ProjectSettings.globalize_path("res://.agent/evidence/arena-%s-%s-frames-800x360.png" % [fighter.id, state_name])
			if contact.save_png(output) != OK:
				push_error("could not save %s frame-cycle capture for %s" % [state_name, fighter.id])
				arena.queue_free()
				await process_frame
				quit(1)
				return
		arena.player_guarding = false
		arena.player_dash_animation_timer = 0.0
		arena.player_animation_state = 0
	print("capture_guard_dodge_visuals: PASS (eight 2x2 frame-cycle sheets at 800x360; all 32 frames)")
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
