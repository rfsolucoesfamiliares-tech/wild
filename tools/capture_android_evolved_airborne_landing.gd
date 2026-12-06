extends SceneTree

const EVOLUTIONS := [
	{"index": 0, "id": "ember_fox_evolved", "name": "cindercrest"},
	{"index": 1, "id": "moss_badger_evolved", "name": "bramblefort"},
	{"index": 2, "id": "river_otter_evolved", "name": "tidecrest"},
	{"index": 3, "id": "amber_beetle_evolved", "name": "auricrystal"},
]
const FLIGHT_CASES := [
	{"state": 9, "time": 0.0, "frame": 0},
	{"state": 9, "time": 0.081, "frame": 1},
	{"state": 10, "time": 0.0, "frame": 2},
	{"state": 10, "time": 0.131, "frame": 3},
]
const LAND_CASES := [0.001, 0.031, 0.061, 0.091]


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
		for state_name in ["airborne", "landing"]:
			var asset := "%s-%s-strip-v1.png" % [str(evolution.name), str(state_name)]
			var cases: Array = FLIGHT_CASES if state_name == "airborne" else []
			if state_name == "landing":
				for frame_index in range(LAND_CASES.size()):
					cases.append({"state": 11, "time": LAND_CASES[frame_index], "frame": frame_index})
			var sheet := Image.create(1280, 720, false, Image.FORMAT_RGBA8)
			for frame_index in range(4):
				var capture_case: Dictionary = cases[frame_index]
				arena.ended = false
				arena.player_attack_flash = 0.0
				arena.player_special_pending = false
				arena.player_attack_heavy = false
				arena.player_dash_animation_timer = 0.0
				arena.player_hit_flash = 0.0
				arena.player_guarding = false
				arena.player_animation_state = int(capture_case.state)
				arena.player_animation_time = float(capture_case.time)
				var state_hash := str(arena._simulation_state_hash())
				adapter._process(0.0)
				if arena.player_sprite.frame != int(capture_case.frame) or not arena.player_sprite.texture.resource_path.ends_with(asset) or str(arena._simulation_state_hash()) != state_hash:
					push_error("Evolved %s frame %d or deterministic state failed for %s" % [str(state_name), frame_index, str(evolution.id)])
					quit(1)
					return
				await process_frame
				var rendered := root.get_texture().get_image()
				if rendered.get_width() != 640 or rendered.get_height() != 360:
					push_error("Expected Android landscape viewport 640x360, got %dx%d" % [rendered.get_width(), rendered.get_height()])
					quit(1)
					return
				sheet.blit_rect(rendered, Rect2i(0, 0, 640, 360), Vector2i((frame_index % 2) * 640, (frame_index / 2) * 360))
			var path := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-%s-640x360.png" % [str(evolution.name), str(state_name)])
			if sheet.save_png(path) != OK:
				push_error("Could not save evolved %s capture for %s" % [str(state_name), str(evolution.name)])
				quit(1)
				return
			print("Captured four evolved %s %s frames at 640x360" % [str(evolution.name), str(state_name)])
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
	print("capture_android_evolved_airborne_landing: PASS (all four evolved forms, landscape 640x360)")
	current_scene = null
	arena.queue_free()
	await process_frame
	quit(0)
