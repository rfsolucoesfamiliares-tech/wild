extends SceneTree

const SPECIES := ["ember_fox", "moss_badger", "river_otter", "amber_beetle"]
const FRAME_WIDTH := 543
const FRAME_HEIGHT := 724


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	for species_id in SPECIES:
		var strip_version := "v3" if species_id == "moss_badger" else ("v2" if species_id in ["ember_fox", "river_otter", "amber_beetle"] else "v1")
		var resource_path := "res://assets/art/animation_sources/%s-swim-strip-%s.png" % [species_id.replace("_", "-"), strip_version]
		var texture: Texture2D = load(resource_path)
		assert(texture != null and texture.get_size() == Vector2(4.0 * FRAME_WIDTH, FRAME_HEIGHT), "%s must have a 4x1 swim strip" % species_id)
		var image := texture.get_image()
		assert(image.get_format() == Image.FORMAT_RGBA8, "%s swim strip must retain transparent RGBA" % species_id)
		for frame_index in range(4):
			var frame_origin_x := frame_index * FRAME_WIDTH
			assert(image.get_pixel(frame_origin_x, 0).a == 0.0, "%s frame %d needs a transparent corner" % [species_id, frame_index])
		var frame_hashes: Dictionary = {}
		for frame_index in range(4):
			var frame := image.get_region(Rect2i(frame_index * FRAME_WIDTH, 0, FRAME_WIDTH, FRAME_HEIGHT))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame.get_data())
			frame_hashes[digest.finish().hex_encode()] = true
		assert(frame_hashes.size() == 4, "%s must use four genuinely different swim drawings" % species_id)
		if species_id == "river_otter":
			var silhouettes: Array[PackedByteArray] = []
			for frame_index in range(4):
				var silhouette := PackedByteArray()
				for y in range(FRAME_HEIGHT):
					for x in range(FRAME_WIDTH):
						silhouette.append(1 if image.get_pixel(frame_index * FRAME_WIDTH + x, y).a > 0.38 else 0)
				silhouettes.append(silhouette)
			for frame_index in range(4):
				var changed := 0
				var next_index := (frame_index + 1) % 4
				for pixel_index in range(FRAME_WIDTH * FRAME_HEIGHT):
					if silhouettes[frame_index][pixel_index] != silhouettes[next_index][pixel_index]:
						changed += 1
				assert(float(changed) / float(FRAME_WIDTH * FRAME_HEIGHT) >= 0.025, "River Otter adjacent swim frames need substantial anatomical silhouette changes")

		root.get_node("GameState").selected_creature_id = species_id
		var game = load("res://scenes/minigames/aquatic_race.tscn").instantiate()
		game.profile_path = "user://aquatic_swim_smoke_%s_profile.json" % species_id
		game.inventory_path = "user://aquatic_swim_smoke_%s_inventory.json" % species_id
		game.record_path = "user://aquatic_swim_smoke_%s_records.json" % species_id
		root.add_child(game)
		await process_frame
		game.set_process(false)
		assert(game.player_sprite.texture.resource_path == resource_path and game.player_sprite.hframes == 4, "%s player must use its species-specific swim strip" % species_id)
		assert(game.rival_sprite.texture.resource_path.ends_with("river-otter-swim-strip-v2.png") and game.rival_sprite.hframes == 4, "the rival must use the updated river otter swim frames")
		assert(is_equal_approx(game.player_sprite.scale.x, 0.105 * 1.85 * game.AQUATIC_SWIM_VISUAL_SCALE_MULTIPLIER), "%s player swim art must use the Android phone-scale multiplier" % species_id)
		assert(is_equal_approx(game.rival_sprite.scale.x, 0.09 * 1.85 * game.AQUATIC_SWIM_VISUAL_SCALE_MULTIPLIER), "the river-otter rival swim art must use the Android phone-scale multiplier")
		game.race_started = true
		game._update_hud()
		for frame_index in range(4):
			game.elapsed = float(frame_index) * game.SWIM_FRAME_SECONDS
			var before := [game.player_distance, game.rival_distance, game.oxygen, game.score, game.collisions]
			game.queue_redraw()
			await process_frame
			assert(game.player_sprite.frame == frame_index, "%s must select swim frame %d" % [species_id, frame_index])
			assert(game.rival_sprite.frame == posmod(frame_index + 2, 4), "the rival swim cycle should be visibly phase-offset")
			assert(absf(game.player_sprite.position.x - game.rival_sprite.position.x) >= 145.0, "swimmers should stay in separate depth lanes")
			assert([game.player_distance, game.rival_distance, game.oxygen, game.score, game.collisions] == before, "frame selection must not alter aquatic race simulation values")
		game.queue_free()
		await process_frame
		for suffix in ["profile.json", "profile.json.tmp", "inventory.json", "inventory.json.tmp", "records.json"]:
			DirAccess.remove_absolute(ProjectSettings.globalize_path("user://aquatic_swim_smoke_%s_%s" % [species_id, suffix]))
		game = null

	root.get_node("GameState").selected_creature_id = "ember_fox"
	print("aquatic_race_swim_animation_smoke: PASS (four anatomy-specific 4-frame swim cycles, player/rival frame selection and simulation isolation)")
	quit(0)
