extends Node

var selected_creature_id := "ember_fox"
var pending_arena_entry_mode := ""
var pending_multiplayer_entry := ""
var pending_network_arena_url := ""


func _ready() -> void:
	_enforce_android_landscape()


func _notification(what: int) -> void:
	# Android can recreate its surface when an app returns from the background.
	# Reassert the landscape lock after that lifecycle transition as well as at boot.
	if what == NOTIFICATION_APPLICATION_RESUMED:
		_enforce_android_landscape()


func _enforce_android_landscape() -> void:
	if OS.has_feature("android"):
		DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)
