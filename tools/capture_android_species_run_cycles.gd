extends SceneTree

const SPECIES := [
	{"id": "ember_fox", "index": 0},
	{"id": "moss_badger", "index": 1},
	{"id": "river_otter", "index": 2},
	{"id": "amber_beetle", "index": 3},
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
	for species in SPECIES:
		arena.player_species_index = int(species.index)
		arena.player_is_moving = true
		arena.player_animation_state = 1 # FighterAnim.MOVE.
		var sheet := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			arena.player_animation_time = float(frame_index) * 0.12
			adapter._process(0.0)
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected 800x360 landscape viewport, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			sheet.blit_rect(rendered, Rect2i(0, 0, 800, 360), Vector2i((frame_index % 2) * 800, (frame_index / 2) * 360))
		var path := ProjectSettings.globalize_path("res://.agent/evidence/android-run-cycle-%s-800x360.png" % str(species.id))
		if sheet.save_png(path) != OK:
			push_error("Could not save Android landscape run-cycle capture for %s" % str(species.id))
			quit(1)
			return
		print("Captured four %s runtime frames at 800x360" % str(species.id))
	print("capture_android_species_run_cycles: PASS (all four playable species, landscape 800x360)")
	arena.queue_free()
	await process_frame
	quit(0)
