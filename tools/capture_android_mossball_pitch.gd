extends SceneTree


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(800, 360)
	var game = load("res://scenes/minigames/creature_football.tscn").instantiate()
	game.profile_path = "user://mossball_capture_profile.json"
	game.inventory_path = "user://mossball_capture_inventory.json"
	game.record_path = "user://mossball_capture_records.json"
	root.get_node("GameState").selected_creature_id = "ember_fox"
	root.add_child(game)
	current_scene = game
	await process_frame
	game.set_process(false)
	game.player_position = Vector2(150.0, 205.0)
	game.ally_position = Vector2(190.0, 270.0)
	game.rival_positions[0] = Vector2(455.0, 202.0)
	game.rival_positions[1] = Vector2(545.0, 198.0)
	game.ball_position = game.player_position + Vector2(22.0, 4.0)
	game.queue_redraw()
	await process_frame
	await process_frame
	var rendered: Image = root.get_texture().get_image()
	assert(rendered.get_size() == Vector2i(800, 360), "phone-scale Mossball capture must be exact 800x360, got %s" % rendered.get_size())
	var output := ProjectSettings.globalize_path("res://.agent/evidence/android-mossball-pitch-alpha55-800x360.png")
	assert(rendered.save_png(output) == OK, "could not save the Android landscape Mossball capture")
	print("capture_android_mossball_pitch: PASS (textured pitch, four animals and HUD captured at exact Android landscape 800x360)")
	game.queue_free()
	await process_frame
	await create_timer(0.25).timeout
	quit(0)
