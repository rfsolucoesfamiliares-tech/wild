extends SceneTree

const EVOLUTIONS := [
	{"index": 0, "id": "ember_fox_evolved", "name": "cindercrest"},
	{"index": 1, "id": "moss_badger_evolved", "name": "bramblefort"},
	{"index": 2, "id": "river_otter_evolved", "name": "tidecrest"},
	{"index": 3, "id": "amber_beetle_evolved", "name": "auricrystal"},
]
const FRAME_TIMES := [0.0, 0.22, 0.44, 0.66]


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(640, 360)
	await process_frame
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	arena.set_process(false)
	arena.set_physics_process(false)
	var adapter: Node = arena.get_node("AttackAnimationVisuals")
	adapter.set_process(false)
	for evolution in EVOLUTIONS:
		arena.player_species_index = int(evolution.index)
		arena.player_is_evolved = true
		arena._update_player_appearance()
		arena.ended = false
		arena.player_attack_flash = 0.0
		arena.player_special_pending = false
		arena.player_hit_flash = 0.0
		arena.player_guarding = false
		arena.player_dash_animation_timer = 0.0
		arena.player_animation_state = 0
		var sheet := Image.create(1280, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			arena.player_animation_time = float(FRAME_TIMES[frame_index])
			var state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			var expected := "%s-idle-strip-v1.png" % str(evolution.name)
			if arena.player_sprite.hframes != 4 or arena.player_sprite.frame != frame_index or not arena.player_sprite.texture.resource_path.ends_with(expected):
				push_error("Evolved idle selection failed for %s frame %d" % [str(evolution.id), frame_index])
				quit(1)
				return
			if str(arena._simulation_state_hash()) != state_hash:
				push_error("Evolved idle selection changed deterministic state for %s" % str(evolution.id))
				quit(1)
				return
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 640 or rendered.get_height() != 360:
				push_error("Expected Android landscape viewport 640x360, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			sheet.blit_rect(rendered, Rect2i(0, 0, 640, 360), Vector2i((frame_index % 2) * 640, (frame_index / 2) * 360))
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-evolved-idle-%s-640x360.png" % str(evolution.name))
		if sheet.save_png(output) != OK:
			push_error("Could not save evolved idle capture for %s" % str(evolution.name))
			quit(1)
			return
		print("Captured four evolved idle frames for %s at 640x360" % str(evolution.id))
	print("capture_android_evolved_idle: PASS (four evolved forms, four distinct runtime idle frames each, landscape 640x360)")
	current_scene = null
	arena.queue_free()
	await process_frame
	quit(0)
