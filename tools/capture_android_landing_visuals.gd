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
	for index in range(arena.arena_roster.size()):
		arena.player_species_index = index
		var fighter: Dictionary = arena._current_fighter()
		arena.player_sprite.texture = load(str(fighter.idle_animation))
		arena.player_sprite.hframes = 4
		arena.player_sprite.frame = 0
		for frame_index in range(4):
			var elapsed := float(frame_index) * 0.03 + 0.001
			arena.player_landing_timer = maxf(0.0, 0.12 - elapsed)
			arena.player_air_height = 0.0
			arena.player_jump_velocity = 0.0
			arena.player_animation_state = 11 # FighterAnim.LAND.
			arena.player_animation_time = elapsed
			adapter._process(0.0)
			await process_frame
			if root.get_texture().get_width() != 800 or root.get_texture().get_height() != 360:
				push_error("Expected exact 800x360 Android landscape capture")
				quit(1)
				return
			if arena.player_sprite.texture == null or not arena.player_sprite.texture.resource_path.ends_with("%s-landing-strip-v1.png" % str(fighter.id).replace("_", "-")) or arena.player_sprite.frame != frame_index:
				push_error("landing frame %d was not selected for %s" % [frame_index, fighter.id])
				arena.queue_free()
				await process_frame
				quit(1)
				return
			var output := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-landing-frame-%d-800x360.png" % [fighter.id, frame_index])
			if root.get_texture().get_image().save_png(output) != OK:
				push_error("could not save landing frame %d capture for %s" % [frame_index, fighter.id])
				arena.queue_free()
				await process_frame
				quit(1)
				return
	print("capture_android_landing_visuals: PASS (sixteen 800x360 Android landscape captures; four distinct runtime landing frames for each base species)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
