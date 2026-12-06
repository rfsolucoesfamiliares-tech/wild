extends Control

const JOYSTICK_RADIUS := 52.0
const JOYSTICK_DEADZONE := 0.24
const BUTTON_RADIUS := 26.0
const BUTTON_TOUCH_RADIUS := 33.0
const PAUSE_BUTTON_SIZE := Vector2(48.0, 44.0)
const PAUSE_PANEL_SIZE := Vector2(420.0, 208.0)
const BUTTONS := [
	{"action":"light", "label":"HIT", "color":Color("#e8b36f")},
	{"action":"heavy", "label":"HEAVY", "color":Color("#d9805d")},
	{"action":"special", "label":"BURST", "color":Color("#9c94d5")},
	{"action":"dash", "label":"DODGE", "color":Color("#86b7c2")},
	{"action":"jump", "label":"JUMP", "color":Color("#a6c98a")},
	{"action":"guard", "label":"GUARD", "color":Color("#d2c47e")},
]
const MENU_SCENES := ["AnimaWildsMainMenu", "WildgamesHub", "WildCompanyCollection", "NetworkCoopLab"]
const MOVEMENT_ACTIONS := ["move_left", "move_right", "move_up", "move_down"]

var _touch_roles: Dictionary = {}
var _action_counts: Dictionary = {}
var _active_move_actions: Dictionary = {}
var _joystick_finger := -1
var _joystick_vector := Vector2.ZERO
var _haptic_pulse_count := 0
var _pause_panel_open := false
var _pause_settings_open := false


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	process_mode = Node.PROCESS_MODE_ALWAYS
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_viewport().size_changed.connect(_on_viewport_size_changed)
	queue_redraw()


func _process(_delta: float) -> void:
	if _pause_settings_open and not _audio_settings_visible():
		_pause_settings_open = false
		queue_redraw()


func _on_viewport_size_changed() -> void:
	queue_redraw()
	if _joystick_finger >= 0:
		_update_joystick(_joystick_finger, Vector2.ZERO, true)


func _input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		if _pause_supported():
			if _pause_settings_open:
				_close_pause_settings()
				get_viewport().set_input_as_handled()
			elif _pause_panel_open:
				resume_game()
			else:
				pause_game()
			get_viewport().set_input_as_handled()
		return
	if event is InputEventScreenTouch:
		if event.pressed:
			_begin_touch(event.index, event.position)
		else:
			_end_touch(event.index)
	elif event is InputEventScreenDrag:
		if str(_touch_roles.get(event.index, {}).get("kind", "")) == "joystick":
			_update_joystick(event.index, event.position)
		elif _touch_roles.has(event.index):
			get_viewport().set_input_as_handled()


func _begin_touch(index: int, position: Vector2) -> void:
	if _touch_roles.has(index):
		return
	if _pause_settings_open:
		return
	if _pause_panel_open:
		var buttons := _pause_panel_buttons()
		if buttons.resume.has_point(position):
			_touch_roles[index] = {"kind":"pause_resume"}
			_trigger_haptic()
			resume_game()
			get_viewport().set_input_as_handled()
			return
		if buttons.menu.has_point(position):
			_touch_roles[index] = {"kind":"pause_menu"}
			_trigger_haptic()
			return_to_menu()
			get_viewport().set_input_as_handled()
			return
		if buttons.settings.has_point(position):
			_touch_roles[index] = {"kind":"pause_settings"}
			_open_pause_settings()
			_trigger_haptic()
			get_viewport().set_input_as_handled()
			return
		get_viewport().set_input_as_handled()
		return
	var safe_bounds := _safe_bounds()
	if _pause_supported() and _pause_button_rect().has_point(position):
		pause_game()
		_touch_roles[index] = {"kind":"pause"}
		_trigger_haptic()
		get_viewport().set_input_as_handled()
		return
	if position.x >= safe_bounds.position.x + safe_bounds.size.x * 0.55 and position.y >= safe_bounds.position.y + safe_bounds.size.y * 0.38 and _joystick_finger < 0:
		_joystick_finger = index
		_touch_roles[index] = {"kind":"joystick"}
		_update_joystick(index, position)
		_trigger_haptic()
		get_viewport().set_input_as_handled()
		return
	if position.x <= safe_bounds.position.x + safe_bounds.size.x * 0.5 and position.y >= safe_bounds.position.y + safe_bounds.size.y * 0.38:
		var target := _button_at(position)
		if not target.is_empty():
			var action := str(target.action)
			_touch_roles[index] = {"kind":"button", "action":action}
			_set_virtual_action(action, true)
			_trigger_haptic()
			queue_redraw()
			get_viewport().set_input_as_handled()


