extends SceneTree


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(800, 360)
	await process_frame
	var exploration = load("res://scenes/exploration.tscn").instantiate()
	root.add_child(exploration)
	current_scene = exploration
	await process_frame
	await process_frame
	exploration.set_process(false)
	exploration.set_physics_process(false)
	var hud_frame := root.get_texture().get_image()
	if hud_frame.get_width() != 800 or hud_frame.get_height() != 360:
		push_error("Expected exact 800x360 exploration HUD capture, got %dx%d" % [hud_frame.get_width(), hud_frame.get_height()])
		quit(1)
		return
	var hud_output := ProjectSettings.globalize_path("res://.agent/evidence/android-exploration-hud-alpha54-800x360.png")
	if hud_frame.save_png(hud_output) != OK:
		push_error("Could not save the Android exploration HUD capture")
		quit(1)
		return
	for species_index in range(exploration.roster.size()):
		exploration.player_index = species_index
		exploration._update_creature()
		var fighter: Dictionary = exploration.roster[species_index]
		var species_id := str(fighter.id)
		var run_path := "res://assets/art/animation_sources/%s-run-strip-v1.png" % species_id.replace("_", "-")
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			exploration.player_run_elapsed = float(frame_index) * exploration.EXPLORATION_RUN_FRAME_SECONDS + 0.001
			exploration._move_player(Vector2.RIGHT, 0.0)
			if exploration.player_sprite.texture == null or exploration.player_sprite.texture.resource_path != run_path or exploration.player_sprite.frame != frame_index:
				push_error("exploration run frame %d was not selected for %s" % [frame_index, species_id])
				quit(1)
				return
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected exact 800x360 exploration capture, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			var destination := Vector2i((frame_index % 2) * 800, int(frame_index / 2) * 360)
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-exploration-run-frames-800x360.png" % species_id)
		if contact.save_png(output) != OK:
			push_error("Could not save exploration frame captures for %s" % species_id)
			quit(1)
			return
	for fighter in exploration.roster:
		var evolution_id := str(fighter.evolution_id)
		var evolution: Dictionary = exploration.evolutions[evolution_id]
		exploration.profile_store.creatures[str(fighter.id)] = {"level": int(evolution.level)}
		exploration.player_index = exploration.roster.find(fighter)
		exploration._update_creature()
		var evolution_name := str(evolution.name).to_lower()
		for animation_state in ["idle", "run"]:
			var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
			for frame_index in range(4):
				if animation_state == "idle":
					exploration.world_clock = float(frame_index) * 0.42 + 0.001
					exploration._move_player(Vector2.ZERO, 0.0)
				else:
					exploration.player_run_elapsed = float(frame_index) * exploration.EXPLORATION_RUN_FRAME_SECONDS + 0.001
					exploration._move_player(Vector2.RIGHT, 0.0)
				var expected_path := "res://assets/art/animation_sources/%s-%s-strip-v1.png" % [evolution_name, animation_state]
				if exploration.player_sprite.texture == null or exploration.player_sprite.texture.resource_path != expected_path or exploration.player_sprite.frame != frame_index:
					push_error("%s frame %d was not selected for evolved %s" % [animation_state, frame_index, evolution_name])
					quit(1)
					return
				await process_frame
				var rendered := root.get_texture().get_image()
				if rendered.get_width() != 800 or rendered.get_height() != 360:
					push_error("Expected exact 800x360 evolved exploration capture, got %dx%d" % [rendered.get_width(), rendered.get_height()])
					quit(1)
					return
				var destination := Vector2i((frame_index % 2) * 800, int(frame_index / 2) * 360)
				contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
			var output := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-exploration-%s-frames-800x360.png" % [evolution_name, animation_state])
			if contact.save_png(output) != OK:
				push_error("Could not save evolved exploration frame captures for %s %s" % [evolution_name, animation_state])
				quit(1)
				return
	print("capture_android_exploration_move_frames: PASS (four species and four evolutions; distinct idle/run frames captured in exact 800x360 Android landscape)")
	current_scene = null
	exploration.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
