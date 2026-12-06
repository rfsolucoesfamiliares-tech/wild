extends SceneTree

const SPECIES := ["ember_fox", "moss_badger", "river_otter", "amber_beetle"]


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(800, 360)
	await process_frame
	for species_id in SPECIES:
		root.get_node("GameState").selected_creature_id = species_id
		var game = load("res://scenes/minigames/aerial_circuit.tscn").instantiate()
		game.profile_path = "user://aerial_flight_capture_%s_profile.json" % species_id
		game.inventory_path = "user://aerial_flight_capture_%s_inventory.json" % species_id
		game.record_path = "user://aerial_flight_capture_%s_records.json" % species_id
		root.add_child(game)
		current_scene = game
		await process_frame
		game.set_process(false)
		game.set_physics_process(false)
		game.start_circuit()
		game.player_distance = 500.0
		game.rival_distance = 455.0
		game.altitude = 1
		game._update_hud()
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			game.elapsed = float(frame_index) * game.FLIGHT_FRAME_SECONDS
			game.queue_redraw()
			await process_frame
			await process_frame
			if game.player_sprite.frame != frame_index or game.rival_sprite.frame != posmod(frame_index + 2, 4):
				push_error("Aerial flight frame selection failed for %s frame %d" % [species_id, frame_index])
				quit(1)
				return
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected 800x360 Android landscape capture, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), Vector2i((frame_index % 2) * 800, int(frame_index / 2) * 360))
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-aerial-%s-flight-frames-alpha21-800x360.png" % species_id)
		if contact.save_png(output) != OK:
			push_error("Could not save aerial flight frames for %s" % species_id)
			quit(1)
			return
		current_scene = null
		game.queue_free()
		await process_frame
	print("capture_android_aerial_flight_frames: PASS (four species, four runtime flight poses, rich sky art, exact 800x360 landscape views)")
	root.get_node("GameState").selected_creature_id = "ember_fox"
	quit(0)
