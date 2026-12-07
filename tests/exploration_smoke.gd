extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	root.size = Vector2i(800, 360)
	var scene = load("res://scenes/exploration.tscn").instantiate()
	var profile_path := "user://exploration_smoke_profile.json"
	root.get_node("GameState").selected_creature_id = "moss_badger"
	scene.profile_path = profile_path
	root.add_child(scene)
	await process_frame
	assert(scene.player != null and scene.npc != null and scene.camera.is_current(), "exploration should create player, autonomous animal and camera")
	assert(scene.roster.size() == 4 and scene.player_index == 1, "exploration should share the four-creature roster and current selection")
	assert(scene.player_sprite.texture.resource_path.ends_with("moss-badger-idle-strip.png") and scene.player_sprite.hframes == 4, "exploration should show the selected species-specific idle frames")
	assert(scene.npc_sprite.hframes == 4 and scene.npc_sprite.texture in [scene.NPC_IDLE_TEXTURE, scene.NPC_RUN_TEXTURE], "the wandering Moss Badger should use authored idle/run frames instead of a static sprite")
	assert(is_equal_approx(scene.npc_sprite.scale.x, 0.2) and is_equal_approx(scene.npc_sprite.scale.y, 0.2), "merchant animation should remain legible beside the player at phone scale")
	var hud_panel: PanelContainer = scene.ui.get_node("ExplorationHud")
	var audio_button: Button = scene.ui.get_node("AudioSettingsButton")
	assert(scene.creature_label.get_theme_font_size("font_size") >= 14, "exploration species HUD should remain legible at phone scale")
	assert(scene.hint_label.get_theme_font_size("font_size") >= 12 and scene.hint_label.autowrap_mode == TextServer.AUTOWRAP_WORD_SMART and scene.hint_label.text.split("\n").size() >= 4, "exploration controls should use readable wrapped lines")
	assert(not hud_panel.get_global_rect().intersects(audio_button.get_global_rect()), "exploration HUD and audio touch target should not overlap at 800x360")
	root.size = Vector2i(720, 320)
	await process_frame
	assert(not hud_panel.get_global_rect().intersects(audio_button.get_global_rect()), "exploration HUD and audio touch target should not overlap at 720x320")
	root.size = Vector2i(800, 360)
	var animation_test_position: Vector2 = scene.player.position
	for species_index in range(scene.roster.size()):
		scene.player_index = species_index
		scene._update_creature()
		var fighter: Dictionary = scene.roster[species_index]
		var species_id := str(fighter.id)
		var run_path := "res://assets/art/animation_sources/%s-run-strip-v1.png" % species_id.replace("_", "-")
		assert(scene.player_sprite.texture.resource_path == str(fighter.idle_animation) and scene.player_sprite.hframes == 4, "%s should restore its species-specific idle strip" % species_id)
		for frame_index in range(4):
			scene._move_player(Vector2.RIGHT, 0.12 if frame_index > 0 else 0.001)
			assert(scene.player_sprite.texture.resource_path == run_path and scene.player_sprite.hframes == 4 and scene.player_sprite.frame == frame_index, "%s exploration movement should select drawn run frame %d" % [species_id, frame_index])
		scene._move_player(Vector2.ZERO, 0.001)
		assert(scene.player_sprite.texture.resource_path == str(fighter.idle_animation) and scene.player_sprite.hframes == 4, "%s should return to its idle frames after movement" % species_id)
	var original_progress: Dictionary = scene.profile_store.creatures.duplicate(true)
	for fighter in scene.roster:
		var evolution_id := str(fighter.evolution_id)
		var evolution: Dictionary = scene.evolutions[evolution_id]
		scene.profile_store.creatures[str(fighter.id)] = {"level": int(evolution.level)}
		scene.player_index = scene.roster.find(fighter)
		scene._update_creature()
		var idle_path := "res://assets/art/animation_sources/%s-idle-strip-v1.png" % str(evolution.name).to_lower()
		var run_path := "res://assets/art/animation_sources/%s-run-strip-v1.png" % str(evolution.name).to_lower()
		assert(scene.player_idle_texture.resource_path == idle_path and scene.player_sprite.hframes == 4, "%s exploration should select its evolved idle strip" % evolution.name)
		var expected_scale := 0.19 * float(load(str(fighter.texture)).get_height()) / float(scene.player_idle_texture.get_height())
		expected_scale *= float(scene.EVOLVED_PHONE_SCALE_MULTIPLIERS.get(evolution_id, 1.0))
		assert(scene.player_sprite.scale.is_equal_approx(Vector2.ONE * expected_scale), "%s exploration sprite should use its phone-scale readability multiplier" % evolution.name)
		for frame_index in range(4):
			scene._move_player(Vector2.RIGHT, 0.12 if frame_index > 0 else 0.001)
			assert(scene.player_sprite.texture.resource_path == run_path and scene.player_sprite.hframes == 4 and scene.player_sprite.frame == frame_index, "%s exploration should select evolved run frame %d" % [evolution.name, frame_index])
		scene._move_player(Vector2.ZERO, 0.001)
		assert(scene.player_sprite.texture.resource_path == idle_path and scene.player_sprite.hframes == 4, "%s exploration should return to evolved idle" % evolution.name)
	scene.profile_store.creatures = original_progress
	scene.player_index = 1
	scene._update_creature()
	scene.player.position = animation_test_position
	var audio_settings: Node = root.get_node("AudioSettings")
	assert(audio_settings._current_ambience_path == "res://assets/audio/ambience_mosslight.wav", "Mosslight should select its forest ambience on the independent Ambience bus")
	if DisplayServer.get_name() == "headless":
		assert(scene.grove_ambience == null, "headless checks should not create an ambience playback resource")
	else:
		assert(scene.grove_ambience is AudioStreamPlayer and scene.grove_ambience.bus == "Ambience" and scene.grove_ambience.playing, "Mosslight ambience should play on the Ambience bus")
	var backdrop: Sprite2D = scene.get_node("MosslightGroveBackground")
	assert(backdrop.texture.resource_path.ends_with("mosslight-grove-background.png"), "Mosslight should use its authored 2D backdrop")
	assert(backdrop.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "the backdrop should use nearest-neighbor sampling")
	if DisplayServer.get_name() == "headless":
		assert(scene.grove_music == null, "headless checks should not create an audio playback resource")
	else:
		assert(scene.grove_music.stream is AudioStreamWAV, "Mosslight exploration should load its original music loop")
		assert((scene.grove_music.stream as AudioStreamWAV).loop_mode == AudioStreamWAV.LOOP_FORWARD, "the exploration music should loop")
	assert(scene._tile_kind(0, 0) == 100, "the deterministic grove trail should pass through the arena gate")
	var twin = load("res://scenes/exploration.tscn").instantiate()
	assert(scene._tile_kind(19, 7) == twin._tile_kind(19, 7), "world tile generation should be deterministic at fixed coordinates")
	twin.free()
	assert(not scene._near_gate(), "the starting point should be outside the arena gate")
	var starting_position: Vector2 = scene.player.position
	scene._move_player(Vector2.RIGHT, 1.0)
	assert(scene.player.position.x > starting_position.x, "exploration movement should update the animal position")
	scene._move_player(scene.ARENA_GATE - scene.player.position, 1.0)
	assert(scene._near_gate(), "the player should be able to reach the arena gate")
	var npc_start: Vector2 = scene.npc.position
	scene.npc_wander_timer = 100.0
	scene.npc_velocity = Vector2(36.0, 0.0)
	scene.npc_animation_state = "run"
	scene.npc_sprite.texture = scene.NPC_RUN_TEXTURE
	for frame_index in range(4):
		scene.npc_animation_elapsed = float(frame_index) * scene.NPC_RUN_FRAME_SECONDS + 0.001
		scene._update_npc(0.001)
		assert(scene.npc_sprite.texture == scene.NPC_RUN_TEXTURE and scene.npc_sprite.hframes == 4 and scene.npc_sprite.frame == frame_index, "the wandering trader should select anatomical run frame %d" % frame_index)
	scene.player.position = scene.npc.position
	scene._toggle_shop()
	assert(scene.shop_open, "the player should be able to open the trader while nearby")
	var npc_interaction_position: Vector2 = scene.npc.position
	for frame_index in range(4):
		scene.npc_animation_elapsed = float(frame_index) * scene.NPC_IDLE_FRAME_SECONDS + 0.001
		scene._update_npc(0.001)
		assert(scene.npc_sprite.texture == scene.NPC_IDLE_TEXTURE and scene.npc_sprite.hframes == 4 and scene.npc_sprite.frame == frame_index, "the trader should use a distinct idle frame while the player shops")
	assert(scene.npc.position.is_equal_approx(npc_interaction_position), "the trader should pause its wandering during interaction")
	scene._toggle_shop()
	npc_start = scene.npc.position
	scene.npc_wander_timer = 0.0
	scene._update_npc(2.5)
	assert(scene.npc.position.distance_to(npc_start) > 0.0, "the grove animal should wander autonomously")
	print("exploration_smoke: PASS (deterministic grove, four-species and four-evolution idle/run frames, movement, shared roster, arena gate, autonomous animal)")
	scene.queue_free()
	await process_frame
	assert(audio_settings._current_ambience_path.is_empty(), "leaving Mosslight should stop and clear its forest ambience")
	await create_timer(0.1).timeout
	DirAccess.remove_absolute(ProjectSettings.globalize_path(profile_path))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(profile_path + ".tmp"))
	root.get_node("GameState").selected_creature_id = "ember_fox"
	scene = null
	quit(0)
