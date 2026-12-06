extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var texture: Texture2D = load("res://assets/backgrounds/aquatic-race-background-v1.png")
	assert(texture != null, "aquatic race background must be imported for Android")
	assert(texture.get_size() == Vector2(640.0, 360.0), "aquatic race art must match the landscape base canvas")
	var image := texture.get_image()
	assert(image.get_format() == Image.FORMAT_RGB8, "aquatic race art must be an opaque RGB texture")
	var sampled_colors: Dictionary = {}
	for y in range(0, 360, 12):
		for x in range(0, 640, 12):
			sampled_colors[image.get_pixel(x, y).to_html(false)] = true
	assert(sampled_colors.size() > 100, "aquatic backdrop should retain rich texture and color variation")
	var game = load("res://scenes/minigames/aquatic_race.tscn").instantiate()
	game.profile_path = "user://aquatic_bg_smoke_profile.json"
	game.inventory_path = "user://aquatic_bg_smoke_inventory.json"
	game.record_path = "user://aquatic_bg_smoke_records.json"
	root.add_child(game)
	await process_frame
	assert(game.player_sprite.texture != null and game.rival_sprite.texture != null, "both aquatic racers must render over the authored background")
	assert(game.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "aquatic background should preserve crisp pixel-art filtering")
	print("aquatic_race_background_visual_smoke: PASS (authored RGB 640x360 texture, >100 sampled colors, both racers retained)")
	game.queue_free()
	await process_frame
	for suffix in ["profile.json", "profile.json.tmp", "inventory.json", "inventory.json.tmp", "records.json"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://aquatic_bg_smoke_%s" % suffix))
	quit(0)