func _end_touch(index: int) -> void:
	if not _touch_roles.has(index):
		return
	var role: Dictionary = _touch_roles[index]
	_touch_roles.erase(index)
	if str(role.kind) == "joystick":
		_joystick_finger = -1
		_joystick_vector = Vector2.ZERO
		_update_movement_actions(Vector2.ZERO)
	elif str(role.kind) == "button":
		_set_virtual_action(str(role.action), false)
	queue_redraw()
	get_viewport().set_input_as_handled()


func _button_at(position: Vector2) -> Dictionary:
	for button in BUTTONS:
		if position.distance_to(_button_center(str(button.action))) <= BUTTON_TOUCH_RADIUS:
			return button
	return {}


func _update_joystick(index: int, position: Vector2, recenter := false) -> void:
	if index != _joystick_finger:
		return
	var center := _joystick_center()
	var displacement := Vector2.ZERO if recenter else position - center
	_joystick_vector = displacement.limit_length(JOYSTICK_RADIUS) / JOYSTICK_RADIUS
	_update_movement_actions(_joystick_vector)
	queue_redraw()
	get_viewport().set_input_as_handled()


func _update_movement_actions(vector: Vector2) -> void:
	var requested := {
		"move_left": vector.x < -JOYSTICK_DEADZONE,
		"move_right": vector.x > JOYSTICK_DEADZONE,
		"move_up": vector.y < -JOYSTICK_DEADZONE,
		"move_down": vector.y > JOYSTICK_DEADZONE,
	}
	for action in MOVEMENT_ACTIONS:
		var is_pressed := bool(requested[action])
		if is_pressed == bool(_active_move_actions.get(action, false)):
			continue
		_active_move_actions[action] = is_pressed
		_set_virtual_action(action, is_pressed)


func _set_virtual_action(action: String, pressed: bool) -> void:
	var count := int(_action_counts.get(action, 0))
	if pressed:
		_action_counts[action] = count + 1
		if count > 0:
			return
	else:
		if count <= 0:
			return
		count -= 1
		if count > 0:
			_action_counts[action] = count
			return
		_action_counts.erase(action)
	if pressed:
		Input.action_press(action, 1.0)
	else:
		Input.action_release(action)
	var key_event := _key_event_for_action(action, pressed)
	Input.parse_input_event(key_event if key_event != null else _action_event(action, pressed))


func _key_event_for_action(action: String, pressed: bool) -> InputEventKey:
	for event in InputMap.action_get_events(action):
		if event is InputEventKey:
			var key_event := event.duplicate() as InputEventKey
			if key_event.keycode == KEY_NONE:
				key_event.keycode = key_event.physical_keycode
			if key_event.physical_keycode == KEY_NONE:
				key_event.physical_keycode = key_event.keycode
			key_event.pressed = pressed
			key_event.echo = false
			key_event.device = -1
			return key_event
	return null


func _action_event(action: String, pressed: bool) -> InputEventAction:
	var action_event := InputEventAction.new()
	action_event.action = action
	action_event.pressed = pressed
	action_event.strength = 1.0 if pressed else 0.0
	return action_event


func release_all_inputs() -> void:
	for action in _action_counts.keys():
		_set_virtual_action(str(action), false)
	_action_counts.clear()
	_active_move_actions.clear()
	_touch_roles.clear()
	_joystick_finger = -1
	_joystick_vector = Vector2.ZERO
	queue_redraw()


func get_virtual_movement_vector() -> Vector2:
	return _joystick_vector


func _pause_supported() -> bool:
	var scene := get_tree().current_scene
	if scene == null or not visible:
		return false
	var scene_name := str(scene.name)
	return not scene_name.begins_with("Network") and not MENU_SCENES.has(scene_name)


