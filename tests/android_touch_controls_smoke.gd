extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	root.size = Vector2i(800, 360)
	await physics_frame
	var controls: CanvasLayer = root.get_node("AndroidTouchControls")
	controls.force_enabled_for_test = true
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	controls._refresh_visibility()
	var overlay: Control = controls.touch_overlay
	assert(overlay.visible, "gameplay scenes should show virtual controls on Android and in the forced desktop smoke")
	assert(overlay.mouse_filter == Control.MOUSE_FILTER_IGNORE, "the overlay must leave touch events outside its controls available to in-game UI")
	var viewport_size: Vector2 = overlay.get_viewport_rect().size
	var joystick_center: Vector2 = overlay._joystick_center()
	var light_center: Vector2 = overlay._button_center("light")
	assert(joystick_center.x > viewport_size.x * 0.7 and joystick_center.y > viewport_size.y * 0.6, "directional control should sit in the bottom-right corner")
	assert(light_center.x < viewport_size.x * 0.3 and light_center.y > viewport_size.y * 0.6, "command buttons should sit in the bottom-left corner")

	var direction_touch := InputEventScreenTouch.new()
	direction_touch.index = 1
	direction_touch.position = joystick_center
	direction_touch.pressed = true
	overlay._input(direction_touch)
	var movement_drag := InputEventScreenDrag.new()
	movement_drag.index = 1
	movement_drag.position = joystick_center + Vector2(38.0, -34.0)
	overlay._input(movement_drag)
	assert(Input.is_action_pressed("move_right") and Input.is_action_pressed("move_up"), "right-side virtual stick should emit simultaneous diagonal movement actions")

	var light_touch := InputEventScreenTouch.new()
	light_touch.index = 2
	light_touch.position = light_center
	light_touch.pressed = true
	overlay._input(light_touch)
	var special_touch := InputEventScreenTouch.new()
	special_touch.index = 3
	special_touch.position = overlay._button_center("special")
	special_touch.pressed = true
	overlay._input(special_touch)
	await process_frame
	var light_command_seen := false
	for tick in arena.command_log:
		for command in tick.commands:
			if str(command.action) == "light":
				light_command_seen = true
	assert(light_command_seen, "touch actions should reach the arena command input path as well as its state queries")
	assert(Input.is_action_pressed("light") and Input.is_action_pressed("special"), "left-side command buttons should support simultaneous fingers")
	var release_light := InputEventScreenTouch.new()
	release_light.index = 2
	release_light.position = light_center
	release_light.pressed = false
	overlay._input(release_light)
	assert(not Input.is_action_pressed("light") and Input.is_action_pressed("special"), "releasing one command should keep the other active")
	var release_direction := InputEventScreenTouch.new()
	release_direction.index = 1
	release_direction.position = joystick_center
	release_direction.pressed = false
	overlay._input(release_direction)
	var release_special := InputEventScreenTouch.new()
	release_special.index = 3
	release_special.position = overlay._button_center("special")
	release_special.pressed = false
	overlay._input(release_special)
	for action in ["move_left", "move_right", "move_up", "move_down", "light", "special"]:
		assert(not Input.is_action_pressed(action), "virtual touch release should clear %s" % action)
	assert(overlay._haptic_pulse_count == 3, "one small haptic feedback pulse should be queued for each touch start")

	root.remove_child(arena)
	arena.free()
	var menu = load("res://scenes/main_menu.tscn").instantiate()
	root.add_child(menu)
	current_scene = menu
	await process_frame
	controls._refresh_visibility()
	assert(not overlay.visible, "virtual gameplay controls should remain hidden on menus")
	controls.force_enabled_for_test = false
	print("PASS: Android directional/right, command/left, multi-touch, release, menu filtering and haptic trigger routing")
	root.remove_child(menu)
	menu.free()
	quit(0)
