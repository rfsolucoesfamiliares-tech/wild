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
	for species_index in range(arena.arena_roster.size()):
		arena.player_species_index = species_index
		var fighter: Dictionary = arena._current_fighter()
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		for frame_index in range(4):
			arena.ended = false
			arena.player_hp = 100.0
			arena.player_animation_state = 0 # FighterAnim.IDLE.
			arena.player_animation_time = float(frame_index) * 0.22
			arena.player_attack_flash = 0.0
			arena.player_special_pending = false
			arena.player_hit_flash = 0.0
			arena.player_guarding = false
			arena.player_dash_animation_timer = 0.0
			var state_hash := str(arena._simulation_state_hash())
			adapter._process(0.0)
			if arena.player_sprite.frame != frame_index or str(arena._simulation_state_hash()) != state_hash:
				push_error("Idle strip frame selection or simulation isolation failed for %s frame %d" % [fighter.id, frame_index])
				quit(1)
				return
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected Android landscape viewport 800x360, got %dx%d" % [rendered.get_width(), rendered.get_height()])
				quit(1)
				return
			var destination := Vector2i((frame_index % 2) * 800, (frame_index / 2) * 360)
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-idle-frames-800x360.png" % fighter.id)
		if contact.save_png(output) != OK:
			push_error("Could not save idle captures for %s" % fighter.id)
			quit(1)
			return
	print("capture_android_idle_frame_visuals: PASS (four 2x2 800x360 runtime sheets; idle frames change presentation only)")
	current_scene = null
	arena.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
