extends SceneTree


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var game = load("res://scenes/minigames/creature_football.tscn").instantiate()
	game.profile_path = "user://mossball_visual_profile_%s.json" % Time.get_ticks_usec()
	game.inventory_path = "user://mossball_visual_inventory_%s.json" % Time.get_ticks_usec()
	game.record_path = "user://mossball_visual_records_%s.json" % Time.get_ticks_usec()
	root.add_child(game)
	current_scene = game
	await process_frame
	var texture: Texture2D = game.FOOTBALL_BACKGROUND_TEXTURE
	assert(texture.resource_path.ends_with("mossball-pitch-background-v1.png"), "Mossball should render its authored meadow pitch texture")
	assert(texture.get_size() == Vector2(640.0, 360.0), "Mossball pitch art should cover the 640x360 landscape canvas")
	var image := texture.get_image()
	var colors: Dictionary = {}
	for y in range(86, 320, 5):
		for x in range(40, 600, 7):
			colors[image.get_pixel(x, y)] = true
	assert(colors.size() > 140, "central pitch area should retain rich material color variation")
	assert(game.animal_nodes.size() == 4 and game.FIELD == Rect2(40.0, 86.0, 560.0, 234.0), "texture replacement should preserve the existing play area and animal roster")
	print("mossball_pitch_visual_smoke: PASS (authored RGB texture, 640x360 landscape canvas, rich central pitch detail, existing play area and roster retained)")
	game.queue_free()
	await process_frame
	await create_timer(0.25).timeout
	quit(0)