func pause_game() -> void:
	if _pause_panel_open or not _pause_supported():
		return
	release_all_inputs()
	_pause_panel_open = true
	get_tree().paused = true
	queue_redraw()


func resume_game() -> void:
	if not _pause_panel_open:
		return
	_pause_panel_open = false
	_close_pause_settings()
	get_tree().paused = false
	queue_redraw()


func return_to_menu() -> void:
	if not _pause_panel_open:
		return
	_pause_panel_open = false
	_close_pause_settings()
	get_tree().paused = false
	release_all_inputs()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _pause_button_rect() -> Rect2:
	var safe := _safe_bounds()
	return Rect2(Vector2(safe.end.x - PAUSE_BUTTON_SIZE.x - 18.0, safe.position.y + 18.0), PAUSE_BUTTON_SIZE)


func _pause_panel_buttons() -> Dictionary:
	var safe := _safe_bounds()
	var size := Vector2(minf(PAUSE_PANEL_SIZE.x, safe.size.x - 32.0), minf(PAUSE_PANEL_SIZE.y, safe.size.y - 32.0))
	var panel := Rect2(safe.position + (safe.size - size) * 0.5, size)
	var margin := 18.0
	var gap := 8.0
	var button_height := 52.0
	var button_width := (size.x - margin * 2.0 - gap * 2.0) / 3.0
	var y := panel.end.y - margin - button_height
	return {
		"panel":panel,
		"resume":Rect2(Vector2(panel.position.x + margin, y), Vector2(button_width, button_height)),
		"settings":Rect2(Vector2(panel.position.x + margin + button_width + gap, y), Vector2(button_width, button_height)),
		"menu":Rect2(Vector2(panel.position.x + margin + (button_width + gap) * 2.0, y), Vector2(button_width, button_height)),
	}


func _audio_settings_visible() -> bool:
	var settings := get_node_or_null("/root/AudioSettings")
	return settings != null and settings.is_panel_visible()


func _open_pause_settings() -> void:
	var settings := get_node_or_null("/root/AudioSettings")
	if settings == null:
		return
	settings.toggle_panel()
	_pause_settings_open = settings.is_panel_visible()
	queue_redraw()


func _close_pause_settings() -> void:
	if not _audio_settings_visible():
		_pause_settings_open = false
		return
	get_node("/root/AudioSettings").toggle_panel()
	_pause_settings_open = false
	queue_redraw()


func _draw_pause_panel() -> void:
	var buttons := _pause_panel_buttons()
	var panel: Rect2 = buttons.panel
	draw_rect(Rect2(Vector2.ZERO, get_viewport_rect().size), Color(0.015, 0.025, 0.025, 0.7), true)
	draw_rect(panel, Color("#152b29"), true)
	draw_rect(panel, Color("#c2d3a2"), false, 2.0)
	var font := ThemeDB.fallback_font
	if font == null:
		return
	var title := "PAUSED"
	var title_size := font.get_string_size(title, HORIZONTAL_ALIGNMENT_LEFT, -1, 24)
	draw_string(font, Vector2(panel.get_center().x - title_size.x * 0.5, panel.position.y + 54.0), title, HORIZONTAL_ALIGNMENT_LEFT, -1.0, 24, Color("#f1ecd9"))
	_draw_pause_button(buttons.resume, "RESUME", Color("#668f62"))
	_draw_pause_button(buttons.settings, "SOUND", Color("#496a70"))
	_draw_pause_button(buttons.menu, "RETURN TO\nMENU", Color("#76534a"))


func _draw_pause_button(rect: Rect2, label: String, color: Color) -> void:
	draw_rect(rect, color, true)
	draw_rect(rect, Color("#f1ecd9"), false, 2.0)
	var font := ThemeDB.fallback_font
	if font == null:
		return
	var lines := label.split("\n")
	var font_size := 12
	var line_height := float(font_size + 2)
	var first_baseline := rect.get_center().y - (line_height * (lines.size() - 1.0) * 0.5) + 4.0
	for index in lines.size():
		var line: String = lines[index]
		var size := font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size)
		draw_string(font, Vector2(rect.get_center().x - size.x * 0.5, first_baseline + line_height * index), line, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size, Color("#fff8e8"))


