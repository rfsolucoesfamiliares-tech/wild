extends SceneTree


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(800, 360)
	await process_frame
	var game = load("res://scenes/minigames/aquatic_race.tscn").instantiate()
	game.profile_path = "user://aquatic_bg_capture_profile.json"
	game.inventory_path = "user://aquatic_bg_capture_inventory.json"
	game.record_path = "user://aquatic_bg_capture_records.json"
	root.add_child(game)
	current_scene = game
	await process_frame
	game.set_process(false)
	game.set_physics_process(false)
	await process_frame
	var rendered := root.get_texture().get_image()
	if rendered.get_width() != 800 or rendered.get_height() != 360:
		push_error("Expected 800x360 Android landscape capture, got %dx%d" % [rendered.get_width(), rendered.get_height()])
		quit(1)
		return
	var output := ProjectSettings.globalize_path("res://.agent/evidence/android-aquatic-race-background-alpha18-800x360.png")
	if rendered.save_png(output) != OK:
		push_error("Could not save aquatic race background capture")
		quit(1)
		return
	print("capture_android_aquatic_race_background: PASS (exact 800x360 landscape runtime capture with racers and HUD)")
	current_scene = null
	game.queue_free()
	await process_frame
	quit(0)
