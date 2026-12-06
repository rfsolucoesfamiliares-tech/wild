extends SceneTree

const SPECIES := ["ember_fox", "moss_badger", "river_otter", "amber_beetle"]
const STATES := ["idle", "run", "airborne", "dodge", "landing", "match_outcome", "knockout"]


func _initialize() -> void:
	_capture.call_deferred()


func _capture() -> void:
	root.size = Vector2i(640, 360)
	await process_frame
	for species_id in SPECIES:
		root.get_node("GameState").selected_creature_id = species_id
		var game = load("res://scenes/minigames/obstacle_course.tscn").instantiate()
		game.profile_path = "user://obstacle_capture_%s_profile.json" % species_id
		game.inventory_path = "user://obstacle_capture_%s_inventory.json" % species_id
		game.record_path = "user://obstacle_capture_%s_records.json" % species_id
		root.add_child(game)
		current_scene = game
		await process_frame
		game.set_process(false)
		game.set_physics_process(false)
		game.elapsed = 2.7
		game.player_distance = 420.0
		game.rival_distance = 395.0
		game.track_items.clear()
		for item in [
			{"distance": 460.0, "lane": 0, "kind": "log"},
			{"distance": 620.0, "lane": 2, "kind": "gap"},
			{"distance": 780.0, "lane": 1, "kind": "branch"},
			{"distance": 940.0, "lane": 0, "kind": "boulder"},
			{"distance": 1100.0, "lane": 2, "kind": "berries"},
		]:
			game.track_items.append(item)
		var contact := Image.create(1920, 1080, false, Image.FORMAT_RGBA8)
		for state_index in range(STATES.size()):
			game.started = true
			game.finished = false
			game.won = false
			game.jump_timer = 0.0
			game.duck_timer = 0.0
			game.landing_timer = 0.0
			game.outcome_elapsed = 0.0
			match STATES[state_index]:
				"idle": game.started = false
				"run": pass
				"airborne": game.jump_timer = 0.25
				"dodge": game.duck_timer = 0.3
				"landing": game.landing_timer = 0.18
				"match_outcome", "knockout":
					game.finished = true
					game.won = STATES[state_index] == "match_outcome"
					game.outcome_elapsed = 0.19
			var expected: String = STATES[state_index]
			if game._player_animation_state() != expected:
				push_error("Obstacle state %s did not select expected animation %s" % [STATES[state_index], expected])
				quit(1)
				return
			game._update_hud()
			game.queue_redraw()
			await process_frame
			await process_frame
			var rendered := root.get_texture().get_image()
			if rendered.get_size() != Vector2i(640, 360):
				push_error("Expected 640x360 Android landscape capture, got %s" % rendered.get_size())
				quit(1)
				return
			contact.blit_rect(rendered, Rect2i(0, 0, 640, 360), Vector2i((state_index % 3) * 640, int(state_index / 3) * 360))
		var output := ProjectSettings.globalize_path("res://.agent/evidence/android-obstacle-%s-states-alpha22-640x360.png" % species_id)
		if contact.save_png(output) != OK:
			push_error("Could not save obstacle course frames for %s" % species_id)
			quit(1)
			return
		current_scene = null
		game.queue_free()
		await process_frame
	print("capture_android_obstacle_course_states: PASS (four species, idle/run/jump/dodge/landing/result, seven exact 640x360 Android landscape views each)")
	root.get_node("GameState").selected_creature_id = "ember_fox"
	quit(0)
