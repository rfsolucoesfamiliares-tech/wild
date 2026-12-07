extends Node

var selected_creature_id := "ember_fox"
var pending_arena_entry_mode := ""
var pending_multiplayer_entry := ""
var pending_network_arena_url := ""


func _ready() -> void:
	if OS.has_feature("android"):
		DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)
