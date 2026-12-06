extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var texture: Texture2D = load("res://assets/backgrounds/rootstone-arena-background-v1.png")
	assert(texture != null, "Rootstone arena backdrop must be imported for Android")
	assert(texture.get_size() == Vector2(640.0, 360.0), "arena backdrop must match the virtual landscape resolution")
	var image := texture.get_image()
	assert(image.get_format() == Image.FORMAT_RGB8, "arena backdrop should be an opaque RGB image")
	var sampled_colors: Dictionary = {}
	for y in range(0, 360, 16):
		for x in range(0, 640, 16):
			sampled_colors[image.get_pixel(x, y).to_html(false)] = true
	assert(sampled_colors.size() > 100, "arena backdrop should retain rich material color variation")
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	assert(arena.player_sprite.texture != null and arena.rival_sprite.texture != null, "arena fighters should remain visible over authored backdrop")
	print("arena_background_visual_smoke: PASS (authored RGB 640x360 background, material color variation, combat sprites retained)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
