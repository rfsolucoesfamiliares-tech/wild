extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	root.size = Vector2i(800, 360)
	await process_frame
	var game_state: Node = root.get_node("GameState")
	var original_creature := str(game_state.selected_creature_id)
	var controls: CanvasLayer = root.get_node("AndroidTouchControls")
	controls.force_enabled_for_test = true
	var overlay: Control = controls.touch_overlay

	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	controls._refresh_visibility()
	assert(overlay._pause_supported(), "offline arena should expose Android pause")
	var progress_before: Dictionary = arena.profile_store.get_progress(original_creature).duplicate(true)
	var pause_rect: Rect2 = overlay._pause_button_rect()
	assert(pause_rect.end.x <= overlay._safe_bounds().end.x and pause_rect.position.y >= overlay._safe_bounds().position.y, "pause affordance should stay within the landscape safe area")
	var pause_touch := InputEventScreenTouch.new()
	pause_touch.index = 5
	pause_touch.position = pause_rect.get_center()
	pause_touch.pressed = true
	overlay._input(pause_touch)
	assert(paused and overlay._pause_panel_open, "opening pause should pause gameplay and draw its panel")
	pause_touch.pressed = false
	overlay._input(pause_touch)
	var buttons: Dictionary = overlay._pause_panel_buttons()
	var panel_touch := InputEventScreenTouch.new()
	panel_touch.index = 4
	panel_touch.position = buttons.resume.get_center()
	panel_touch.pressed = true
	overlay._input(panel_touch)
	assert(not paused and not overlay._pause_panel_open, "resume touch should restore gameplay processing")
	assert(str(game_state.selected_creature_id) == original_creature and current_scene == arena, "pausing should preserve the current match and selected creature")
	assert(arena.profile_store.get_progress(original_creature) == progress_before, "pausing and resuming should leave saved match progression unchanged")
	root.size = Vector2i(720, 320)
	await process_frame
	var small_pause_rect: Rect2 = overlay._pause_button_rect()
	var small_buttons: Dictionary = overlay._pause_panel_buttons()
	assert(small_pause_rect.end.x <= overlay._safe_bounds().end.x and small_pause_rect.end.y <= overlay._safe_bounds().end.y, "pause affordance should remain reachable on compact landscape phones")
	assert(small_buttons.resume.size.x >= 44.0 and small_buttons.settings.size.x >= 44.0 and small_buttons.menu.size.x >= 44.0 and small_buttons.panel.size.x <= overlay._safe_bounds().size.x, "pause actions should retain useful touch targets on compact phones")
	root.size = Vector2i(800, 360)
	await process_frame
	var back := InputEventKey.new()
	back.keycode = KEY_ESCAPE
	back.physical_keycode = KEY_ESCAPE
	back.pressed = true
	overlay._input(back)
	assert(paused, "Android system Back/Escape should open the gameplay pause panel")
	back.pressed = false
	var sound_touch := InputEventScreenTouch.new()
	sound_touch.index = 6
	sound_touch.position = overlay._pause_panel_buttons().settings.get_center()
	sound_touch.pressed = true
	overlay._input(sound_touch)
	var audio_settings: Node = root.get_node("AudioSettings")
	assert(paused and overlay._pause_settings_open and audio_settings.is_panel_visible(), "pause menu should expose touchable sound settings without resuming gameplay")
	assert(audio_settings.process_mode == Node.PROCESS_MODE_ALWAYS and audio_settings._panel.process_mode == Node.PROCESS_MODE_ALWAYS, "sound controls should remain interactive while gameplay is paused")
	sound_touch.pressed = false
	overlay._input(sound_touch)
	back.pressed = true
	overlay._input(back)
	assert(paused and not audio_settings.is_panel_visible(), "Back from sound settings should return to the still-paused menu")
	back.pressed = false
	overlay._input(back)
	back.pressed = true
	overlay._input(back)
	assert(not paused, "Android system Back/Escape should resume when the pause panel is open")

	root.remove_child(arena)
	arena.free()
	var exploration = load("res://scenes/exploration.tscn").instantiate()
	root.add_child(exploration)
	current_scene = exploration
	await process_frame
	controls._refresh_visibility()
	overlay.pause_game()
	assert(paused, "exploration should pause through the shared Android controls")
	overlay.return_to_menu()
	await process_frame
	await process_frame
	assert(not paused and current_scene != null and str(current_scene.name) == "AnimaWildsMainMenu", "return to menu should safely unpause and navigate from exploration")
	assert(str(game_state.selected_creature_id) == original_creature, "return navigation should not reset saved creature selection")

	var menu = current_scene
	root.remove_child(menu)
	menu.free()
	var minigame = load("res://scenes/minigames/ground_race.tscn").instantiate()
	root.add_child(minigame)
	current_scene = minigame
	await process_frame
	controls._refresh_visibility()
	assert(overlay._pause_supported(), "offline minigames should expose Android pause")
	overlay.pause_game()
	assert(paused, "minigame should stop while the shared pause panel is open")
	overlay.resume_game()
	assert(not paused and current_scene == minigame, "resuming a minigame should preserve its active scene")
	overlay.pause_game()
	overlay.return_to_menu()
	await process_frame
	await process_frame
	assert(not paused and str(current_scene.name) == "AnimaWildsMainMenu", "minigames should support safe return to menu")
	controls.force_enabled_for_test = false
	print("PASS: Android pause button, compact safe bounds, touch resume, system Back, arena/exploration/minigame routes and unchanged progression")
	quit(0)
