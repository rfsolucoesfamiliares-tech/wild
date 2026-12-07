extends SceneTree


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(800, 360)
	await process_frame
	var exploration = load("res://scenes/exploration.tscn").instantiate()
	root.add_child(exploration)
	current_scene = exploration
	await process_frame
	await process_frame
	exploration.set_process(false)
	exploration.set_physics_process(false)
	exploration.npc.position = Vector2(112.0, -90.0)
	exploration.npc_wander_timer = 100.0
	exploration.npc_velocity = Vector2(36.0, 0.0)
	var states := [
		{"name":"run","texture":exploration.NPC_RUN_TEXTURE,"duration":exploration.NPC_RUN_FRAME_SECONDS},
		{"name":"interaction-idle","texture":exploration.NPC_IDLE_TEXTURE,"duration":exploration.NPC_IDLE_FRAME_SECONDS},
	]
	for state in states:
		var contact := Image.create(1600, 720, false, Image.FORMAT_RGBA8)
		exploration.shop_open = state.name == "interaction-idle"
		exploration.npc_animation_state = state.name if state.name == "run" else "idle"
		exploration.npc_sprite.texture = state.texture
		exploration.npc_sprite.hframes = 4
		for frame_index in range(4):
			exploration.npc_animation_elapsed = float(frame_index) * state.duration + 0.001
			exploration._update_npc(0.0)
			if exploration.npc_sprite.texture != state.texture or exploration.npc_sprite.hframes != 4 or exploration.npc_sprite.frame != frame_index:
				push_error("NPC %s frame %d was not selected" % [state.name, frame_index])
				quit(1)
				return
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_width() != 800 or rendered.get_height() != 360:
				push_error("Expected exact 800x360 Android exploration capture")
				quit(1)
				return
			var destination := Vector2i((frame_index % 2) * 800, int(frame_index / 2) * 360)
			contact.blit_rect(rendered, Rect2i(0, 0, 800, 360), destination)
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-exploration-npc-%s-alpha60-800x360.png" % state.name)
		if contact.save_png(output) != OK:
			push_error("Could not save NPC %s contact sheet" % state.name)
			quit(1)
			return
	print("capture_android_npc_exploration_animation: PASS (four real Moss Badger run and interaction-idle frames in full 800x360 landscape runtime captures)")
	current_scene = null
	exploration.queue_free()
	await process_frame
	await create_timer(0.2).timeout
	quit(0)
