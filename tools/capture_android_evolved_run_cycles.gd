extends SceneTree

const EVOLUTIONS := [
	{"index": 0, "id": "ember_fox_evolved", "name": "cindercrest"},
	{"index": 1, "id": "moss_badger_evolved", "name": "bramblefort"},
	{"index": 2, "id": "river_otter_evolved", "name": "tidecrest"},
	{"index": 3, "id": "amber_beetle_evolved", "name": "auricrystal"},
]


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
		arena.player_animation_state = 1 # FighterAnim.MOVE.
		var sheet := Image.create(1280, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			arena.player_animation_time = float(frame_index) * 0.12
			adapter._process(0.0)
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 640 or rendered.get_height() != 360:
				push_error("Expected native Android landscape viewport 640x360, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			sheet.blit_rect(rendered, Rect2i(0, 0, 640, 360), Vector2i((frame_index % 2) * 640, (frame_index / 2) * 360))
		var path := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-run-frames-640x360.png" % str(evolution.name))
		if sheet.save_png(path) != OK:
			push_error("Could not save evolved Android run-cycle capture for %s" % str(evolution.name))
			quit(1)
			return
		print("Captured four %s evolved run frames at 640x360" % str(evolution.name))
	print("capture_android_evolved_run_cycles: PASS (Cindercrest, Bramblefort, Tidecrest and Auricrystal, native landscape 640x360)")
	current_scene = null
	arena.queue_free()
	await process_frame
	quit(0)
