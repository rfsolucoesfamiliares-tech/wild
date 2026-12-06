extends SceneTree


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
	var phases := [{"time":0.0,"frame":0},{"time":0.09,"frame":1},{"time":0.16,"frame":2},{"time":0.3,"frame":3}]
	for species_index in range(arena.arena_roster.size()):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for phase_index in range(phases.size()):
			var phase: Dictionary = phases[phase_index]
			arena.ended = false
			arena.player_attack_heavy = true
			arena.player_attack_flash = 0.4
			arena.player_attack_elapsed = float(phase.time)
			arena.player_attack_windup = 0.1
			arena.player_attack_impact = 0.1
			var state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			var expected_path := "%s-heavy-attack-strip-v1.png" % str(fighter.id).replace("_", "-")
			if not arena.player_sprite.texture.resource_path.ends_with(expected_path) or arena.player_sprite.frame != int(phase.frame):
				push_error("Heavy attack frame selection failed for %s at phase %d" % [fighter.id, phase_index])
				quit(1)
				return
			if str(arena._simulation_state_hash()) != state_hash:
				push_error("Heavy attack visual changed simulation state for %s" % fighter.id)
				quit(1)
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected Android landscape viewport 800x360")
				quit(1)
				return
			var destination := Vector2i((phase_index % 2) * 800, (phase_index / 2) * 360)
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-heavy-attack-frames-800x360.png" % str(fighter.id))
		if contact.save_png(output) != OK:
			push_error("Could not save heavy attack captures for %s" % fighter.id)
			quit(1)
			return
	print("capture_android_heavy_attack_visuals: PASS (four 2x2 800x360 runtime sheets; heavy attack art changes presentation only)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
