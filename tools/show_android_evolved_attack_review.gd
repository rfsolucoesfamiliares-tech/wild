extends SceneTree


func _initialize() -> void:
	_show_review.call_deferred()


func _show_review() -> void:
	var arguments := {}
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with("--") and argument.contains("="):
			var pair := argument.trim_prefix("--").split("=", false, 1)
			arguments[pair[0]] = pair[1]
	var species_id := str(arguments.get("species", "ember_fox_evolved"))
	var species_index := 1 if species_id == "moss_badger_evolved" else 0
	var frame_index := clampi(int(arguments.get("frame", "2")), 0, 3)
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
	arena.player_species_index = species_index
	arena.player_is_evolved = true
	arena._update_player_appearance()
	arena.player_animation_state = 2 # FighterAnim.ATTACK.
	arena.player_attack_heavy = false
	arena.player_attack_duration = 0.4
	arena.player_attack_windup = 0.1 if species_index == 0 else 0.12
	arena.player_attack_impact = 0.1 if species_index == 0 else 0.08
	arena.player_attack_flash = 0.4
	arena.player_attack_elapsed = [0.0, 0.09, 0.16, 0.3][frame_index]
	arena.player_special_pending = false
	arena.player_hit_flash = 0.0
	adapter._process(0.0)
	print("Android 640x360 evolved attack review: %s frame %d" % [species_id, frame_index])
	while true:
		await process_frame
