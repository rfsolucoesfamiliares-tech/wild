extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	await process_frame
	var adapter: Node = arena.get_node("AttackAnimationVisuals")
	var sprite: Sprite2D = arena.player_sprite
	var expected_attacks := {
		"ember_fox": "ember-fox-bite-attack-strip-v1.png",
		"moss_badger": "moss-badger-shoulder-ram-strip-v1.png",
		"river_otter": "river-otter-water-tail-sweep-strip-v1.png",
		"amber_beetle": "amber-beetle-horn-thrust-strip-v1.png",
	}
	for species_index in range(arena.arena_roster.size()):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var species_id := str(fighter.id)
		var idle_path := str(fighter.idle_animation)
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

	arena.rival_attack_flash = 0.4
	arena.rival_attack_elapsed = 0.09
	adapter._process(0.0)
	assert(str(arena.rival_sprite.texture.resource_path).ends_with("moss-badger-shoulder-ram-strip-v1.png"), "rival attack should resolve the rival species' authored strip")
	arena.rival_attack_flash = 0.0
	adapter._process(0.0)

	arena.player_species_index = 0
	var fox: Dictionary = arena._current_fighter()
	arena.player_attack_flash = 0.0
	arena.player_special_pending = false
	arena.player_hit_flash = 0.0
	arena.player_animation_state = 1 # FighterAnim.MOVE
	arena.player_animation_time = 0.0
	var run_state_hash := str(arena._simulation_state_hash())
	var run_strip: Texture2D = load("res://assets/art/animation_sources/ember-fox-run-strip-v1.png")
	for frame_index in range(4):
		arena.player_animation_time = float(frame_index) * 0.12
		adapter._process(0.0)
		assert(sprite.texture.resource_path.ends_with("ember-fox-run-strip-v1.png") and sprite.hframes == 4 and sprite.frame == frame_index, "Ember Fox movement should display its distinct %d-frame run pose" % frame_index)
		assert(str(arena._simulation_state_hash()) == run_state_hash, "run sprite frame selection must not mutate deterministic combat state")
	var run_image := run_strip.get_image()
	var frame_hashes: Array[String] = []
	for frame_index in range(4):
		var frame_image := run_image.get_region(Rect2i(frame_index * (run_image.get_width() / 4), 0, run_image.get_width() / 4, run_image.get_height()))
		var digest := HashingContext.new()
		digest.start(HashingContext.HASH_SHA256)
		digest.update(frame_image.get_data())
		frame_hashes.append(digest.finish().hex_encode())
	assert(frame_hashes.size() == 4 and frame_hashes[0] != frame_hashes[1] and frame_hashes[1] != frame_hashes[2] and frame_hashes[2] != frame_hashes[3], "run strip should contain genuinely different authored frame images")
	arena.player_animation_state = 0 # FighterAnim.IDLE
	arena.player_animation_time = 0.0
	adapter._process(0.0)
	assert(str(sprite.texture.resource_path) == str(fox.idle_animation) and sprite.hframes == 4, "movement should restore the species idle strip on stopping")
	print("arena_attack_visual_smoke: PASS (four species-specific attack strips, four genuinely distinct Ember Fox run frames, idle restore, rival selection, unchanged simulation hashes)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
