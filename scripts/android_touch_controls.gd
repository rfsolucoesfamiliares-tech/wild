extends CanvasLayer

const TouchOverlayScript := preload("res://scripts/android_touch_overlay.gd")
const MENU_SCENES := ["AnimaWildsMainMenu", "WildgamesHub", "WildCompanyCollection", "NetworkCoopLab"]

var force_enabled_for_test := false
var touch_overlay: Control


func _ready() -> void:
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS
	touch_overlay = Control.new()
	touch_overlay.name = "TouchOverlay"
	touch_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	touch_overlay.set_script(TouchOverlayScript)
	add_child(touch_overlay)
	get_tree().scene_changed.connect(_on_scene_changed)
	_refresh_visibility()


func _on_scene_changed() -> void:
	_refresh_visibility()


func _refresh_visibility() -> void:
	if touch_overlay == null:
		return
	var scene := get_tree().current_scene
	var supports_touch := scene != null and not MENU_SCENES.has(str(scene.name))
	touch_overlay.visible = supports_touch and (OS.has_feature("android") or force_enabled_for_test)
	if not touch_overlay.visible:
		if get_tree().paused:
			get_tree().paused = false
		touch_overlay.release_all_inputs()
	touch_overlay.queue_redraw()


func get_virtual_movement_vector() -> Vector2:
	if touch_overlay == null or not touch_overlay.visible:
		return Vector2.ZERO
	return touch_overlay.get_virtual_movement_vector()
