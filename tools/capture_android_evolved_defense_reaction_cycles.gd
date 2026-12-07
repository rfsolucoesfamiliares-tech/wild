extends SceneTree

const EVOLUTIONS := [
	{"index": 0, "id": "ember_fox_evolved", "name": "cindercrest"},
	{"index": 1, "id": "moss_badger_evolved", "name": "bramblefort"},
	{"index": 2, "id": "river_otter_evolved", "name": "tidecrest"},
	{"index": 3, "id": "amber_beetle_evolved", "name": "auricrystal"},
]
const GUARD_TIMES := [0.001, 0.121, 0.241, 0.361]
const HIT_TIMES := [0.001, 0.046, 0.091, 0.136]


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
		for state in ["guard", "hit-reaction", "knockdown-recovery", "match-outcome"]:
			var asset := "%s-%s-strip-v1.png" % [str(evolution.name), str(state)]
			var sheet := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
			for frame_index in range(4):
				var expected_asset := asset
				arena.player_attack_flash = 0.0
				arena.player_special_pending = false
				arena.player_attack_heavy = false
				arena.player_dash_animation_timer = 0.0
				arena.player_hit_flash = 0.0
				if state == "guard":
					arena.ended = false
					arena.player_guarding = true
					arena.player_animation_state = 6 # FighterAnim.GUARD.
					arena.player_animation_time = GUARD_TIMES[frame_index]
				elif state == "hit-reaction":
					arena.ended = false
					arena.player_guarding = false
					arena.player_animation_state = 4 # FighterAnim.HIT.
					arena.player_hit_flash = 0.18
					arena.player_hit_elapsed = HIT_TIMES[frame_index]
				elif state == "knockdown-recovery":
					arena.ended = false
					arena.player_guarding = false
					var recovery_duration: float = float(arena._recovery_invulnerability_duration(arena._current_fighter()))
					if frame_index == 0:
						arena.player_animation_state = 13 # FighterAnim.KNOCKED_DOWN.
						arena.player_knockdown_timer = 0.7
						arena.player_recovery_invulnerability_timer = 0.0
						arena.player_animation_time = 0.0
					else:
						arena.player_animation_state = 14 # FighterAnim.RECOVER.
						arena.player_knockdown_timer = 0.0
						arena.player_recovery_invulnerability_timer = recovery_duration * float(4 - frame_index) / 3.0
						arena.player_animation_time = [0.0, 0.001, recovery_duration * 0.4, recovery_duration * 0.75][frame_index]
				else:
					arena.ended = true
					arena.match_won_for_blue = frame_index >= 2
					arena.match_end_visual_elapsed = [0.0, 0.7, 0.0, 0.32][frame_index]
					if frame_index == 0:
						expected_asset = "%s-knockout-strip-v2.png" % str(evolution.name)
				arena._update_hud()
				var state_hash := str(arena._simulation_state_hash())
				adapter._process(0.0)
				if arena.player_sprite.frame != frame_index or not arena.player_sprite.texture.resource_path.ends_with(expected_asset) or str(arena._simulation_state_hash()) != state_hash:
					push_error("Evolved %s frame %d or deterministic state failed for %s" % [str(state), frame_index, str(evolution.id)])
					quit(1)
					return
				await process_frame
				var rendered := root.get_texture().get_image()
				if rendered.get_width() != 800 or rendered.get_height() != 360:
					push_error("Expected Android landscape viewport 800x360, got %dx%d" % [rendered.get_width(), rendered.get_height()])
					quit(1)
					return
				sheet.blit_rect(rendered, Rect2i(0, 0, 800, 360), Vector2i((frame_index % 2) * 800, (frame_index / 2) * 360))
			var path := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-%s-alpha62-800x360.png" % [str(evolution.name), str(state)])
			if sheet.save_png(path) != OK:
				push_error("Could not save evolved %s capture for %s" % [str(state), str(evolution.name)])
				quit(1)
				return
			print("Captured four evolved %s %s frames at 800x360" % [str(evolution.name), str(state)])
		arena.ended = false
		arena._update_hud()
		arena.player_guarding = false
		arena.player_hit_flash = 0.0
		arena.player_animation_state = 0
		adapter._process(0.0)
	print("capture_android_evolved_defense_reaction_cycles: PASS (all evolved guard/hit/recovery/outcome, native landscape 800x360)")
	current_scene = null
	arena.queue_free()
	await process_frame
	quit(0)
