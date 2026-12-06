extends SceneTree


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(800, 360)
	await process_frame
	var race = load("res://scenes/minigames/ground_race.tscn").instantiate()
	root.add_child(race)
	current_scene = race
	await process_frame
	race.set_process(false)
	race.set_physics_process(false)
	race.race_started = true
	race._update_hud()
	race.queue_redraw()
	var roster_file := FileAccess.open("res://content/arena_roster.json", FileAccess.READ)
	var roster: Dictionary = JSON.parse_string(roster_file.get_as_text())
	for fighter in roster.get("fighters", []):
		var species_id := str(fighter.id)
		race._configure_racer_animation(race.player_sprite, species_id, 0.105)
		var run_path := "res://assets/art/animation_sources/%s-run-strip-v1.png" % species_id.replace("_", "-")
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			race.player_animation_elapsed = float(frame_index) * race.RUN_FRAME_SECONDS
			race._update_racer_animations(0.0)
			if race.player_sprite.texture == null or race.player_sprite.texture.resource_path != run_path or race.player_sprite.frame != frame_index:
				push_error("Ground race run frame %d was not selected for %s" % [frame_index, species_id])
				quit(1)
				return
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected exact 800x360 ground race capture, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			var destination := Vector2i((frame_index % 2) * 800, int(frame_index / 2) * 360)
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-ground-race-%s-run-frames-800x360.png" % species_id)
		if contact.save_png(output) != OK:
			push_error("Could not save ground race frames for %s" % species_id)
			quit(1)
			return
	print("capture_android_ground_race_frames: PASS (four species, four real run frames each, exact 800x360 Android landscape captures)")
	current_scene = null
	race.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
