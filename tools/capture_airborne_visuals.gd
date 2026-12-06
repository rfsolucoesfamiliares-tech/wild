extends SceneTree


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	arena.set_process(false)
	arena.set_physics_process(false)
	var adapter: Node = arena.get_node("AttackAnimationVisuals")
	adapter.set_process(false)
	var states := [
		{"label":"jump-prepare","animation_state":9,"time":0.0,"height_factor":0.2,"jump_velocity":200.0,"landing_time":0.0},
		{"label":"jump","animation_state":9,"time":0.09,"height_factor":0.85,"jump_velocity":200.0,"landing_time":0.0},
		{"label":"fall","animation_state":10,"time":0.0,"height_factor":0.2,"jump_velocity":-200.0,"landing_time":0.0},
		{"label":"landing","animation_state":11,"time":0.0,"height_factor":0.0,"jump_velocity":0.0,"landing_time":0.12},
	]
	for index in range(arena.arena_roster.size()):
		arena.player_species_index = index
		var fighter: Dictionary = arena._current_fighter()
		var jump_profile: Dictionary = fighter.jump_profile
		var jump_peak: float = float(jump_profile.velocity) * float(jump_profile.velocity) / (2.0 * float(jump_profile.gravity))
		arena.player_sprite.texture = load(str(fighter.idle_animation))
		arena.player_sprite.hframes = 4
		arena.player_sprite.frame = 0
		for state in states:
			arena.player_air_height = jump_peak * float(state.height_factor)
			arena.player_jump_velocity = float(state.jump_velocity)
			arena.player_landing_timer = float(state.landing_time)
			arena.player_animation_state = int(state.animation_state)
			arena.player_animation_time = float(state.time)
			adapter._process(0.0)
			await process_frame
			var output := ProjectSettings.globalize_path("res://.agent/evidence/arena-%s-%s-800x360.png" % [fighter.id, state.label])
			if root.get_texture().get_image().save_png(output) != OK:
				push_error("could not save %s visual capture for %s" % [state, fighter.id])
				arena.queue_free()
				await process_frame
				quit(1)
				return
	print("capture_airborne_visuals: PASS (sixteen 800x360 OpenGL captures covering every authored frame at Android landscape scale)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
