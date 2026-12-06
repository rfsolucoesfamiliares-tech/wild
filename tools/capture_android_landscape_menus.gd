extends SceneTree

const CAPTURES := {
	"main-menu": "res://scenes/main_menu.tscn",
	"minigames": "res://scenes/minigames_hub.tscn",
	"collection": "res://scenes/creature_collection.tscn",
}


func _initialize() -> void:
	_capture_all.call_deferred()


func _capture_all() -> void:
	root.size = Vector2i(800, 360)
	for capture_name in CAPTURES:
		var scene = load(str(CAPTURES[capture_name])).instantiate()
		root.add_child(scene)
		await process_frame
		await process_frame
		var screenshot := root.get_texture().get_image()
		assert(screenshot.get_width() == 800 and screenshot.get_height() == 360, "Android landscape capture must use 800x360: %s" % capture_name)
		var output_path := ProjectSettings.globalize_path("res://.agent/evidence/android-%s-800x360.png" % capture_name)
		assert(screenshot.save_png(output_path) == OK, "failed to save Android menu capture: %s" % output_path)
		root.remove_child(scene)
		scene.free()
	var controls: CanvasLayer = root.get_node("AndroidTouchControls")
	controls.force_enabled_for_test = true
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	current_scene = arena
	await process_frame
	controls._refresh_visibility()
	await process_frame
	var arena_capture := root.get_texture().get_image()
	var arena_output := ProjectSettings.globalize_path("res://.agent/evidence/android-arena-controls-800x360.png")
	assert(arena_capture.save_png(arena_output) == OK, "failed to save Android arena controls capture")
	root.remove_child(arena)
	arena.free()
	controls.force_enabled_for_test = false
	print("PASS: captured landscape menu, minigames, collection and right-hand directional/left-hand action controls at 800x360")
	quit(0)
