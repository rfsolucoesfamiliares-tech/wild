extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	await process_frame
	var arena_background: Texture2D = load("res://assets/backgrounds/rootstone-arena-background-v1.png")
	assert(arena_background != null and arena_background.get_width() == 640 and arena_background.get_height() == 360, "arena should render its authored 640x360 Android background texture")
	var adapter: Node = arena.get_node("AttackAnimationVisuals")
	var sprite: Sprite2D = arena.player_sprite
	var expected_attacks := {
		"ember_fox": "ember-fox-bite-attack-strip-v1.png",
		"moss_badger": "moss-badger-shoulder-ram-strip-v1.png",
		"river_otter": "river-otter-water-tail-sweep-strip-v1.png",
		"amber_beetle": "amber-beetle-horn-thrust-strip-v1.png",
	}
	var expected_heavy_attacks := {
		"ember_fox": "ember-fox-heavy-attack-strip-v1.png",
		"moss_badger": "moss-badger-heavy-attack-strip-v1.png",
		"river_otter": "river-otter-heavy-attack-strip-v1.png",
		"amber_beetle": "amber-beetle-heavy-attack-strip-v1.png",
	}
	for species_index in range(arena.arena_roster.size()):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var species_id := str(fighter.id)
		var idle_path := str(fighter.idle_animation)
		var idle_strip: Texture2D = load(idle_path)
		var idle_image := idle_strip.get_image()
		assert(idle_image.get_width() == 2172 and idle_image.get_height() == 724, "%s idle strip should contain four 543x724 frames" % species_id)
		assert(idle_image.get_pixel(0, 0).a == 0.0, "%s idle strip must preserve transparent background" % species_id)
		var idle_frame_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := idle_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			idle_frame_hashes.append(digest.finish().hex_encode())
		for left in range(idle_frame_hashes.size()):
			for right in range(left + 1, idle_frame_hashes.size()):
				assert(idle_frame_hashes[left] != idle_frame_hashes[right], "%s idle frames %d and %d must be distinct drawings" % [species_id, left, right])
		arena.player_animation_state = 0 # FighterAnim.IDLE.
		for frame_index in range(4):
			arena.player_animation_time = float(frame_index) * 0.22
			var idle_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(str(sprite.texture.resource_path) == idle_path and sprite.hframes == 4 and sprite.frame == frame_index, "%s idle loop should present authored frame %d" % [species_id, frame_index])
			assert(str(arena._simulation_state_hash()) == idle_state_hash, "%s idle frame selection must not mutate deterministic combat state" % species_id)
		arena.player_attack_duration = 0.4
		arena.player_attack_windup = 0.1
		arena.player_attack_impact = 0.1
		arena.player_attack_elapsed = 0.0
		arena.player_attack_flash = 0.4
		var state_before_visual := str(arena._simulation_state_hash())
		adapter._process(0.0)
		assert(str(sprite.texture.resource_path).ends_with(str(expected_attacks[species_id])), "%s should show its anatomy-specific attack strip" % species_id)
		assert(sprite.hframes == 4 and sprite.frame == 0, "%s windup should display anticipation" % species_id)
		assert(str(arena._simulation_state_hash()) == state_before_visual, "%s visual frame selection must not mutate deterministic combat state" % species_id)

		arena.player_attack_elapsed = 0.09
		adapter._process(0.0)
		assert(sprite.frame == 1, "%s late windup should display its launch frame" % species_id)
		arena.player_attack_elapsed = 0.16
		adapter._process(0.0)
		assert(sprite.frame == 2, "%s active impact should display its contact frame" % species_id)
		arena.player_attack_elapsed = 0.3
		adapter._process(0.0)
		assert(sprite.frame == 3, "%s recovery should display its settling frame" % species_id)
		arena.player_attack_flash = 0.0
		adapter._process(0.0)
		assert(str(sprite.texture.resource_path) == idle_path and sprite.hframes == 4, "%s attack end should restore its own idle strip" % species_id)

		var heavy_asset := str(expected_heavy_attacks[species_id])
		var heavy_strip: Texture2D = load("res://assets/art/animation_sources/%s" % heavy_asset)
		var heavy_image := heavy_strip.get_image()
		assert(heavy_image.get_width() == 2172 and heavy_image.get_height() == 724, "%s heavy attack strip should contain four 543x724 frames" % species_id)
		assert(heavy_image.get_pixel(0, 0).a == 0.0, "%s heavy attack strip must preserve transparent background" % species_id)
		var heavy_frame_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := heavy_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			heavy_frame_hashes.append(digest.finish().hex_encode())
		for left in range(heavy_frame_hashes.size()):
			for right in range(left + 1, heavy_frame_hashes.size()):
				assert(heavy_frame_hashes[left] != heavy_frame_hashes[right], "%s heavy attack frames %d and %d must be distinct drawings" % [species_id, left, right])
		arena.player_attack_heavy = true
		arena.player_attack_flash = 0.4
		for phase in [{"time":0.0,"frame":0},{"time":0.09,"frame":1},{"time":0.16,"frame":2},{"time":0.3,"frame":3}]:
			arena.player_attack_elapsed = float(phase.time)
			var heavy_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(str(sprite.texture.resource_path).ends_with(heavy_asset) and sprite.hframes == 4 and sprite.frame == int(phase.frame), "%s heavy attack at %s should display authored frame %d" % [species_id, phase.time, phase.frame])
			assert(str(arena._simulation_state_hash()) == heavy_state_hash, "%s heavy attack frame selection must not mutate deterministic combat state" % species_id)
		arena.player_attack_heavy = false
		arena.player_attack_flash = 0.0
		adapter._process(0.0)
		assert(str(sprite.texture.resource_path) == idle_path, "%s heavy attack end should restore idle art" % species_id)

	arena.rival_team[0].fighter_index = 1
	arena.rival_team[0].id = str(arena.arena_roster[1].id)
	arena.rival_hit_flash = 0.0
	arena.rival_special_pending = false
	arena.rival_animation_state = 0
	arena.rival_attack_flash = 0.4
	arena.rival_attack_elapsed = 0.09
	adapter._process(0.0)
	assert(str(arena.rival_sprite.texture.resource_path).ends_with("moss-badger-shoulder-ram-strip-v1.png"), "rival attack should resolve the rival species' authored strip")
	arena.rival_team[0].attack_heavy = true
	var rival_fighter_for_visual: Dictionary = arena.arena_roster[int(arena.rival_team[0].fighter_index)]
	var rival_heavy_profile: Dictionary = rival_fighter_for_visual.get("attack_profile", {})
	var rival_heavy_windup := float(rival_heavy_profile.get("windup", 0.12)) + 0.12
	var rival_heavy_impact := float(rival_heavy_profile.get("impact", 0.08))
	var rival_heavy_phases := [
		{"time":0.0,"frame":0},
		{"time":(rival_heavy_windup * 0.72 + rival_heavy_windup + rival_heavy_impact * 0.35) * 0.5,"frame":1},
		{"time":rival_heavy_windup + rival_heavy_impact * 0.6,"frame":2},
		{"time":rival_heavy_windup + rival_heavy_impact + 0.02,"frame":3},
	]
	for phase in rival_heavy_phases:
		arena.rival_attack_elapsed = float(phase.time)
		var rival_heavy_hash := str(arena._simulation_state_hash())
		adapter._process(0.0)
		assert(arena.rival_sprite.texture.resource_path.ends_with("moss-badger-heavy-attack-strip-v1.png") and arena.rival_sprite.frame == int(phase.frame), "rival heavy attack expected frame %d, got %s frame %d at t=%.3f with heavy=%s" % [int(phase.frame), arena.rival_sprite.texture.resource_path, arena.rival_sprite.frame, float(phase.time), str(arena.rival_team[0].get("attack_heavy", false))])
		assert(str(arena._simulation_state_hash()) == rival_heavy_hash, "rival heavy frame selection must not mutate deterministic combat state")
	arena.rival_team[0].attack_heavy = false
	arena.rival_attack_flash = 0.0
	adapter._process(0.0)
	arena.rival_animation_state = 9 # FighterAnim.JUMP.
	arena.rival_animation_time = 0.09
	var rival_hash := str(arena._simulation_state_hash())
	adapter._process(0.0)
	assert(arena.rival_sprite.texture.resource_path.ends_with("moss-badger-airborne-strip-v1.png") and arena.rival_sprite.frame == 1, "rival jump should display its selected species' authored airborne frame")
	assert(str(arena._simulation_state_hash()) == rival_hash, "rival airborne frame selection must not mutate deterministic combat state")
	arena.rival_guarding = true
	arena.rival_animation_state = 6 # FighterAnim.GUARD.
	arena.rival_animation_time = 0.36
	var rival_guard_hash := str(arena._simulation_state_hash())
	adapter._process(0.0)
	assert(arena.rival_sprite.texture.resource_path.ends_with("moss-badger-guard-strip-v1.png") and arena.rival_sprite.frame == 3, "rival guard should display its selected species' authored defense frame")
	assert(str(arena._simulation_state_hash()) == rival_guard_hash, "rival guard frame selection must not mutate deterministic combat state")
	arena.rival_guarding = false
	arena.rival_team[0].dash_animation_remaining = 0.18
	arena.rival_team[0].dash_elapsed = 0.15
	arena.rival_animation_state = 3 # FighterAnim.DASH.
	var rival_dodge_hash := str(arena._simulation_state_hash())
	adapter._process(0.0)
	assert(arena.rival_sprite.texture.resource_path.ends_with("moss-badger-dodge-strip-v1.png") and arena.rival_sprite.frame == 3, "rival dodge should display its selected species' authored dodge frame")
	assert(str(arena._simulation_state_hash()) == rival_dodge_hash, "rival dodge frame selection must not mutate deterministic combat state")
	arena.rival_team[0].dash_animation_remaining = 0.0
	arena.rival_animation_state = 0
	adapter._process(0.0)

	arena.player_attack_flash = 0.0
	arena.player_special_pending = false
	arena.player_hit_flash = 0.0
	var run_asset_names := {
		"ember_fox": "ember-fox-run-strip-v1.png",
		"moss_badger": "moss-badger-run-strip-v1.png",
		"river_otter": "river-otter-run-strip-v1.png",
		"amber_beetle": "amber-beetle-run-strip-v1.png",
	}
	var airborne_asset_names := {
		"ember_fox": "ember-fox-airborne-strip-v1.png",
		"moss_badger": "moss-badger-airborne-strip-v1.png",
		"river_otter": "river-otter-airborne-strip-v1.png",
		"amber_beetle": "amber-beetle-airborne-strip-v1.png",
	}
	var landing_asset_names := {
		"ember_fox": "ember-fox-landing-strip-v1.png",
		"moss_badger": "moss-badger-landing-strip-v1.png",
		"river_otter": "river-otter-landing-strip-v1.png",
		"amber_beetle": "amber-beetle-landing-strip-v1.png",
	}
	var guard_asset_names := {
		"ember_fox": "ember-fox-guard-strip-v1.png",
		"moss_badger": "moss-badger-guard-strip-v1.png",
		"river_otter": "river-otter-guard-strip-v1.png",
		"amber_beetle": "amber-beetle-guard-strip-v1.png",
	}
	var dodge_asset_names := {
		"ember_fox": "ember-fox-dodge-strip-v1.png",
		"moss_badger": "moss-badger-dodge-strip-v1.png",
		"river_otter": "river-otter-dodge-strip-v1.png",
		"amber_beetle": "amber-beetle-dodge-strip-v1.png",
	}
	var recovery_asset_names := {
		"ember_fox": "ember-fox-knockdown-recovery-strip-v1.png",
		"moss_badger": "moss-badger-knockdown-recovery-strip-v1.png",
		"river_otter": "river-otter-knockdown-recovery-strip-v1.png",
		"amber_beetle": "amber-beetle-knockdown-recovery-strip-v1.png",
	}
	for species_index in range(arena.arena_roster.size()):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var species_id := str(fighter.id)
		var run_strip: Texture2D = load("res://assets/art/animation_sources/%s" % run_asset_names[species_id])
		var run_image := run_strip.get_image()
		assert(run_image.get_width() == 2172 and run_image.get_height() == 724, "%s run strip should use four 543x724 cells" % species_id)
		assert(run_image.get_pixel(0, 0).a == 0.0, "%s run strip must preserve transparent canvas" % species_id)
		var frame_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := run_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			frame_hashes.append(digest.finish().hex_encode())
		for left in range(frame_hashes.size()):
			for right in range(left + 1, frame_hashes.size()):
				assert(frame_hashes[left] != frame_hashes[right], "%s frames %d and %d must be genuinely different images" % [species_id, left, right])
		for movement_state in [1, 8]: # FighterAnim.MOVE and RUN.
			arena.player_animation_state = movement_state
			arena.player_animation_time = 0.0
			var run_state_hash := str(arena._simulation_state_hash())
			var frame_duration := 0.12 if movement_state == 1 else 0.085
			for frame_index in range(4):
				arena.player_animation_time = float(frame_index) * frame_duration
				adapter._process(0.0)
				assert(sprite.texture.resource_path.ends_with(str(run_asset_names[species_id])) and sprite.hframes == 4 and sprite.frame == frame_index, "%s state %d should display run frame %d" % [species_id, movement_state, frame_index])
				assert(str(arena._simulation_state_hash()) == run_state_hash, "%s run frame selection must not mutate deterministic combat state" % species_id)
		arena.player_animation_state = 0 # FighterAnim.IDLE.
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		assert(str(sprite.texture.resource_path) == str(fighter.idle_animation) and sprite.hframes == 4, "%s movement should restore its idle strip on stopping" % species_id)
		var airborne_asset := str(airborne_asset_names[species_id])
		var airborne_strip: Texture2D = load("res://assets/art/animation_sources/%s" % airborne_asset)
		var airborne_image := airborne_strip.get_image()
		assert(airborne_image.get_width() == 2172 and airborne_image.get_height() == 724, "%s airborne strip should use four 543x724 cells" % species_id)
		assert(airborne_image.get_pixel(0, 0).a == 0.0, "%s airborne strip must have transparent background" % species_id)
		var airborne_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := airborne_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			airborne_hashes.append(digest.finish().hex_encode())
		for left in range(airborne_hashes.size()):
			for right in range(left + 1, airborne_hashes.size()):
				assert(airborne_hashes[left] != airborne_hashes[right], "%s airborne frames %d and %d must be genuinely different images" % [species_id, left, right])
		for airborne_case in [{"state":9,"time":0.0,"frame":0},{"state":9,"time":0.09,"frame":1},{"state":10,"time":0.0,"frame":2},{"state":10,"time":0.14,"frame":3}]:
			arena.player_animation_state = int(airborne_case.state)
			arena.player_animation_time = float(airborne_case.time)
			var airborne_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(airborne_asset) and sprite.hframes == 4 and sprite.frame == int(airborne_case.frame), "%s airborne state %d at %s should show authored frame %d" % [species_id, airborne_case.state, airborne_case.time, airborne_case.frame])
			assert(str(arena._simulation_state_hash()) == airborne_hash, "%s airborne frame selection must not mutate deterministic combat state" % species_id)
		var landing_asset := str(landing_asset_names[species_id])
		var landing_strip: Texture2D = load("res://assets/art/animation_sources/%s" % landing_asset)
		var landing_image := landing_strip.get_image()
		assert(landing_image.get_width() == 2172 and landing_image.get_height() == 724 and landing_image.get_format() == Image.FORMAT_RGBA8, "%s landing strip should use four transparent 543x724 cells" % species_id)
		assert(landing_image.get_pixel(0, 0).a < 0.01, "%s landing strip must preserve transparency" % species_id)
		var landing_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := landing_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			landing_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(landing_hashes[left] != landing_hashes[right], "%s landing frames %d and %d must be genuinely different images" % [species_id, left, right])
		for frame_index in range(4):
			arena.player_animation_state = 11 # FighterAnim.LAND.
			arena.player_animation_time = float(frame_index) * 0.03 + 0.001
			var landing_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(landing_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s landing should display authored frame %d" % [species_id, frame_index])
			assert(str(arena._simulation_state_hash()) == landing_hash, "%s landing frame selection must not mutate deterministic combat state" % species_id)
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		assert(str(sprite.texture.resource_path) == str(fighter.idle_animation) and sprite.hframes == 4, "%s airborne animation should restore idle on landing end" % species_id)
		for defense_action in ["guard", "dodge"]:
			var defense_asset := str(guard_asset_names[species_id]) if defense_action == "guard" else str(dodge_asset_names[species_id])
			var defense_strip: Texture2D = load("res://assets/art/animation_sources/%s" % defense_asset)
			var defense_image := defense_strip.get_image()
			assert(defense_image.get_width() == 2172 and defense_image.get_height() == 724, "%s %s strip should use four 543x724 cells" % [species_id, defense_action])
			assert(defense_image.get_pixel(0, 0).a == 0.0, "%s %s strip must have a transparent background" % [species_id, defense_action])
			var defense_hashes: Array[String] = []
			for frame_index in range(4):
				var frame_image := defense_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
				var digest := HashingContext.new()
				digest.start(HashingContext.HASH_SHA256)
				digest.update(frame_image.get_data())
				defense_hashes.append(digest.finish().hex_encode())
			for left in range(defense_hashes.size()):
				for right in range(left + 1, defense_hashes.size()):
					assert(defense_hashes[left] != defense_hashes[right], "%s %s frames %d and %d must be genuinely different images" % [species_id, defense_action, left, right])
			for frame_index in range(4):
				if defense_action == "guard":
					arena.player_guarding = true
					arena.player_dash_animation_timer = 0.0
					arena.player_animation_state = 6 # FighterAnim.GUARD.
					arena.player_animation_time = float(frame_index) * 0.12 + 0.001
				else:
					arena.player_guarding = false
					arena.player_dash_animation_timer = 0.18
					arena.player_dash_animation_elapsed = float(frame_index) * 0.045 + 0.001
					arena.player_animation_state = 3 # FighterAnim.DASH.
					arena.player_animation_time = 0.0
				arena.player_attack_flash = 0.0
				var defense_state_hash := str(arena._simulation_state_hash())
				adapter._process(0.0)
				assert(sprite.texture.resource_path.ends_with(defense_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s %s should display authored frame %d" % [species_id, defense_action, frame_index])
				assert(str(arena._simulation_state_hash()) == defense_state_hash, "%s %s frame selection must not mutate deterministic combat state" % [species_id, defense_action])
			arena.player_guarding = false
			arena.player_dash_animation_timer = 0.0
			arena.player_animation_state = 0
			arena.player_animation_time = 0.0
			adapter._process(0.0)
			assert(str(sprite.texture.resource_path) == str(fighter.idle_animation) and sprite.hframes == 4, "%s %s animation should restore idle when it ends" % [species_id, defense_action])
		var recovery_asset := str(recovery_asset_names[species_id])
		var recovery_strip: Texture2D = load("res://assets/art/animation_sources/%s" % recovery_asset)
		var recovery_image := recovery_strip.get_image()
		assert(recovery_image.get_width() == 2172 and recovery_image.get_height() == 724, "%s knockdown/recovery strip should use four 543x724 cells" % species_id)
		assert(recovery_image.get_pixel(0, 0).a == 0.0, "%s knockdown/recovery strip must preserve transparency" % species_id)
		var recovery_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := recovery_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			recovery_hashes.append(digest.finish().hex_encode())
		for left in range(recovery_hashes.size()):
			for right in range(left + 1, recovery_hashes.size()):
				assert(recovery_hashes[left] != recovery_hashes[right], "%s knockdown/recovery frames %d and %d must be genuinely different images" % [species_id, left, right])
		var recovery_duration: float = float(arena._recovery_invulnerability_duration(fighter))
		var recovery_cases := [
			{"state":13,"time":0.0,"knockdown":0.7,"recovery":0.0,"frame":0},
			{"state":14,"time":0.001,"knockdown":0.0,"recovery":recovery_duration,"frame":1},
			{"state":14,"time":recovery_duration * 0.4,"knockdown":0.0,"recovery":recovery_duration * 0.6,"frame":2},
			{"state":14,"time":recovery_duration * 0.75,"knockdown":0.0,"recovery":recovery_duration * 0.25,"frame":3},
		]
		for recovery_case in recovery_cases:
			arena.player_guarding = false
			arena.player_dash_animation_timer = 0.0
			arena.player_knockdown_timer = float(recovery_case.knockdown)
			arena.player_recovery_invulnerability_timer = float(recovery_case.recovery)
			arena.player_animation_state = int(recovery_case.state)
			arena.player_animation_time = float(recovery_case.time)
			var recovery_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(recovery_asset) and sprite.hframes == 4 and sprite.frame == int(recovery_case.frame), "%s knockdown/recovery state %d should show authored frame %d" % [species_id, recovery_case.state, recovery_case.frame])
			assert(str(arena._simulation_state_hash()) == recovery_state_hash, "%s knockdown/recovery frame selection must not mutate deterministic combat state" % species_id)
		arena.player_knockdown_timer = 0.0
		arena.player_recovery_invulnerability_timer = 0.0
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		assert(str(sprite.texture.resource_path) == str(fighter.idle_animation) and sprite.hframes == 4, "%s knockdown/recovery animation should restore idle when it ends" % species_id)
		arena.player_animation_state = 9
		arena.player_animation_time = 0.1
		arena.player_attack_flash = 0.2
		arena.player_attack_elapsed = 0.16
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with(str(expected_attacks[species_id])), "%s active attack should keep priority over airborne frames" % species_id)
		arena.player_attack_flash = 0.0
		arena.player_animation_state = 0
		adapter._process(0.0)
	arena.rival_knockdown_timer = 0.7
	arena.rival_animation_state = 13 # FighterAnim.KNOCKED_DOWN.
	var rival_knockdown_hash := str(arena._simulation_state_hash())
	adapter._process(0.0)
	assert(arena.rival_sprite.texture.resource_path.ends_with("moss-badger-knockdown-recovery-strip-v1.png") and arena.rival_sprite.frame == 0, "rival knockdown should show the species-specific grounded frame")
	assert(str(arena._simulation_state_hash()) == rival_knockdown_hash, "rival knockdown frame selection must not mutate deterministic combat state")
	arena.rival_knockdown_timer = 0.0
	arena.rival_recovery_invulnerability_timer = arena._recovery_invulnerability_duration(arena.arena_roster[1])
	arena.rival_animation_state = 14 # FighterAnim.RECOVER.
	arena.rival_animation_time = 0.15
	var rival_recovery_hash := str(arena._simulation_state_hash())
	adapter._process(0.0)
	assert(arena.rival_sprite.texture.resource_path.ends_with("moss-badger-knockdown-recovery-strip-v1.png") and arena.rival_sprite.frame == 2, "rival recovery should show its anatomy-specific get-up frame")
	assert(str(arena._simulation_state_hash()) == rival_recovery_hash, "rival recovery frame selection must not mutate deterministic combat state")
	arena.rival_recovery_invulnerability_timer = 0.0
	arena.rival_animation_state = 0
	arena.rival_animation_time = 0.0
	adapter._process(0.0)
	var knockout_assets := {
		"ember_fox":"ember-fox-knockout-strip-v1.png",
		"moss_badger":"moss-badger-knockout-strip-v1.png",
		"river_otter":"river-otter-knockout-strip-v1.png",
		"amber_beetle":"amber-beetle-knockout-strip-v1.png",
	}
	var outcome_assets := {
		"ember_fox":"ember-fox-match-outcome-strip-v1.png",
		"moss_badger":"moss-badger-match-outcome-strip-v1.png",
		"river_otter":"river-otter-match-outcome-strip-v1.png",
		"amber_beetle":"amber-beetle-match-outcome-strip-v1.png",
	}
	for species_index in range(arena.arena_roster.size()):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var species_id := str(fighter.id)
		var knockout_path := "res://assets/art/animation_sources/%s" % str(knockout_assets[species_id])
		var outcome_path := "res://assets/art/animation_sources/%s" % str(outcome_assets[species_id])
		for asset_path in [knockout_path, outcome_path]:
			var strip: Texture2D = load(asset_path)
			var image := strip.get_image()
			assert(image.get_width() == 2172 and image.get_height() == 724 and image.get_format() == Image.FORMAT_RGBA8, "%s should be a transparent four-frame RGBA strip" % asset_path)
			assert(image.get_pixel(0, 0).a < 0.01, "%s should preserve transparent background alpha" % asset_path)
			var frame_hashes: Array[String] = []
			for frame_index in range(4):
				var frame_image := image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
				var digest := HashingContext.new()
				digest.start(HashingContext.HASH_SHA256)
				digest.update(frame_image.get_data())
				frame_hashes.append(digest.finish().hex_encode())
			for left in range(4):
				for right in range(left + 1, 4):
					assert(frame_hashes[left] != frame_hashes[right], "%s frames %d and %d must be genuinely different images" % [asset_path, left, right])
		arena.ended = true
		arena.match_won_for_blue = true
		arena.match_end_visual_elapsed = 0.34
		arena.player_hp = 100.0
		var result_state_hash := str(arena._simulation_state_hash())
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with(str(outcome_assets[species_id])) and sprite.frame == 1, "%s winner should display its authored celebration frames" % species_id)
		assert(arena.rival_sprite.texture.resource_path.ends_with(str(knockout_assets[str(arena.arena_roster[int(arena.rival_team[0].fighter_index)].id)])) and arena.rival_sprite.frame == 2, "loser should progress through a species-specific knockout strip")
		assert(str(arena._simulation_state_hash()) == result_state_hash, "KO and result animation selection must not mutate deterministic combat state")
		arena.match_end_visual_elapsed = 0.69
		adapter._process(0.0)
		assert(arena.rival_sprite.texture.resource_path.ends_with(str(outcome_assets[str(arena.arena_roster[int(arena.rival_team[0].fighter_index)].id)])) and arena.rival_sprite.frame == 2, "loser should show authored defeat frames after the KO sequence")
		arena.ended = false
		adapter._process(0.0)
		assert(sprite.texture.resource_path == str(fighter.idle_animation) and sprite.hframes == 4, "%s outcome animation should restore idle when the match resets" % species_id)
	arena.player_species_index = 0
	arena.ended = false
	var evolved_run_assets := {
		"ember_fox_evolved": "cindercrest-run-strip-v1.png",
		"moss_badger_evolved": "bramblefort-run-strip-v1.png",
		"river_otter_evolved": "tidecrest-run-strip-v1.png",
		"amber_beetle_evolved": "auricrystal-run-strip-v1.png",
	}
	for species_index in range(4):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var evolution_id := str(fighter.evolution_id)
		assert(ResourceLoader.exists(str(arena.evolution_catalog[evolution_id].get("texture", ""))), "%s should have an evolved creature texture" % evolution_id)
		arena.player_is_evolved = true
		arena._update_player_appearance()
		var texture_path := str(arena.evolution_catalog[evolution_id].texture)
		for movement_state in [1, 8]:
			arena.player_animation_state = movement_state
			var run_state_hash := str(arena._simulation_state_hash())
			var frame_duration := 0.12 if movement_state == 1 else 0.085
			for frame_index in range(4):
				arena.player_animation_time = float(frame_index) * frame_duration
				adapter._process(0.0)
				assert(sprite.texture.resource_path.ends_with(str(evolved_run_assets[evolution_id])) and sprite.hframes == 4 and sprite.frame == frame_index, "%s should show distinct evolved run frame %d" % [evolution_id, frame_index])
				assert(str(arena._simulation_state_hash()) == run_state_hash, "%s evolved run frames must preserve deterministic simulation" % evolution_id)
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		_assert_evolved_idle(arena, adapter, sprite, _evolved_idle_prefix(evolution_id), evolution_id)
		arena.player_is_evolved = false
		arena._update_player_appearance()
	var evolved_attack_assets := {
		"ember_fox_evolved": "cindercrest-basic-attack-strip-v1.png",
		"moss_badger_evolved": "bramblefort-basic-attack-strip-v2.png",
	}
	for species_index in range(2):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var evolution_id := str(fighter.evolution_id)
		var evolved_asset := str(evolved_run_assets[evolution_id])
		arena.player_is_evolved = true
		arena._update_player_appearance()
		var evolved_texture_path := str(arena.evolution_catalog[evolution_id].texture)
		for movement_state in [1, 8]:
			arena.player_animation_state = movement_state
			var evolved_run_state_hash := str(arena._simulation_state_hash())
			var frame_duration := 0.12 if movement_state == 1 else 0.085
			for frame_index in range(4):
				arena.player_animation_time = float(frame_index) * frame_duration
				adapter._process(0.0)
				assert(sprite.texture.resource_path.ends_with(evolved_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s should keep its evolved anatomy in movement frame %d" % [evolution_id, frame_index])
				assert(str(arena._simulation_state_hash()) == evolved_run_state_hash, "%s frame selection must preserve deterministic combat state" % evolution_id)
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with("%s-idle-strip-v1.png" % _evolved_idle_prefix(evolution_id)) and sprite.hframes == 4, "%s should restore its evolved idle cycle after movement" % evolution_id)
		var evolved_attack_asset := str(evolved_attack_assets[evolution_id])
		var evolved_attack_strip: Texture2D = load("res://assets/art/animation_sources/%s" % evolved_attack_asset)
		var evolved_attack_image := evolved_attack_strip.get_image()
		assert(evolved_attack_image.get_width() == 2172 and evolved_attack_image.get_height() == 724, "%s attack strip should contain four 543x724 frames" % evolution_id)
		var evolved_attack_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_attack_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_attack_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_attack_hashes[left] != evolved_attack_hashes[right], "%s attack frames must be genuinely different drawings" % evolution_id)
		arena.player_animation_state = 2 # FighterAnim.ATTACK.
		arena.player_attack_heavy = false
		arena.player_attack_duration = 0.4
		arena.player_attack_windup = 0.1
		arena.player_attack_impact = 0.1
		arena.player_attack_flash = 0.4
		arena.player_special_pending = false
		arena.player_hit_flash = 0.0
		for frame_index in range(4):
			arena.player_attack_elapsed = [0.0, 0.09, 0.16, 0.3][frame_index]
			var evolved_attack_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_attack_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s basic attack should show evolved frame %d" % [evolution_id, frame_index])
			assert(str(arena._simulation_state_hash()) == evolved_attack_state_hash, "%s evolved attack frame selection must preserve combat determinism" % evolution_id)
		var evolved_heavy_attack_asset := "%s-heavy-attack-strip-v1.png" % str(evolution_id.trim_suffix("_evolved")).replace("ember_fox", "cindercrest").replace("moss_badger", "bramblefort")
		var evolved_heavy_strip: Texture2D = load("res://assets/art/animation_sources/%s" % evolved_heavy_attack_asset)
		var evolved_heavy_image := evolved_heavy_strip.get_image()
		assert(evolved_heavy_image.get_width() == 2172 and evolved_heavy_image.get_height() == 724, "%s heavy strip should contain four 543x724 frames" % evolution_id)
		var evolved_heavy_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_heavy_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_heavy_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_heavy_hashes[left] != evolved_heavy_hashes[right], "%s heavy attack frames must be genuinely different drawings" % evolution_id)
		arena.player_attack_heavy = true
		arena.player_attack_flash = 0.4
		for frame_index in range(4):
			arena.player_attack_elapsed = [0.0, 0.09, 0.16, 0.3][frame_index]
			var evolved_heavy_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_heavy_attack_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s heavy attack should show evolved frame %d" % [evolution_id, frame_index])
			assert(str(arena._simulation_state_hash()) == evolved_heavy_state_hash, "%s evolved heavy frame selection must preserve combat determinism" % evolution_id)
		arena.player_attack_flash = 0.0
		arena.player_attack_heavy = false
		var evolved_special_asset := "%s-special-attack-strip-v1.png" % str(evolution_id.trim_suffix("_evolved")).replace("ember_fox", "cindercrest").replace("moss_badger", "bramblefort")
		var evolved_special_strip: Texture2D = load("res://assets/art/animation_sources/%s" % evolved_special_asset)
		var evolved_special_image := evolved_special_strip.get_image()
		assert(evolved_special_image.get_width() == 2172 and evolved_special_image.get_height() == 724, "%s special strip should contain four 543x724 frames" % evolution_id)
		var evolved_special_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_special_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_special_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_special_hashes[left] != evolved_special_hashes[right], "%s special frames must be genuinely different drawings" % evolution_id)
		arena.player_special_windup = 0.2
		arena.player_special_impact = 0.12
		arena.player_special_pending = true
		for frame_index in range(4):
			arena.player_special_elapsed = [0.0, 0.18, 0.27, 0.4][frame_index]
			var evolved_special_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_special_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s special should show evolved frame %d" % [evolution_id, frame_index])
			assert(str(arena._simulation_state_hash()) == evolved_special_state_hash, "%s evolved special frame selection must preserve combat determinism" % evolution_id)
		arena.player_special_pending = false
		var evolved_guard_asset := "%s-guard-strip-v1.png" % str(evolution_id.trim_suffix("_evolved")).replace("ember_fox", "cindercrest").replace("moss_badger", "bramblefort")
		var evolved_hit_asset := "%s-hit-reaction-strip-v1.png" % str(evolution_id.trim_suffix("_evolved")).replace("ember_fox", "cindercrest").replace("moss_badger", "bramblefort")
		for reaction_asset in [evolved_guard_asset, evolved_hit_asset]:
			var reaction_strip: Texture2D = load("res://assets/art/animation_sources/%s" % str(reaction_asset))
			var reaction_image := reaction_strip.get_image()
			assert(reaction_image.get_width() == 2172 and reaction_image.get_height() == 724, "%s should contain four 543x724 frames" % reaction_asset)
			var reaction_hashes: Array[String] = []
			for frame_index in range(4):
				var frame_image := reaction_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
				var digest := HashingContext.new()
				digest.start(HashingContext.HASH_SHA256)
				digest.update(frame_image.get_data())
				reaction_hashes.append(digest.finish().hex_encode())
			for left in range(4):
				for right in range(left + 1, 4):
					assert(reaction_hashes[left] != reaction_hashes[right], "%s frames must be genuinely different drawings" % reaction_asset)
		arena.player_animation_state = 6 # FighterAnim.GUARD.
		arena.player_animation_time = 0.0
		arena.player_guarding = true
		arena.player_hit_flash = 0.0
		for frame_index in range(4):
			arena.player_animation_time = float(frame_index) * 0.12 + 0.001
			var evolved_guard_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_guard_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s evolved guard should show frame %d" % [evolution_id, frame_index])
			assert(str(arena._simulation_state_hash()) == evolved_guard_state_hash, "%s evolved guard frame selection must preserve combat determinism" % evolution_id)
		arena.player_guarding = false
		arena.player_hit_flash = 0.18
		arena.player_animation_state = 4 # FighterAnim.HIT.
		for frame_index in range(4):
			arena.player_hit_elapsed = [0.001, 0.046, 0.091, 0.136][frame_index]
			var evolved_hit_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_hit_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s evolved hit reaction should show frame %d" % [evolution_id, frame_index])
			assert(str(arena._simulation_state_hash()) == evolved_hit_state_hash, "%s evolved hit frame selection must preserve combat determinism" % evolution_id)
		arena.player_hit_flash = 0.0
		var evolved_prefix := _evolved_idle_prefix(evolution_id)
		var evolved_recovery_asset := "%s-knockdown-recovery-strip-v1.png" % evolved_prefix
		var evolved_knockout_asset := "%s-knockout-strip-v2.png" % evolved_prefix
		var evolved_outcome_asset := "%s-match-outcome-strip-v1.png" % evolved_prefix
		for evolved_state_asset in [evolved_recovery_asset, evolved_knockout_asset, evolved_outcome_asset]:
			var evolved_state_image: Image = load("res://assets/art/animation_sources/%s" % evolved_state_asset).get_image()
			assert(evolved_state_image.get_width() == 2172 and evolved_state_image.get_height() == 724, "%s should contain four 543x724 frames" % evolved_state_asset)
			var evolved_state_hashes: Array[String] = []
			for frame_index in range(4):
				var frame_image := evolved_state_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
				var digest := HashingContext.new()
				digest.start(HashingContext.HASH_SHA256)
				digest.update(frame_image.get_data())
				evolved_state_hashes.append(digest.finish().hex_encode())
			for left in range(4):
				for right in range(left + 1, 4):
					assert(evolved_state_hashes[left] != evolved_state_hashes[right], "%s frames must be genuinely different drawings" % evolved_state_asset)
		arena.player_knockdown_timer = 0.7
		arena.player_animation_state = 13
		arena.player_animation_time = 0.0
		var evolved_recovery_duration: float = float(arena._recovery_invulnerability_duration(fighter))
		for recovery_case in [{"state":13,"time":0.0,"frame":0,"knockdown":0.7},{"state":14,"time":0.001,"frame":1,"knockdown":0.0},{"state":14,"time":evolved_recovery_duration * 0.4,"frame":2,"knockdown":0.0},{"state":14,"time":evolved_recovery_duration * 0.75,"frame":3,"knockdown":0.0}]:
			arena.player_knockdown_timer = float(recovery_case.knockdown)
			arena.player_animation_state = int(recovery_case.state)
			arena.player_animation_time = float(recovery_case.time)
			var evolved_recovery_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_recovery_asset) and sprite.hframes == 4 and sprite.frame == int(recovery_case.frame), "%s should display evolved recovery frame %d" % [evolution_id, recovery_case.frame])
			assert(str(arena._simulation_state_hash()) == evolved_recovery_hash, "%s evolved recovery frame selection must preserve determinism" % evolution_id)
		arena.player_knockdown_timer = 0.0
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		arena.ended = true
		for result_case in [
			{"won":false,"elapsed":0.0,"asset":evolved_knockout_asset,"frame":0},
			{"won":false,"elapsed":0.2,"asset":evolved_knockout_asset,"frame":1},
			{"won":false,"elapsed":0.4,"asset":evolved_knockout_asset,"frame":2},
			{"won":false,"elapsed":0.56,"asset":evolved_knockout_asset,"frame":3},
			{"won":false,"elapsed":0.68,"asset":evolved_outcome_asset,"frame":1},
			{"won":false,"elapsed":0.9,"asset":evolved_outcome_asset,"frame":1},
			{"won":true,"elapsed":0.7,"asset":evolved_outcome_asset,"frame":2},
			{"won":true,"elapsed":1.05,"asset":evolved_outcome_asset,"frame":3},
		]:
			arena.match_won_for_blue = bool(result_case.won)
			arena.match_end_visual_elapsed = float(result_case.elapsed)
			var evolved_outcome_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(str(result_case.asset)) and sprite.hframes == 4 and sprite.frame == int(result_case.frame), "%s should display evolved %s frame %d" % [evolution_id, result_case.asset, result_case.frame])
			assert(str(arena._simulation_state_hash()) == evolved_outcome_hash, "%s evolved knockout/result selection must preserve determinism" % evolution_id)
		arena.ended = false
		var evolved_airborne_asset := "%s-airborne-strip-v1.png" % evolved_prefix
		var evolved_landing_asset := "%s-landing-strip-v1.png" % evolved_prefix
		for flight_asset in [evolved_airborne_asset, evolved_landing_asset]:
			var flight_image: Image = load("res://assets/art/animation_sources/%s" % flight_asset).get_image()
			assert(flight_image.get_width() == 2172 and flight_image.get_height() == 724 and flight_image.get_format() == Image.FORMAT_RGBA8, "%s should contain four transparent 543x724 frames" % flight_asset)
			var flight_hashes: Array[String] = []
			for frame_index in range(4):
				var frame_image := flight_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
				var digest := HashingContext.new()
				digest.start(HashingContext.HASH_SHA256)
				digest.update(frame_image.get_data())
				flight_hashes.append(digest.finish().hex_encode())
			for left in range(4):
				for right in range(left + 1, 4):
					assert(flight_hashes[left] != flight_hashes[right], "%s frames must be substantially distinct drawings" % flight_asset)
		for airborne_case in [{"state":9,"time":0.0,"asset":evolved_airborne_asset,"frame":0},{"state":9,"time":0.081,"asset":evolved_airborne_asset,"frame":1},{"state":10,"time":0.0,"asset":evolved_airborne_asset,"frame":2},{"state":10,"time":0.131,"asset":evolved_airborne_asset,"frame":3},{"state":11,"time":0.001,"asset":evolved_landing_asset,"frame":0},{"state":11,"time":0.031,"asset":evolved_landing_asset,"frame":1},{"state":11,"time":0.061,"asset":evolved_landing_asset,"frame":2},{"state":11,"time":0.091,"asset":evolved_landing_asset,"frame":3}]:
			arena.player_animation_state = int(airborne_case.state)
			arena.player_animation_time = float(airborne_case.time)
			var evolved_airborne_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(str(airborne_case.asset)) and sprite.hframes == 4 and sprite.frame == int(airborne_case.frame), "%s flight state %d should display evolved frame %d" % [evolution_id, airborne_case.state, airborne_case.frame])
			assert(str(arena._simulation_state_hash()) == evolved_airborne_hash, "%s evolved flight frame selection must preserve determinism" % evolution_id)
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with("%s-idle-strip-v1.png" % evolved_prefix) and sprite.hframes == 4, "%s evolved guard/reaction/recovery/outcome should restore its idle cycle" % evolution_id)
		arena.player_is_evolved = false
		arena._update_player_appearance()
		adapter._process(0.0)
	for evolved_form in [
		{"index":2,"prefix":"tidecrest","id":"river_otter_evolved"},
		{"index":3,"prefix":"auricrystal","id":"amber_beetle_evolved"},
	]:
		arena.player_species_index = int(evolved_form.index)
		var recovery_fighter: Dictionary = arena._current_fighter()
		var recovery_evolution_id := str(recovery_fighter.evolution_id)
		assert(recovery_evolution_id == str(evolved_form.id), "recovery test should select the intended evolved form")
		arena.player_is_evolved = true
		arena._update_player_appearance()
		var evolved_recovery_asset := "%s-knockdown-recovery-strip-v1.png" % str(evolved_form.prefix)
		var evolved_recovery_image: Image = load("res://assets/art/animation_sources/%s" % evolved_recovery_asset).get_image()
		assert(evolved_recovery_image.get_width() == 2172 and evolved_recovery_image.get_height() == 724 and evolved_recovery_image.get_format() == Image.FORMAT_RGBA8, "%s recovery strip should have four transparent 543x724 frames" % evolved_recovery_asset)
		var evolved_recovery_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_recovery_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_recovery_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_recovery_hashes[left] != evolved_recovery_hashes[right], "%s recovery frames must be distinct drawings" % evolved_recovery_asset)
		var evolved_outcome_asset := "%s-match-outcome-strip-v1.png" % str(evolved_form.prefix)
		var evolved_outcome_image: Image = load("res://assets/art/animation_sources/%s" % evolved_outcome_asset).get_image()
		assert(evolved_outcome_image.get_width() == 2172 and evolved_outcome_image.get_height() == 724 and evolved_outcome_image.get_format() == Image.FORMAT_RGBA8, "%s outcome strip should contain four transparent 543x724 frames" % evolved_outcome_asset)
		var evolved_outcome_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_outcome_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_outcome_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_outcome_hashes[left] != evolved_outcome_hashes[right], "%s outcome poses must be distinct drawings" % evolved_outcome_asset)
		var evolved_knockout_asset := "%s-knockout-strip-v2.png" % str(evolved_form.prefix)
		var evolved_knockout_image: Image = load("res://assets/art/animation_sources/%s" % evolved_knockout_asset).get_image()
		assert(evolved_knockout_image.get_width() == 2172 and evolved_knockout_image.get_height() == 724 and evolved_knockout_image.get_format() == Image.FORMAT_RGBA8, "%s knockout strip should contain four transparent 543x724 frames" % evolved_knockout_asset)
		var evolved_knockout_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_knockout_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_knockout_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_knockout_hashes[left] != evolved_knockout_hashes[right], "%s knockout poses must be distinct drawings" % evolved_knockout_asset)
		arena.ended = true
		arena.match_won_for_blue = false
		for knockout_case in [
			{"elapsed":0.0,"frame":0},
			{"elapsed":0.2,"frame":1},
			{"elapsed":0.4,"frame":2},
			{"elapsed":0.56,"frame":3},
		]:
			arena.match_end_visual_elapsed = float(knockout_case.elapsed)
			var knockout_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_knockout_asset) and sprite.hframes == 4 and sprite.frame == int(knockout_case.frame), "%s should present evolved knockout frame %d" % [recovery_evolution_id, knockout_case.frame])
			assert(str(arena._simulation_state_hash()) == knockout_hash, "%s knockout frames must preserve deterministic simulation" % recovery_evolution_id)
		for outcome_case in [
			{"won":false,"elapsed":0.9,"frame":1},
			{"won":true,"elapsed":0.7,"frame":2},
			{"won":true,"elapsed":1.05,"frame":3},
		]:
			arena.match_won_for_blue = bool(outcome_case.won)
			arena.match_end_visual_elapsed = float(outcome_case.elapsed)
			var outcome_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_outcome_asset) and sprite.hframes == 4 and sprite.frame == int(outcome_case.frame), "%s should present evolved outcome frame %d" % [recovery_evolution_id, outcome_case.frame])
			assert(str(arena._simulation_state_hash()) == outcome_hash, "%s outcome frames must preserve deterministic simulation" % recovery_evolution_id)
		arena.ended = false
		var recovery_duration: float = float(arena._recovery_invulnerability_duration(recovery_fighter))
		for recovery_case in [
			{"state":13,"time":0.0,"frame":0,"knockdown":0.7,"recovery":0.0},
			{"state":14,"time":0.001,"frame":1,"knockdown":0.0,"recovery":recovery_duration},
			{"state":14,"time":recovery_duration * 0.4,"frame":2,"knockdown":0.0,"recovery":recovery_duration * 0.6},
			{"state":14,"time":recovery_duration * 0.75,"frame":3,"knockdown":0.0,"recovery":recovery_duration * 0.25},
		]:
			arena.player_hit_flash = 0.0
			arena.player_attack_flash = 0.0
			arena.player_special_pending = false
			arena.player_knockdown_timer = float(recovery_case.knockdown)
			arena.player_recovery_invulnerability_timer = float(recovery_case.recovery)
			arena.player_animation_state = int(recovery_case.state)
			arena.player_animation_time = float(recovery_case.time)
			var evolved_recovery_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_recovery_asset) and sprite.hframes == 4 and sprite.frame == int(recovery_case.frame), "%s should select evolved recovery frame %d" % [recovery_evolution_id, recovery_case.frame])
			assert(str(arena._simulation_state_hash()) == evolved_recovery_state_hash, "%s evolved recovery selection must preserve determinism" % recovery_evolution_id)
		var evolved_airborne_asset := "%s-airborne-strip-v1.png" % str(evolved_form.prefix)
		var evolved_landing_asset := "%s-landing-strip-v1.png" % str(evolved_form.prefix)
		for flight_asset in [evolved_airborne_asset, evolved_landing_asset]:
			var flight_image: Image = load("res://assets/art/animation_sources/%s" % flight_asset).get_image()
			assert(flight_image.get_width() == 2172 and flight_image.get_height() == 724 and flight_image.get_format() == Image.FORMAT_RGBA8, "%s flight strip should contain four transparent 543x724 frames" % flight_asset)
			var flight_hashes: Array[String] = []
			for frame_index in range(4):
				var frame_image := flight_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
				var digest := HashingContext.new()
				digest.start(HashingContext.HASH_SHA256)
				digest.update(frame_image.get_data())
				flight_hashes.append(digest.finish().hex_encode())
			for left in range(4):
				for right in range(left + 1, 4):
					assert(flight_hashes[left] != flight_hashes[right], "%s frames must be distinct drawings" % flight_asset)
		for flight_case in [
			{"state":9,"time":0.0,"asset":evolved_airborne_asset,"frame":0},
			{"state":9,"time":0.081,"asset":evolved_airborne_asset,"frame":1},
			{"state":10,"time":0.0,"asset":evolved_airborne_asset,"frame":2},
			{"state":10,"time":0.131,"asset":evolved_airborne_asset,"frame":3},
			{"state":11,"time":0.001,"asset":evolved_landing_asset,"frame":0},
			{"state":11,"time":0.031,"asset":evolved_landing_asset,"frame":1},
			{"state":11,"time":0.061,"asset":evolved_landing_asset,"frame":2},
			{"state":11,"time":0.091,"asset":evolved_landing_asset,"frame":3},
		]:
			arena.player_animation_state = int(flight_case.state)
			arena.player_animation_time = float(flight_case.time)
			var flight_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(str(flight_case.asset)) and sprite.hframes == 4 and sprite.frame == int(flight_case.frame), "%s should select evolved flight frame %d" % [recovery_evolution_id, int(flight_case.frame)])
			assert(str(arena._simulation_state_hash()) == flight_state_hash, "%s evolved flight frames must preserve deterministic simulation" % recovery_evolution_id)
		arena.player_knockdown_timer = 0.0
		arena.player_recovery_invulnerability_timer = 0.0
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with("%s-idle-strip-v1.png" % str(evolved_form.prefix)) and sprite.hframes == 4, "%s recovery should restore evolved idle animation" % recovery_evolution_id)
		arena.player_is_evolved = false
		arena._update_player_appearance()
	for attack_form in [
		{"index":2,"id":"river_otter_evolved","name":"tidecrest","asset":"tidecrest-basic-attack-strip-v1.png","heavy_asset":"tidecrest-heavy-attack-strip-v1.png","special_asset":"tidecrest-special-attack-strip-v1.png","windup":0.1,"impact":0.1},
		{"index":3,"id":"amber_beetle_evolved","name":"auricrystal","asset":"auricrystal-basic-attack-strip-v1.png","heavy_asset":"auricrystal-heavy-attack-strip-v1.png","special_asset":"auricrystal-special-attack-strip-v1.png","windup":0.1,"impact":0.1},
	]:
		arena.player_species_index = int(attack_form.index)
		var attack_fighter: Dictionary = arena._current_fighter()
		var attack_evolution_id := str(attack_fighter.evolution_id)
		assert(attack_evolution_id == str(attack_form.id), "%s should be linked to its evolved form" % str(attack_form.name))
		arena.player_is_evolved = true
		arena._update_player_appearance()
		var evolved_guard_asset := "%s-guard-strip-v1.png" % str(attack_form.name)
		var evolved_guard_image: Image = load("res://assets/art/animation_sources/%s" % evolved_guard_asset).get_image()
		assert(evolved_guard_image.get_width() == 2172 and evolved_guard_image.get_height() == 724 and evolved_guard_image.get_format() == Image.FORMAT_RGBA8, "%s guard should contain four transparent 543x724 frames" % str(attack_form.name))
		var guard_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_guard_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			guard_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(guard_hashes[left] != guard_hashes[right], "%s guard frames must be genuinely different drawings" % str(attack_form.name))
		var evolved_hit_asset := "%s-hit-reaction-strip-v1.png" % str(attack_form.name)
		var evolved_hit_image: Image = load("res://assets/art/animation_sources/%s" % evolved_hit_asset).get_image()
		assert(evolved_hit_image.get_width() == 2172 and evolved_hit_image.get_height() == 724 and evolved_hit_image.get_format() == Image.FORMAT_RGBA8, "%s hit reaction should contain four transparent 543x724 frames" % str(attack_form.name))
		var evolved_hit_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_hit_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_hit_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_hit_hashes[left] != evolved_hit_hashes[right], "%s hit reaction frames must be genuinely different drawings" % str(attack_form.name))
		arena.player_attack_flash = 0.0
		arena.player_guarding = true
		arena.player_animation_state = 6 # FighterAnim.GUARD.
		for frame_index in range(4):
			arena.player_animation_time = float(frame_index) * 0.12 + 0.001
			var evolved_guard_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_guard_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s evolved guard should show frame %d" % [str(attack_form.name), frame_index])
			assert(str(arena._simulation_state_hash()) == evolved_guard_hash, "%s evolved guard frame selection must preserve combat determinism" % str(attack_form.name))
		arena.player_guarding = false
		arena.player_hit_flash = 0.18
		arena.player_animation_state = 4 # FighterAnim.HIT.
		for frame_index in range(4):
			arena.player_hit_elapsed = [0.001,0.046,0.091,0.136][frame_index]
			var hit_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_hit_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s should display evolved hit reaction frame %d" % [str(attack_form.name), frame_index])
			assert(str(arena._simulation_state_hash()) == hit_hash, "%s hit reaction frame selection must preserve deterministic simulation" % str(attack_form.name))
		arena.player_hit_flash = 0.0
		arena.player_animation_state = 0
		arena.player_animation_state = 2 # FighterAnim.ATTACK.
		arena.player_attack_heavy = false
		arena.player_attack_duration = 0.4
		arena.player_attack_windup = float(attack_form.windup)
		arena.player_attack_impact = float(attack_form.impact)
		arena.player_attack_flash = 0.4
		arena.player_special_pending = false
		arena.player_hit_flash = 0.0
		for frame_index in range(4):
			arena.player_attack_elapsed = [0.0,0.09,0.16,0.3][frame_index]
			var attack_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(str(attack_form.asset)) and sprite.hframes == 4 and sprite.frame == frame_index, "%s should display evolved basic attack frame %d" % [str(attack_form.name), frame_index])
			assert(str(arena._simulation_state_hash()) == attack_hash, "%s attack frame selection must preserve deterministic simulation" % str(attack_form.name))
		arena.player_attack_flash = 0.0
		arena.player_animation_state = 0
		arena.player_animation_time = 0.0
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with("%s-idle-strip-v1.png" % str(attack_form.name)) and sprite.hframes == 4, "%s should restore its evolved idle cycle after attack" % str(attack_form.name))
		var evolved_heavy_asset := str(attack_form.heavy_asset)
		var evolved_heavy_strip: Texture2D = load("res://assets/art/animation_sources/%s" % evolved_heavy_asset)
		var evolved_heavy_image := evolved_heavy_strip.get_image()
		assert(evolved_heavy_image.get_width() == 2172 and evolved_heavy_image.get_height() == 724, "%s heavy strip should contain four aligned frames" % str(attack_form.name))
		var evolved_heavy_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := evolved_heavy_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			evolved_heavy_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(evolved_heavy_hashes[left] != evolved_heavy_hashes[right], "%s heavy-attack poses must be distinct drawings" % str(attack_form.name))
		arena.player_attack_heavy = true
		arena.player_attack_flash = 0.4
		for frame_index in range(4):
			arena.player_attack_elapsed = [0.0,0.09,0.16,0.3][frame_index]
			var heavy_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_heavy_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s should display evolved heavy-attack frame %d" % [str(attack_form.name), frame_index])
			assert(str(arena._simulation_state_hash()) == heavy_hash, "%s heavy frame selection must preserve deterministic simulation" % str(attack_form.name))
		arena.player_attack_heavy = false
		arena.player_attack_flash = 0.0
		arena.player_animation_state = 0
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with("%s-idle-strip-v1.png" % str(attack_form.name)) and sprite.hframes == 4, "%s should restore evolved idle art after heavy attack" % str(attack_form.name))
		var evolved_special_asset := str(attack_form.special_asset)
		arena.player_special_windup = 0.2
		arena.player_special_impact = 0.12
		arena.player_special_pending = true
		for frame_index in range(4):
			arena.player_special_elapsed = [0.0,0.18,0.27,0.4][frame_index]
			var special_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(evolved_special_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s should display evolved special frame %d" % [str(attack_form.name), frame_index])
			assert(str(arena._simulation_state_hash()) == special_hash, "%s special frame selection must preserve deterministic simulation" % str(attack_form.name))
		arena.player_special_pending = false
		arena.player_animation_state = 0
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with("%s-idle-strip-v1.png" % str(attack_form.name)) and sprite.hframes == 4, "%s should restore evolved idle art after special" % str(attack_form.name))
		arena.player_is_evolved = false
		arena._update_player_appearance()
	for dodge_form in [
		{"index":0,"name":"cindercrest"}, {"index":1,"name":"bramblefort"},
		{"index":2,"name":"tidecrest"}, {"index":3,"name":"auricrystal"},
	]:
		arena.player_species_index = int(dodge_form.index)
		arena.player_is_evolved = true
		arena._update_player_appearance()
		var dodge_asset := "%s-dodge-strip-v1.png" % str(dodge_form.name)
		var dodge_image: Image = load("res://assets/art/animation_sources/%s" % dodge_asset).get_image()
		assert(dodge_image.get_width() == 2172 and dodge_image.get_height() == 724 and dodge_image.get_format() == Image.FORMAT_RGBA8, "%s dodge should have four transparent 543x724 frames" % str(dodge_form.name))
		assert(dodge_image.get_pixel(0, 0).a == 0.0, "%s dodge must have a transparent background" % str(dodge_form.name))
		var dodge_hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image := dodge_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			dodge_hashes.append(digest.finish().hex_encode())
		for left in range(4):
			for right in range(left + 1, 4):
				assert(dodge_hashes[left] != dodge_hashes[right], "%s dodge frames must be four distinct anatomical drawings" % str(dodge_form.name))
		arena.player_guarding = false
		arena.player_attack_flash = 0.0
		arena.player_hit_flash = 0.0
		arena.player_special_pending = false
		arena.player_animation_state = 3 # FighterAnim.DASH.
		arena.player_dash_animation_timer = 0.18
		for frame_index in range(4):
			arena.player_dash_animation_elapsed = [0.01,0.05,0.10,0.15][frame_index]
			var dodge_state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			assert(sprite.texture.resource_path.ends_with(dodge_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s evolved dodge should show anatomy-specific frame %d" % [str(dodge_form.name), frame_index])
			assert(str(arena._simulation_state_hash()) == dodge_state_hash, "%s evolved dodge frame selection must preserve deterministic combat state" % str(dodge_form.name))
		arena.player_dash_animation_timer = 0.0
		arena.player_animation_state = 0
		arena.player_is_evolved = false
		arena._update_player_appearance()
	arena.player_animation_state = 0
	arena.ended = false
	arena.local_duel_mode = false
	arena.arena_team_size = 2
	arena.free_for_all_mode = false
	arena._update_hud()
	assert(arena.cooldown_label.visible and arena.controls_hint_label.visible and arena.loadout_label.visible, "bottom HUD should be visible during normal combat")
	for low_pose_state in [13, 14]:
		arena.player_animation_state = low_pose_state
		arena._update_hud()
		assert(not arena.cooldown_label.visible and not arena.controls_hint_label.visible and not arena.loadout_label.visible, "bottom HUD and class/element text should clear the floor during knockdown and recovery poses")
	arena.player_animation_state = 0
	arena.ended = true
	arena.match_won_for_blue = false
	arena._update_hud()
	assert(not arena.cooldown_label.visible and not arena.controls_hint_label.visible and not arena.loadout_label.visible, "bottom HUD and class/element text should clear the floor during defeat result art")
	arena.ended = false
	arena._update_hud()
	assert(arena.cooldown_label.visible and arena.controls_hint_label.visible and arena.loadout_label.visible, "bottom HUD should return after the result state")
	arena.arena_team_size = 4
	arena.player_animation_state = 13
	arena._update_hud()
	assert(arena.loadout_label.visible, "dense team HUD should keep class/element text in its upper row during a low pose")
	arena.arena_team_size = 2
	arena.player_animation_state = 0
	arena._update_hud()
	assert(not arena.player_is_evolved, "evolved animation checks should leave the roster in its base form")
	print("arena_attack_visual_smoke: PASS (four species-specific attack/heavy/MOVE/RUN/airborne/guard/dodge/knockdown/recovery/knockout/result strips; all four evolved forms have four-frame idle/basic/heavy/special/guard/dodge/hit/knockdown/recovery/knockout/airborne/landing/result; distinct transparent frames; HUD clears low poses and loss results; dense HUD stays in the upper row; unchanged simulation hashes)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)


func _assert_evolved_idle(arena: Node, adapter: Node, sprite: Sprite2D, prefix: String, evolution_id: String) -> void:
	var idle_asset := "%s-idle-strip-v1.png" % prefix
	var idle_image: Image = load("res://assets/art/animation_sources/%s" % idle_asset).get_image()
	assert(idle_image.get_width() == 2172 and idle_image.get_height() == 724 and idle_image.get_format() == Image.FORMAT_RGBA8, "%s evolved idle must contain four transparent 543x724 frames" % evolution_id)
	var frame_hashes: Array[String] = []
	for frame_index in range(4):
		var frame_image := idle_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
		var digest := HashingContext.new()
		digest.start(HashingContext.HASH_SHA256)
		digest.update(frame_image.get_data())
		frame_hashes.append(digest.finish().hex_encode())
	for left in range(4):
		for right in range(left + 1, 4):
			assert(frame_hashes[left] != frame_hashes[right], "%s idle frames must be four distinct drawings" % evolution_id)
	arena.ended = false
	arena.player_attack_flash = 0.0
	arena.player_special_pending = false
	arena.player_hit_flash = 0.0
	arena.player_guarding = false
	arena.player_dash_animation_timer = 0.0
	arena.player_animation_state = 0
	for frame_index in range(4):
		arena.player_animation_time = float(frame_index) * 0.22
		var state_hash := str(arena._simulation_state_hash())
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with(idle_asset) and sprite.hframes == 4 and sprite.frame == frame_index, "%s evolved idle should show authored frame %d" % [evolution_id, frame_index])
		assert(str(arena._simulation_state_hash()) == state_hash, "%s idle frame selection must preserve deterministic combat state" % evolution_id)


func _evolved_idle_prefix(evolution_id: String) -> String:
	return str(evolution_id.trim_suffix("_evolved")).replace("ember_fox", "cindercrest").replace("moss_badger", "bramblefort").replace("river_otter", "tidecrest").replace("amber_beetle", "auricrystal")
