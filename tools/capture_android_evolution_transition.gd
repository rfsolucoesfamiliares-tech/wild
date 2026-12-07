extends SceneTree

const FORMS := [
	{"index":0,"evolution":"ember_fox_evolved","name":"cindercrest"},
	{"index":1,"evolution":"moss_badger_evolved","name":"bramblefort"},
	{"index":2,"evolution":"river_otter_evolved","name":"tidecrest"},
	{"index":3,"evolution":"amber_beetle_evolved","name":"auricrystal"},
]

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
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://.agent/evidence"))
	for form in FORMS:
		arena.player_species_index = int(form.index)
		var fighter: Dictionary = arena._current_fighter()
		arena.player_is_evolved = false
		arena._update_player_appearance()
		var transition_source: Texture2D = arena.player_sprite.texture
		var transition_scale: Vector2 = arena.player_sprite.scale
		var transition_hframes: int = arena.player_sprite.hframes
		var transition_frame: int = arena.player_sprite.frame
		arena.player_is_evolved = true
		arena._update_player_appearance()
		adapter.play_evolution_transition(
			str(fighter.get("evolution_id", "")), true,
			transition_source, transition_scale, transition_hframes, transition_frame
		)
		var contact := Image.create(2400, 720, false, Image.FORMAT_RGBA8)
		for frame in range(5):
			adapter._process(0.02 if frame == 0 else 0.14)
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_size() != Vector2i(800, 360):
				push_error("Expected Android phone landscape 800x360; got %s" % rendered.get_size())
				quit(1)
				return
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), Vector2i((frame % 3) * 800, (frame / 3) * 360))
			rendered = null
		var path := ProjectSettings.globalize_path("res://.agent/evidence/android-evolution-transition-v2-%s-alpha62-800x360.png" % form.name)
		if contact.save_png(path) != OK:
			push_error("Failed to save %s" % path)
			quit(1)
			return
		print("Captured %s evolution transition at Android phone scale 800x360" % form.name)
		contact = null
	current_scene = null
	arena.queue_free()
	await process_frame
	arena = null
	adapter = null
	await process_frame
	await process_frame
	print("capture_android_evolution_transition: PASS (four evolved forms, five runtime phases, 800x360 landscape)")
	quit(0)
