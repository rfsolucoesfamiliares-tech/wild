extends SceneTree

const VIEWPORTS := [Vector2i(800, 360), Vector2i(720, 320)]
var _audio_settings: Node


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var original_size := root.size
	_audio_settings = root.get_node("AudioSettings")
	assert(ProjectSettings.get_setting("display/window/handheld/orientation") == DisplayServer.SCREEN_LANDSCAPE, "Android project orientation must be fixed landscape, not only the test viewport")
	var export_presets := FileAccess.get_file_as_string("res://export_presets.cfg")
	assert(export_presets.contains("screen/orientation=0"), "Android export preset must explicitly force landscape")
	var game_state_source := FileAccess.get_file_as_string("res://scripts/game_state.gd")
	assert(game_state_source.contains("if OS.has_feature(\"android\"):") and game_state_source.contains("DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)"), "Android startup must actively force fixed landscape orientation")
	assert(game_state_source.contains("NOTIFICATION_APPLICATION_RESUMED") and game_state_source.contains("NOTIFICATION_WM_WINDOW_FOCUS_IN") and game_state_source.contains("_enforce_android_landscape()"), "Android foreground and focus transitions must reassert landscape orientation")
	assert(ProjectSettings.get_setting("input_devices/pointing/emulate_mouse_from_touch", false), "Android Control taps should route to GUI buttons")
	for test_size in VIEWPORTS:
		root.size = test_size
		await process_frame
		await process_frame
		var viewport_size: Vector2 = root.get_visible_rect().size
		assert(viewport_size.x > viewport_size.y, "Android layout smoke only accepts landscape viewports")

		var menu = load("res://scenes/main_menu.tscn").instantiate()
		root.add_child(menu)
		current_scene = menu
		await process_frame
		await process_frame
		assert(menu.buttons.settings.custom_minimum_size.y >= 28.0, "main menu destinations need larger touch targets")
		_assert_control_inside(menu.get_node("JourneyMenu"), viewport_size, "main menu")

		menu._open_settings()
		await process_frame
		await process_frame
		var settings_panel: Control = menu.info_overlay.get_node("MenuInfoPanel")
		_assert_rect_inside(settings_panel.get_global_rect(), viewport_size, "settings panel")
		var sound_button: Button = menu.buttons.settings_sound
		await _tap(sound_button)
		assert(_audio_settings._panel != null and _audio_settings._panel.visible, "touch should open the sound settings overlay")
		var sound_close: Button = _audio_settings._panel.find_child("CloseSoundSettingsButton", true, false)
		assert(sound_close != null and sound_close.custom_minimum_size.y >= 44.0, "sound settings need a large on-screen close button")
		_assert_rect_inside(sound_close.get_global_rect(), viewport_size, "sound close button")
		await _tap(sound_close)
		assert(not _audio_settings._panel.visible, "a touch should close sound settings without a keyboard")

		menu._open_control_settings()
		await process_frame
		await process_frame
		var binding: Button = menu.buttons.settings_controls_rows.find_child("Binding_move_left", true, false)
		assert(binding != null and binding.custom_minimum_size.y >= 44.0, "control remapping rows need finger-sized binding targets")
		var control_scroll: Control = menu.info_overlay.find_child("ControlSettingsScroll", true, false)
		_assert_rect_inside(control_scroll.get_global_rect(), viewport_size, "control remapping scroll area")
		_assert_rect_inside(menu.buttons.settings_controls_back.get_global_rect(), viewport_size, "control settings back button")
		await _tap(menu.buttons.settings_controls_back)
		assert(menu.info_overlay != null and menu.info_overlay.visible, "touching Back should return to settings")

		menu._open_support()
		await process_frame
		await process_frame
		_assert_rect_inside(menu.info_overlay.get_node("MenuInfoPanel").get_global_rect(), viewport_size, "support panel")
		_assert_rect_inside(menu.buttons.support_save.get_global_rect(), viewport_size, "support save button")
		_assert_rect_inside(menu.buttons.support_close.get_global_rect(), viewport_size, "support close button")
		menu._open_community_servers()
		await process_frame
		await process_frame
		_assert_rect_inside(menu.info_overlay.get_node("MenuInfoPanel").get_global_rect(), viewport_size, "community servers panel")
		_assert_rect_inside(menu.buttons.community_servers_save.get_global_rect(), viewport_size, "community save button")
		_assert_rect_inside(menu.buttons.community_servers_close.get_global_rect(), viewport_size, "community back button")
		menu._open_new_world_confirmation()
		await process_frame
		await process_frame
		_assert_rect_inside(menu.info_overlay.get_node("MenuInfoPanel").get_global_rect(), viewport_size, "new world confirmation panel")
		_assert_rect_inside(menu.buttons.new_world_confirm.get_global_rect(), viewport_size, "new world confirm button")
		_assert_rect_inside(menu.buttons.new_world_cancel.get_global_rect(), viewport_size, "new world cancel button")
		menu._clear_info_overlay()
		root.remove_child(menu)
		menu.free()
		await process_frame

		var hub = load("res://scenes/minigames_hub.tscn").instantiate()
		root.add_child(hub)
		current_scene = hub
		await process_frame
		await process_frame
		_assert_control_inside(hub.get_node("MinigameGridCard"), viewport_size, "minigame grid")
		for button in hub.minigame_buttons.values():
			assert(button.custom_minimum_size.y >= 44.0, "minigame entries need finger-sized targets")
			_assert_control_inside(button, viewport_size, "minigame entry")
		root.remove_child(hub)
		hub.free()
		await process_frame

		var collection = load("res://scenes/creature_collection.tscn").instantiate()
		root.add_child(collection)
		current_scene = collection
		await process_frame
		await process_frame
		_assert_control_inside(collection.get_node("CollectionRoster"), viewport_size, "creature roster")
		_assert_control_inside(collection.get_node("CreatureRecord"), viewport_size, "creature record")
		for button in collection.creature_buttons.values():
			assert(button.custom_minimum_size.y >= 48.0, "creature selection entries need finger-sized targets")
			_assert_control_inside(button, viewport_size, "creature selection entry")
		root.remove_child(collection)
		collection.free()
		await process_frame

		var arena = load("res://scenes/arena.tscn").instantiate()
		arena.profile_path = "user://android_mobile_screen_coverage_%d.json" % test_size.x
		root.add_child(arena)
		current_scene = arena
		await process_frame
		await process_frame
		var arena_button_controls: Array[Control] = [
			arena.arena_ruleset_option,
			arena.competitive_trial_button,
			arena.tournament_button,
			arena.arena_mode_button_ref,
			arena.local_duel_button_ref,
			arena.ui.get_node("ControlsButton"),
			arena.ui.get_node("AudioSettingsButton"),
		]
		var furthest_button_bottom := 0.0
		for left_index in range(arena_button_controls.size()):
			var left_rect: Rect2 = arena_button_controls[left_index].get_global_rect()
			_assert_rect_inside(left_rect, viewport_size, "arena top-row button")
			assert(left_rect.size.x >= 44.0 and left_rect.size.y >= 44.0, "arena top-row button must remain a finger-sized Android touch target")
			assert(arena_button_controls[left_index].get_theme_font_size("font_size") >= 12, "arena top-row labels must remain legible on small phones")
			furthest_button_bottom = maxf(furthest_button_bottom, left_rect.end.y)
			for right_index in range(left_index + 1, arena_button_controls.size()):
				var right_rect: Rect2 = arena_button_controls[right_index].get_global_rect()
				assert(not left_rect.intersects(right_rect), "arena top-row buttons must not collide: %s %s vs %s %s" % [arena_button_controls[left_index].name, left_rect, arena_button_controls[right_index].name, right_rect])
		var status_rect: Rect2 = arena.tournament_status_label.get_global_rect()
		assert(status_rect.position.y >= furthest_button_bottom + 4.0, "arena status copy must be separated from the touch button row")
		var progress_rect: Rect2 = arena.progress_label.get_global_rect()
		for button in arena_button_controls:
			assert(not button.get_global_rect().intersects(progress_rect), "arena top-row buttons must not obscure progression copy")
		arena._toggle_controls_panel()
		await process_frame
		_assert_control_inside(arena.controls_panel, viewport_size, "arena remap panel")
		_assert_control_inside(arena.controls_scroll, viewport_size, "arena remap scroll area")
		for button in arena.controls_rows.find_children("*", "Button", true, false):
			assert(button.custom_minimum_size.y >= 44.0, "arena control binding targets should remain finger-sized")
		var touch_layer: CanvasLayer = root.get_node("AndroidTouchControls")
		touch_layer.force_enabled_for_test = true
		touch_layer._refresh_visibility()
		var touch_overlay: Control = touch_layer.touch_overlay
		var safe_bounds: Rect2 = touch_overlay._safe_bounds()
		var joystick_rect := Rect2(touch_overlay._joystick_center() - Vector2(52.0, 52.0), Vector2(104.0, 104.0))
		_assert_rect_inside_safe(joystick_rect, safe_bounds, "joystick safe area")
		for button in touch_overlay.BUTTONS:
			var center: Vector2 = touch_overlay._button_center(str(button.action))
			_assert_rect_inside_safe(Rect2(center - Vector2(26.0, 26.0), Vector2(52.0, 52.0)), safe_bounds, "command safe area")
		touch_layer.force_enabled_for_test = false
		touch_layer._refresh_visibility()
		root.remove_child(arena)
		arena.free()
		await process_frame

	var overlay: CanvasLayer = root.get_node("AndroidTouchControls")
	overlay.force_enabled_for_test = false
	if _audio_settings._panel != null:
		_audio_settings._panel.visible = false
	root.size = original_size
	print("PASS: Android settings and arena touch targets, modal safe bounds and scrolling at 800x360/720x320")
	quit(0)


