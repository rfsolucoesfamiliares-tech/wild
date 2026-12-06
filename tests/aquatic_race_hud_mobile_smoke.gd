extends SceneTree

const VIEWPORTS := [Vector2i(800, 360), Vector2i(720, 320)]


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var original_size := root.size
	for test_size in VIEWPORTS:
		root.size = test_size
		await process_frame
		await process_frame
		var viewport_size := root.get_visible_rect().size
		assert(viewport_size.x > viewport_size.y, "aquatic race phone smoke requires landscape")

		var game = load("res://scenes/minigames/aquatic_race.tscn").instantiate()
		game.profile_path = "user://aquatic_hud_mobile_%d_profile.json" % test_size.x
		game.inventory_path = "user://aquatic_hud_mobile_%d_inventory.json" % test_size.x
		game.record_path = "user://aquatic_hud_mobile_%d_records.json" % test_size.x
		root.add_child(game)
		current_scene = game
		await process_frame
		await process_frame

		var hud_rect: Rect2 = game.hud_panel.get_global_rect()
		assert(hud_rect.position.x >= 15.0 and hud_rect.position.y >= 13.0, "aquatic race HUD should preserve phone edge margins")
		assert(absf(hud_rect.end.x - viewport_size.x + 16.0) < 1.0, "aquatic race HUD should use the available landscape width")
		assert(hud_rect.end.y <= viewport_size.y, "aquatic race HUD must fit the phone height")
		for state in ["intro", "race", "result"]:
			game.race_started = state == "race"
			game.race_finished = state == "result"
			game._update_hud()
			await process_frame
			for label in [game.status_label, game.course_label, game.oxygen_label, game.result_label]:
				assert(label.get_theme_font_size("font_size") >= 13, "aquatic race HUD text must remain readable on small phones")
				assert(label.autowrap_mode != TextServer.AUTOWRAP_OFF, "long aquatic race instructions must wrap")
				if not label.text.is_empty():
					var label_rect: Rect2 = label.get_global_rect()
					assert(label_rect.position.x >= hud_rect.position.x and label_rect.end.x <= hud_rect.end.x + 1.0, "aquatic race HUD text must stay inside its panel")
					assert(label_rect.position.y >= hud_rect.position.y and label_rect.end.y <= hud_rect.end.y + 1.0, "aquatic race HUD text must stay inside its panel")

		root.remove_child(game)
		game.free()
		await process_frame

	root.size = original_size
	print("aquatic_race_hud_mobile_smoke: PASS (landscape HUD bounds, readable type and wrapped instructions at 800x360/720x320)")
	quit(0)
