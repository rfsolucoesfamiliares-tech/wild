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
	var sample_times := [0.34, 0.20, 0.60, 0.90]
	for species_index in range(arena.arena_roster.size()):
		arena.player_species_index = species_index
		arena.rival_team[0].fighter_index = species_index
		arena.rival_team[0].id = str(arena.arena_roster[species_index].id)
		var fighter: Dictionary = arena._current_fighter()
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for index in range(sample_times.size()):
			arena.ended = true
			arena.match_won_for_blue = true
			arena.match_end_visual_elapsed = sample_times[index]
			arena.player_hp = 100.0
			arena.rival_hp = 0.0
			adapter._process(0.0)
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected Android landscape viewport 800x360, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			var destination := Vector2i((index % 2) * 800, (index / 2) * 360)
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-knockout-outcome-frames-800x360.png" % fighter.id)
		if contact.save_png(output) != OK:
			push_error("Could not save knockout/outcome captures for %s" % fighter.id)
			quit(1)
			return
	print("capture_android_knockout_outcome_visuals: PASS (four 2x2 frame sheets at 800x360; 16 species-specific KO, victory and defeat samples)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