func _tap(control: Control) -> void:
	assert(control != null and control.is_visible_in_tree(), "touch target must be visible")
	# Headless SceneTree cannot synthesize OS touch->GUI motion; exercise the Button action signal after checking its touch target.
	control.pressed.emit()
	await process_frame


func _assert_control_inside(control: Control, viewport_size: Vector2, label: String) -> void:
	_assert_rect_inside(control.get_global_rect(), viewport_size, label)


func _assert_rect_inside(rect: Rect2, viewport_size: Vector2, label: String) -> void:
	assert(rect.size.x > 0.0 and rect.size.y > 0.0, "%s must have a laid-out touch area" % label)
	assert(rect.position.x >= -1.0 and rect.position.y >= -1.0, "%s begins outside the viewport: %s" % [label, rect])
	assert(rect.end.x <= viewport_size.x + 1.0 and rect.end.y <= viewport_size.y + 1.0, "%s is clipped by the viewport: %s within %s" % [label, rect, viewport_size])


func _assert_rect_inside_safe(rect: Rect2, safe_bounds: Rect2, label: String) -> void:
	assert(rect.position.x >= safe_bounds.position.x and rect.position.y >= safe_bounds.position.y, "%s begins outside the display safe area: %s in %s" % [label, rect, safe_bounds])
	assert(rect.end.x <= safe_bounds.end.x and rect.end.y <= safe_bounds.end.y, "%s exceeds the display safe area: %s in %s" % [label, rect, safe_bounds])
