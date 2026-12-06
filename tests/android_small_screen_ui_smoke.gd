extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var window_size := root.size
	root.size = Vector2i(800, 360)
	await process_frame
	await process_frame
	var menu = load("res://scenes/main_menu.tscn").instantiate()
	root.add_child(menu)
	current_scene = menu
	await process_frame
	var viewport_size: Vector2 = menu.get_viewport_rect().size
	assert(viewport_size.x >= 640.0 and viewport_size.y >= 360.0, "Android landscape layout should keep its minimum design viewport while expanding to wider screens: %s" % viewport_size)
	var expected_offset_x := maxf(0.0, (viewport_size.x - 640.0) * 0.5)
	assert(is_equal_approx(menu.get_node("JourneyMenu").position.x, 34.0 + expected_offset_x), "main menu should center its fixed-width content group in wider landscape viewports")
	assert(menu.buttons.arena.custom_minimum_size.y >= 21.0, "main-menu touch targets should be at least 21 logical pixels high")
	assert(menu.buttons.arena.get_theme_font_size("font_size") >= 11, "primary destination labels should use the Android small-screen font size")
	var menu_card: Control = menu.get_node("JourneyMenu")
	var roster: Control = menu.get_node("CreatureShowcase")
	assert(menu_card.get_global_rect().end.x <= viewport_size.x, "destination menu should remain inside the landscape viewport")
	assert(roster.get_global_rect().end.x <= viewport_size.x, "creature showcase should remain inside the landscape viewport")
	assert(menu.buttons.collection.get_global_rect().end.y <= viewport_size.y, "collection touch target should remain above the viewport edge")
	menu._open_credits()
	await process_frame
	var info_panel: Control = menu.info_overlay.get_node("MenuInfoPanel")
	assert(info_panel.position.x >= 0.0 and info_panel.get_rect().end.x <= viewport_size.x, "modal panel should be centered and fit a small landscape viewport")
	assert(info_panel.position.y >= 0.0 and info_panel.get_rect().end.y <= viewport_size.y, "modal panel should not clip vertically on a small landscape viewport")
	root.remove_child(menu)
	menu.free()

	var hub = load("res://scenes/minigames_hub.tscn").instantiate()
	root.add_child(hub)
	current_scene = hub
	await process_frame
	var hub_card: Control = hub.get_node("MinigameGridCard")
	assert(hub_card.position.x > 28.0 and hub_card.get_global_rect().end.x <= viewport_size.x, "minigame hub should center and fit within the wide landscape viewport")
	assert(hub.minigame_buttons.ground_race.custom_minimum_size.y >= 44.0, "minigame destinations should retain finger-sized touch targets")
	root.remove_child(hub)
	hub.free()

	var collection = load("res://scenes/creature_collection.tscn").instantiate()
	root.add_child(collection)
	current_scene = collection
	await process_frame
	var roster_card: Control = collection.get_node("CollectionRoster")
	var record_card: Control = collection.get_node("CreatureRecord")
	assert(roster_card.position.x > 28.0 and roster_card.get_global_rect().end.x <= viewport_size.x, "collection roster should center and fit in landscape")
	assert(record_card.get_global_rect().end.x <= viewport_size.x, "creature detail panel should fit in landscape")
	assert(collection.creature_buttons.ember_fox.custom_minimum_size.y >= 48.0, "creature selection rows should remain finger-sized")
	print("PASS: Android small-screen landscape menu layout %.0fx%.0f" % [viewport_size.x, viewport_size.y])
	root.remove_child(collection)
	collection.free()
	root.size = window_size
	quit(0)