func _trigger_haptic() -> void:
	_haptic_pulse_count += 1
	if OS.has_feature("android"):
		Input.vibrate_handheld(14, 0.18)


func _safe_bounds() -> Rect2:
	var viewport_size := get_viewport_rect().size
	var screen_size := Vector2(DisplayServer.screen_get_size())
	if screen_size.x <= 0.0 or screen_size.y <= 0.0:
		return Rect2(Vector2.ZERO, viewport_size)
	var safe := DisplayServer.get_display_safe_area()
	var scale := viewport_size / screen_size
	var position := Vector2(safe.position) * scale
	var size := Vector2(safe.size) * scale
	if size.x <= 0.0 or size.y <= 0.0:
		return Rect2(Vector2.ZERO, viewport_size)
	return Rect2(position, size)


func _joystick_center() -> Vector2:
	var safe := _safe_bounds()
	return Vector2(safe.end.x - 24.0 - JOYSTICK_RADIUS, safe.end.y - 24.0 - JOYSTICK_RADIUS)


func _button_center(action: String) -> Vector2:
	var index := 0
	for button in BUTTONS:
		if str(button.action) == action:
			break
		index += 1
	var column := index % 2
	var row := index / 2
	var safe := _safe_bounds()
	var left := safe.position.x + 24.0 + BUTTON_RADIUS
	var bottom := safe.end.y - 24.0 - BUTTON_RADIUS
	return Vector2(left + float(column) * 58.0, bottom - float(row) * 58.0)


func _draw() -> void:
	if not visible:
		return
	if _pause_panel_open and not _pause_settings_open:
		_draw_pause_panel()
		return
	var base := _joystick_center()
	draw_circle(base, JOYSTICK_RADIUS + 6.0, Color(0.015, 0.035, 0.035, 0.42))
	draw_circle(base, JOYSTICK_RADIUS, Color(0.12, 0.23, 0.19, 0.66))
	draw_arc(base, JOYSTICK_RADIUS, 0.0, TAU, 40, Color("#bdd39d"), 2.0, true)
	var knob := base + _joystick_vector * (JOYSTICK_RADIUS - 14.0)
	draw_circle(knob, 24.0, Color(0.39, 0.58, 0.41, 0.9))
	draw_arc(knob, 24.0, 0.0, TAU, 32, Color("#e8ebd5"), 2.0, true)
	var font := ThemeDB.fallback_font
	if font != null:
		draw_string(font, Vector2(base.x - 17.0, base.y + JOYSTICK_RADIUS + 15.0), "MOVE", HORIZONTAL_ALIGNMENT_CENTER, 35.0, 10, Color("#e8ebd5"))
	for button in BUTTONS:
		var action := str(button.action)
		var center := _button_center(action)
		var is_pressed := int(_action_counts.get(action, 0)) > 0
		var tint: Color = button.color
		draw_circle(center, BUTTON_RADIUS + 3.0, Color(0.015, 0.035, 0.035, 0.42))
		draw_circle(center, BUTTON_RADIUS, tint if is_pressed else tint.darkened(0.45).lerp(Color(0.08, 0.13, 0.11, 1.0), 0.3))
		draw_arc(center, BUTTON_RADIUS, 0.0, TAU, 32, Color("#f2eddc", 0.92), 2.0, true)
		if font != null:
			var label := str(button.label)
			var label_width := font.get_string_size(label, HORIZONTAL_ALIGNMENT_LEFT, -1, 9).x
			draw_string(font, center + Vector2(-label_width * 0.5, 4.0), label, HORIZONTAL_ALIGNMENT_LEFT, -1.0, 9, Color("#f8f1dc"))
	if _pause_supported():
		var pause_rect := _pause_button_rect()
		draw_rect(pause_rect, Color(0.015, 0.035, 0.035, 0.6), true)
		draw_rect(pause_rect, Color("#f2eddc", 0.92), false, 2.0)
		draw_rect(Rect2(pause_rect.position + Vector2(16.0, 12.0), Vector2(5.0, 20.0)), Color("#f2eddc"), true)
		draw_rect(Rect2(pause_rect.position + Vector2(27.0, 12.0), Vector2(5.0, 20.0)), Color("#f2eddc"), true)
