extends Control

const JOYSTICK_RADIUS := 52.0
const JOYSTICK_DEADZONE := 0.24
const BUTTON_RADIUS := 26.0
const BUTTON_TOUCH_RADIUS := 33.0
const BUTTONS := [
	{"action":"light", "label":"HIT", "color":Color("#e8b36f")},
	{"action":"heavy", "label":"HEAVY", "color":Color("#d9805d")},
	{"action":"special", "label":"BURST", "color":Color("#9c94d5")},
	{"action":"dash", "label":"DODGE", "color":Color("#86b7c2")},
	{"action":"jump", "label":"JUMP", "color":Color("#a6c98a")},
	{"action":"guard", "label":"GUARD", "color":Color("#d2c47e")},
]
const MOVEMENT_ACTIONS := ["move_left", "move_right", "move_up", "move_down"]

var _touch_roles: Dictionary = {}
var _action_counts: Dictionary = {}
var _active_move_actions: Dictionary = {}
var _joystick_finger := -1
var _joystick_vector := Vector2.ZERO
var _haptic_pulse_count := 0


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	get_viewport().size_changed.connect(_on_viewport_size_changed)
	queue_redraw()


func _on_viewport_size_changed() -> void:
	queue_redraw()
	if _joystick_finger >= 0:
		_update_joystick(_joystick_finger, Vector2.ZERO, true)


func _input(event: InputEvent) -> void:
	if not visible:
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
	var safe_bounds := _safe_bounds()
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
	else:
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
