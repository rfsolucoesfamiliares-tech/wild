extends SceneTree

const EVOLUTIONS := [
	{"index": 0, "id": "ember_fox_evolved", "name": "cindercrest", "windup": 0.2, "impact": 0.12},
	{"index": 1, "id": "moss_badger_evolved", "name": "bramblefort", "windup": 0.2, "impact": 0.12},
	{"index": 2, "id": "river_otter_evolved", "name": "tidecrest", "windup": 0.2, "impact": 0.12},
	{"index": 3, "id": "amber_beetle_evolved", "name": "auricrystal", "windup": 0.2, "impact": 0.12},
]
const ELAPSED := [0.0, 0.18, 0.27, 0.4]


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
	for evolution in EVOLUTIONS:
		arena.player_species_index = int(evolution.index)
		arena.player_is_evolved = true
		arena._update_player_appearance()
		arena.player_animation_state = 2 # FighterAnim.ATTACK.
		arena.player_attack_heavy = false
		arena.player_attack_flash = 0.0
		arena.player_special_windup = float(evolution.windup)
		arena.player_special_impact = float(evolution.impact)
		arena.player_special_pending = true
		var sheet := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			arena.player_special_elapsed = ELAPSED[frame_index]
			var state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			if arena.player_sprite.frame != frame_index or not arena.player_sprite.texture.resource_path.contains("special-attack-strip") or str(arena._simulation_state_hash()) != state_hash:
				push_error("Evolved special frame or deterministic state failed for %s frame %d" % [str(evolution.id), frame_index])
				quit(1)
				return
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected Android phone landscape viewport 800x360, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			sheet.blit_rect(rendered, Rect2i(0, 0, 800, 360), Vector2i((frame_index % 2) * 800, (frame_index / 2) * 360))
		var path := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-special-attack-alpha62-800x360.png" % str(evolution.name))
		if sheet.save_png(path) != OK:
			push_error("Could not save evolved Android special attack capture for %s" % str(evolution.name))
			quit(1)
			return
		arena.player_special_pending = false
		adapter._process(0.0)
		print("Captured four evolved %s special attack frames at phone landscape 800x360" % str(evolution.name))
	print("capture_android_evolved_special_attack_cycles: PASS (Cindercrest/Bramblefort/Tidecrest/Auricrystal, phone landscape 800x360)")
	current_scene = null
	arena.queue_free()
	await process_frame
	quit(0)
