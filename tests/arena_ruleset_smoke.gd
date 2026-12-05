extends SceneTree

const ProfileStoreScript = preload("res://scripts/profile_store.gd")
const InventoryScript = preload("res://scripts/equipment_inventory.gd")

var profile_path := "user://arena_ruleset_smoke_profile.json"
var inventory_path := "user://arena_ruleset_smoke_inventory.json"


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	for path in [profile_path, profile_path + ".tmp", inventory_path, inventory_path + ".tmp"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	var arena = load("res://scenes/arena.tscn").instantiate()
	arena.profile_path = profile_path
	arena.equipment_inventory_path = inventory_path
	arena.telemetry_path = "user://arena_ruleset_smoke_telemetry.jsonl"
	root.add_child(arena)
	await process_frame
	arena.set_process(false)
	arena.set_physics_process(false)
	for entry in [["ember_fox", 8], ["moss_badger", 9], ["river_otter", 9], ["amber_beetle", 10]]:
		while arena.profile_store.level_for(entry[0]) < int(entry[1]):
			var level: int = arena.profile_store.level_for(entry[0])
			arena.profile_store.grant_xp(entry[0], arena.profile_store.xp_to_next(level))
	var moon_shell_reward: Dictionary = arena.equipment_inventory.grant_equipment("moon_shell", "arena-ruleset-smoke:moon-shell")
	assert(bool(moon_shell_reward.ok), "smoke inventory should own a deterministic moon shell")
	var moon_shell_instance_id := str(moon_shell_reward.item.instance_id)
	assert(bool(arena.equipment_inventory.equip_for_creature(moon_shell_instance_id, "ember_fox").ok), "player creature should equip its persisted moon shell")
	assert(bool(arena.equipment_inventory.equip_for_creature(moon_shell_instance_id, "river_otter").ok), "candidate creature should share the owned moon shell loadout in the smoke fixture")
	arena.player_species_index = 0
	arena._update_player_appearance()
	var exhibition_hash: String = arena._simulation_state_hash()
	arena.arena_ruleset_option.select(1)
	arena._on_arena_ruleset_selected(1)
	assert(arena.casual_arena_mode and not arena.free_arena_mode, "Casual selection must enter its distinct local ruleset")
	assert(arena.active_arena_ruleset == "casual" and not arena.unified_capacity_normalization_enabled, "Casual must use real growth without competitive normalization")
	assert(not arena.arena_ruleset_option.disabled, "Casual must leave the ruleset selector available for a visible Exhibition exit")
	assert(arena._uses_rival_profile_stats(), "Casual opponent should resolve its actual persisted fighter profile")
	assert(int(arena.rival_team[0].fighter_index) == 2, "Casual should prefer the closest experience band, then the same equipped rarity band, then power match")
	var matchmaking_matrix := _verify_casual_matchmaking_order(arena)
	var baseline_ember: Dictionary = arena._growth_adjusted_fighter(arena._base_arena_roster[0], 8, false)
	assert(int(arena.arena_roster[0]._arena_progression_level) == 8 and float(arena.arena_roster[0].max_hp) > float(baseline_ember.max_hp), "Casual should add the equipped moon-shell life modifier to actual progression growth")
	assert(float(arena.arena_roster[0].speed) < float(baseline_ember.speed), "Casual should apply the equipped charm's unnormalized speed tradeoff")
	assert(str(arena.arena_roster[0]._pve_equipment_id) == "moon_shell" and int(arena.arena_roster[0]._pve_equipment_band) == 4, "Casual combatant should carry its persisted equipment identity and rarity band")
	assert(str(arena.arena_roster[2]._pve_equipment_id) == "moon_shell", "Casual opponent should load its own persisted equipment profile")
	assert(float(arena._class_stats_for_fighter(arena.arena_roster[0]).defense) > float(arena.class_catalog[str(arena.arena_roster[0].class_id)].stats.defense), "equipped defense modifiers should reach actual arena class stats")
	assert("GEAR BAND 4" in arena.tournament_status_label.text, "Casual HUD should disclose the player's gear band")
	var casual_hash: String = arena._simulation_state_hash()
	assert(casual_hash != exhibition_hash, "Casual state hash must identify its mode and level-adjusted roster")
	arena._on_tournament_button_pressed()
	arena._start_local_tournament()
	arena._on_competitive_trial_button_pressed()
	assert(not arena.tournament_active and not arena.competitive_trial_active and not arena.competitive_loadout_popup.visible and arena.tournament_record_path.is_empty(), "direct tournament and Competitive Trial entrypoints must stay inert in Casual")
	arena._start_competitive_trial()
	assert(arena.casual_arena_mode and arena.active_arena_ruleset == "casual" and not arena.competitive_trial_active and arena._simulation_state_hash() == casual_hash, "direct Competitive Trial start must not transition Casual or alter its state hash")
	_verify_alternative_mode_starters_rejected(arena, "casual", casual_hash)
	assert(arena._simulation_state_hash() == casual_hash, "blocked Casual entrypoints must preserve the ruleset state hash")
	_verify_player_input_routes(arena, "Casual")
	assert(arena._start_arena_ruleset("casual") and arena.active_arena_ruleset == "casual" and arena.player.position == Vector2(190.0, 270.0) and not arena.player_attack_pending, "Casual input coverage should reset to its starting position with no attack left pending")
	casual_hash = arena._simulation_state_hash()
	assert(arena.profile_store.level_for("ember_fox") == 8, "entering Casual must not change persisted progression")
	var casual_matches_before := int(arena.profile_store.get_progress("ember_fox").matches)
	var casual_wins_before := int(arena.profile_store.get_progress("ember_fox").wins)
	var casual_xp_before := int(arena.profile_store.get_progress("ember_fox").xp_total)
	arena.player_has_engaged = true
	arena._finish_match(true)
	assert(int(arena.profile_store.get_progress("ember_fox").matches) == casual_matches_before + 1 and int(arena.profile_store.get_progress("ember_fox").wins) == casual_wins_before + 1, "Casual results should persist match and win history")
	assert(int(arena.profile_store.get_progress("ember_fox").xp_total) == casual_xp_before + 125, "an engaged Casual win should grant and persist the standard 125 XP reward")
	assert(arena._start_arena_ruleset("casual") and arena.profile_store.level_for("ember_fox") == 8, "Casual reward persistence should retain progression without changing its current level")
	arena.player.position = Vector2(190.0, 270.0)
	arena.rival.position = Vector2(450.0, 270.0)
	arena.ai_only_player_snapshot_position = Vector2.ZERO
	arena._update_rival(0.1)
	assert(arena.rival.position.x < 450.0 and is_equal_approx(arena.rival.position.y, 270.0), "Casual AI should approach the actual player using its profiled speed, not an AI-only snapshot")
	assert(bool(arena.equipment_inventory.unequip_creature("ember_fox")), "smoke should be able to remove the persisted charm for a controlled comparison")
	assert(arena._start_arena_ruleset("casual"), "Casual should restart after a loadout change")
	var casual_without_player_gear_hash: String = arena._simulation_state_hash()
	assert(casual_without_player_gear_hash != casual_hash and str(arena.arena_roster[0]._pve_equipment_id).is_empty(), "equipment identity and effects should participate in the Casual state hash")
	assert(bool(arena.equipment_inventory.equip_for_creature(moon_shell_instance_id, "ember_fox").ok), "smoke should restore the persisted player charm")
	assert(arena._start_arena_ruleset("casual") and arena._simulation_state_hash() == casual_hash, "identical progression/equipment setup should reproduce the Casual state hash")

	arena.arena_ruleset_option.select(2)
	arena._on_arena_ruleset_selected(2)
	assert(arena.free_arena_warning.visible, "Free selection must require a visible confirmation warning")
	assert("UNNORMALIZED" in arena.free_arena_warning.title and "equipped charm change combat stats without normalization" in arena.free_arena_warning.dialog_text, "Free warning must explain unnormalized level and equipped charm advantage")
	var casual_before_free_entry_hash: String = arena._simulation_state_hash()
	assert(not arena._start_arena_ruleset("free") and arena.active_arena_ruleset == "casual" and arena._simulation_state_hash() == casual_before_free_entry_hash and arena.free_arena_warning.visible, "direct Free starts must not bypass the visible warning confirmation")
	arena.free_arena_warning.canceled.emit()
	assert(arena.active_arena_ruleset == "casual" and arena.arena_ruleset_option.selected == 1, "canceling Free must restore the current mode selection")
	arena._confirm_free_arena()
	assert(arena.active_arena_ruleset == "casual" and arena._simulation_state_hash() == casual_before_free_entry_hash, "direct confirmation handler calls without an outstanding prompt must not enter Free")
	arena.arena_ruleset_option.select(2)
	arena._on_arena_ruleset_selected(2)
	arena.free_arena_warning.confirmed.emit()
	assert(arena.free_arena_mode and not arena.casual_arena_mode and arena.active_arena_ruleset == "free", "confirmation must enter Free mode")
	assert(not arena.arena_ruleset_option.disabled, "Free must leave the ruleset selector available for a visible Exhibition exit")
	assert(not arena.unified_capacity_normalization_enabled, "Free must not apply competitive normalization")
	assert(int(arena.arena_roster[0]._arena_progression_level) == 8 and float(arena.arena_roster[0].max_hp) > float(arena._base_arena_roster[0].max_hp), "Free must use persisted level growth")
	assert(str(arena.arena_roster[0]._pve_equipment_id) == "moon_shell" and "MOON SHELL" in arena.tournament_status_label.text, "Free must use and disclose the persisted unnormalized charm")
	var free_hash: String = arena._simulation_state_hash()
	assert(free_hash != casual_hash and free_hash != exhibition_hash, "Free must have its own deterministic state hash")
	assert(not arena._start_arena_ruleset("free") and arena._simulation_state_hash() == free_hash, "repeated direct Free starts must require a fresh visible confirmation")
	arena._on_tournament_button_pressed()
	arena._start_local_tournament()
	arena._on_competitive_trial_button_pressed()
	assert(not arena.tournament_active and not arena.competitive_trial_active and not arena.competitive_loadout_popup.visible and arena.tournament_record_path.is_empty(), "direct tournament and Competitive Trial entrypoints must stay inert in Free")
	arena._start_competitive_trial()
	assert(arena.free_arena_mode and arena.active_arena_ruleset == "free" and not arena.competitive_trial_active and arena._simulation_state_hash() == free_hash, "direct Competitive Trial start must not transition Free or alter its state hash")
	_verify_alternative_mode_starters_rejected(arena, "free", free_hash)
	assert(arena._simulation_state_hash() == free_hash, "blocked Free entrypoints must preserve the ruleset state hash")
	_verify_player_input_routes(arena, "Free")
	assert(arena.profile_store.level_for("ember_fox") == 8, "entering Free must not alter the stored level")
	var matches_before := int(arena.profile_store.get_progress("ember_fox").matches)
	var xp_before := int(arena.profile_store.get_progress("ember_fox").xp_total)
	arena.player_has_engaged = true
	arena._finish_match(true)
	assert(int(arena.profile_store.get_progress("ember_fox").matches) == matches_before + 1, "Free match result must persist normal match history")
	assert(int(arena.profile_store.get_progress("ember_fox").xp_total) == xp_before + 125, "Free match result must persist normal earned XP")
	assert(int(arena.profile_store.level_for("ember_fox")) == 8, "match reward must not rewrite the pre-match progression level")
	assert(not arena.arena_ruleset_option.disabled, "the Exhibition exit should work without programmatically re-enabling the selector")
	arena.arena_ruleset_option.select(0)
	arena._on_arena_ruleset_selected(0)
	assert(arena.active_arena_ruleset == "exhibition" and not arena.casual_arena_mode and not arena.free_arena_mode, "Exhibition must be a legal exit from both modes")
	assert(not arena.unified_capacity_normalization_enabled and is_equal_approx(float(arena.arena_roster[0].max_hp), float(arena._base_arena_roster[0].max_hp)), "Exhibition exit must restore the canonical unscaled roster")
	assert(arena.profile_store.level_for("ember_fox") == 8, "mode exit must preserve persisted progression")
	var persisted := ProfileStoreScript.new(profile_path)
	assert(persisted.level_for("ember_fox") == 8 and int(persisted.get_progress("ember_fox").matches) == matches_before + 1, "mode transitions and match reward policy must survive profile reload")
	arena._toggle_local_duel_mode()
	assert(arena.local_duel_mode and arena.active_arena_ruleset == "exhibition", "local P1/P2 duel should enter the separate Exhibition ruleset")
	arena._on_tournament_button_pressed()
	arena._start_local_tournament()
	arena._on_competitive_trial_button_pressed()
	arena._start_competitive_trial()
	assert(not arena.tournament_active and not arena.competitive_trial_active and not arena.competitive_loadout_popup.visible, "tournament and competitive trial entrypoints must reject direct calls during a local duel")
	assert(not arena._start_arena_ruleset("casual") and not arena._start_arena_ruleset("free"), "Casual and Free direct starts must be rejected during a local duel")
	arena.arena_ruleset_option.select(1)
	arena._on_arena_ruleset_selected(1)
	assert(arena.active_arena_ruleset == "exhibition" and arena.arena_ruleset_option.selected == 0, "a direct Casual selection must restore Exhibition while local duel is active")
	arena.arena_ruleset_option.select(2)
	arena._on_arena_ruleset_selected(2)
	assert(arena.active_arena_ruleset == "exhibition" and arena.arena_ruleset_option.selected == 0 and not arena.free_arena_warning.visible, "a direct Free selection must restore Exhibition without showing its warning during local duel")
	for _step in 4:
		arena._toggle_local_duel_mode()
	assert(not arena.local_duel_mode and arena.arena_team_size == 1 and arena.active_arena_ruleset == "exhibition", "local mode should cycle back to Exhibition before Casual/Free can be selected again")
	var rules_hash := _sha256("res://content/arena_matchmaking_rules.json")
	var reloaded_inventory = InventoryScript.new(inventory_path)
	assert(str(reloaded_inventory.equipment_for("ember_fox").equipment_id) == "moon_shell", "equipped charm identity should survive inventory reload")
	var evidence := {"schema_version": 4, "status": "implementation_verified_local_smoke", "scope": "local AI prototype; no network matchmaking or global balance claim", "rules_sha256": rules_hash, "profile_levels": {"ember_fox": 8, "moss_badger": 9, "river_otter": 9, "amber_beetle": 10}, "equipped_item": "moon_shell", "casual_rival": str(arena.arena_roster[2].id), "matchmaking_matrix": matchmaking_matrix, "local_duel_ruleset_isolation": true, "hashes_distinct": {"exhibition_casual": exhibition_hash != casual_hash, "casual_free": casual_hash != free_hash}, "warning_visible_and_cancelable": true, "free_progression_and_equipment_persisted": true, "normalization_enabled": false, "equipment_matching": "Casual prefers the persisted experience band, then equipment rarity band, in-band power proximity and creature ID; nearest available candidate is the deterministic fallback. Casual/Free apply unnormalized equipment effects"}
	var evidence_file := FileAccess.open("res://.agent/evidence/arena-rulesets-equipment-v1.json", FileAccess.WRITE)
	assert(evidence_file != null, "could not write ruleset smoke evidence")
	evidence_file.store_string(JSON.stringify(evidence, "\t") + "\n")
	evidence_file.close()
	var report_file := FileAccess.open("res://.agent/evidence/arena-rulesets-equipment-v1.md", FileAccess.WRITE)
	assert(report_file != null, "could not write ruleset smoke report")
	report_file.store_string("""# Local arena rulesets smoke v1

- Status: local implementation smoke passed; this is not a product gate.
- Casual uses persisted level growth and deterministically selects the nearest experience band, then the persisted equipment rarity band, equipment-adjusted power and creature ID.
- Free displays a cancelable unnormalized progression/equipment warning, uses persisted level growth and equipped charm effects, and records ordinary local XP and match history.
- Exhibition restores the canonical roster; mode transitions leave stored levels intact. Mode hashes differ.
- Competitive normalization remains separately controlled by the COMPETE flow.
- Limitation: the smoke verifies one owned charm and local AI matching only; complete roster balance, PvE reward policy review, and online matchmaking remain separate work.
- Rules hash: `%s`.
- Machine evidence: `arena-rulesets-equipment-v1.json`.
""" % rules_hash)
	report_file.close()
	arena.ambience_player.stop()
	arena.impact_player.stop()
	arena.boss_audio_player.stop()
	arena.queue_free()
	await process_frame
	await create_timer(0.25).timeout
	for path in [profile_path, profile_path + ".tmp", inventory_path, inventory_path + ".tmp", "user://arena_ruleset_smoke_telemetry.jsonl"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	print("arena_ruleset_smoke: PASS exhibition=%s casual=%s free=%s" % [exhibition_hash, casual_hash, free_hash])
	quit(0)


func _verify_casual_matchmaking_order(arena: Node) -> Array[Dictionary]:
	var original_roster: Array = arena.arena_roster.duplicate(true)
	var original_progress: Dictionary = arena.profile_store.creatures.duplicate(true)
	var scenarios: Array[Dictionary] = [
		{"name":"experience-band-first", "levels":[10,11,9,30], "gear":[4,4,0,4], "hp":[100.0,100.0,100.0,100.0], "expected":"river_otter"},
		{"name":"equipment-band-second", "levels":[20,19,20,25], "gear":[3,2,3,5], "hp":[100.0,100.0,100.0,100.0], "expected":"river_otter"},
		{"name":"closest-in-band-power", "levels":[20,20,20,20], "gear":[3,3,3,3], "hp":[100.0,500.0,105.0,120.0], "expected":"river_otter"},
		{"name":"stable-creature-id-tiebreak", "levels":[10,10,10,10], "gear":[4,4,4,4], "hp":[100.0,100.0,100.0,100.0], "expected":"amber_beetle"},
		{"name":"nearest-available-fallback", "levels":[10,10,10,10], "gear":[4,4,4,4], "hp":[100.0,600.0,250.0,400.0], "expected":"river_otter"}
	]
	var results: Array[Dictionary] = []
	var failures: Array[String] = []
	for scenario in scenarios:
		arena.arena_roster = original_roster.duplicate(true)
		for index in arena.arena_roster.size():
			var fighter_id := str(arena.arena_roster[index].id)
			var reference_profile: Dictionary = original_roster[0]
			for stat_key in ["class_id", "base_damage", "special_damage", "speed", "reach"]:
				arena.arena_roster[index][stat_key] = reference_profile[stat_key]
			var progress: Dictionary = arena.profile_store.get_progress(fighter_id)
			progress.level = int(scenario.levels[index])
			arena.profile_store.creatures[fighter_id] = progress
			arena.arena_roster[index]._pve_equipment_band = int(scenario.gear[index])
			arena.arena_roster[index]._pve_equipment_power = 0.0
			arena.arena_roster[index].max_hp = float(scenario.hp[index])
		var selected_index: int = arena._casual_rival_for(0)
		var selected_id := str(arena.arena_roster[selected_index].id)
		var repeat_index: int = arena._casual_rival_for(0)
		var repeat_id := str(arena.arena_roster[repeat_index].id)
		var case_passed := selected_id == str(scenario.expected) and repeat_index == selected_index
		if selected_id != str(scenario.expected):
			failures.append("%s expected %s but selected %s" % [str(scenario.name), str(scenario.expected), selected_id])
		if repeat_index != selected_index:
			failures.append("%s selected differently on repeat: %s vs %s" % [str(scenario.name), selected_id, repeat_id])
		results.append({"case":str(scenario.name), "expected":str(scenario.expected), "selected":selected_id, "repeat_match":repeat_id, "pass":case_passed})
	arena.arena_roster = original_roster
	arena.profile_store.creatures = original_progress
	assert(failures.is_empty(), "Casual matchmaking matrix failed: %s" % "; ".join(failures))
	var matrix_file := FileAccess.open("res://.agent/evidence/casual-matchmaking-order-matrix-v1.json", FileAccess.WRITE)
	assert(matrix_file != null, "could not write Casual matchmaking matrix evidence")
	matrix_file.store_string(JSON.stringify({"schema_version":1, "scope":"local matcher ordering diagnostic; not global balance", "candidate_order":["experience-band distance", "equipment-band distance", "power-band status and distance", "creature ID"], "cases":results}, "\t") + "\n")
	matrix_file.close()
	return results


func _verify_alternative_mode_starters_rejected(arena: Node, ruleset_id: String, expected_hash: String) -> void:
	arena._set_arena_team_size(2)
	arena._set_free_for_all()
	arena._set_survival_mode()
	arena._set_boss_challenge_mode()
	arena._set_boss_challenge_mode(true)
	arena._set_free_training_mode()
	arena._set_ai_only_mode()
	assert(arena.active_arena_ruleset == ruleset_id and arena._simulation_state_hash() == expected_hash, "direct alternative mode starters must not transition %s or alter its simulation hash" % ruleset_id)
	assert(arena.arena_team_size == 1 and not arena.free_for_all_mode and not arena.survival_mode and not arena.boss_challenge_mode and not arena.free_training_mode and not arena.ai_only_mode, "direct alternative mode starters must leave %s mode flags unchanged" % ruleset_id)


func _verify_player_input_routes(arena: Node, ruleset_label: String) -> void:
	var start_position: Vector2 = arena.player.position
	Input.action_press("move_right")
	var movement_snapshot: Dictionary = arena._capture_input_snapshot()
	Input.action_release("move_right")
	var captured_move: Vector2 = movement_snapshot.get("move", Vector2.ZERO)
	assert(captured_move.x > 0.0, "%s should capture the mapped player movement input" % ruleset_label)
	arena._simulate_tick(arena.COMBAT_TICK_DELTA, movement_snapshot)
	assert(arena.player.position.x > start_position.x, "%s movement input should move the player through the shared combat tick" % ruleset_label)
	var attack_event := InputEventAction.new()
	attack_event.action = "light"
	attack_event.pressed = true
	arena._unhandled_input(attack_event)
	arena._simulate_tick(arena.COMBAT_TICK_DELTA, arena._capture_input_snapshot())
	assert(int(arena.match_telemetry.blue_attack_starts) > 0, "%s should route the mapped light attack into combat" % ruleset_label)


func _sha256(path: String) -> String:
	var absolute_path := ProjectSettings.globalize_path(path)
	assert(FileAccess.file_exists(path), "could not read ruleset source for evidence hash")
	return FileAccess.get_sha256(absolute_path)
