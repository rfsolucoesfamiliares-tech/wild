extends SceneTree


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var game = load("res://scenes/minigames/aerial_circuit.tscn").instantiate()
	game.profile_path = "user://aerial_circuit_smoke_profile.json"
	game.inventory_path = "user://aerial_circuit_smoke_inventory.json"
	game.record_path = "user://aerial_circuit_smoke_records.json"
	root.get_node("GameState").selected_creature_id = "amber_beetle"
	root.add_child(game)
	await process_frame
	assert(game.player_sprite.texture.resource_path.ends_with("amber-beetle-flight-strip-v1.png"), "selected flying animal should use its species flight cycle")
	assert(game.player_sprite.hframes == 4 and game.player_sprite.vframes == 1, "flight sprites should expose four animation poses")
	assert(game.AERIAL_BACKGROUND.get_image().get_size() == Vector2i(640, 360), "aerial course should use the authored detailed sky texture")
	for species_id in game.FLIGHT_STRIPS:
		game._set_flight_texture(game.player_sprite, species_id)
		var species_image: Image = game.player_sprite.texture.get_image()
		var hashes: Array[String] = []
		for frame_index in range(4):
			var frame_image: Image = species_image.get_region(Rect2i(frame_index * 543, 0, 543, 724))
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(frame_image.get_data())
			hashes.append(digest.finish().hex_encode())
		assert(hashes.size() == 4 and hashes[0] != hashes[1] and hashes[1] != hashes[2] and hashes[2] != hashes[3] and hashes[3] != hashes[0], "%s flight poses should all be visually distinct" % species_id)
	var visual_distance: float = game.player_distance
	var visual_elapsed: float = game.elapsed
	for frame_index in range(4):
		assert(game._flight_frame(float(frame_index) * game.FLIGHT_FRAME_SECONDS, 0, true) == frame_index, "flight frame timer should select all four poses")
	assert(game.player_distance == visual_distance and game.elapsed == visual_elapsed, "flight frame selection must not alter deterministic race simulation")
	assert(game.flight_multiplier > 1.0 and game.wing_efficiency < 1.0, "amber beetle should have a natural flight and wing-energy advantage")
	var daily_course: Array = game.track_items.duplicate(true)
	game._build_course()
	assert(game.track_items == daily_course, "daily aerial course generation should be deterministic")
	assert(game.track_items[0].kind == "ring" and game.track_items[1].kind == "thermal" and game.track_items[2].kind == "cloud", "course should guarantee rings, thermals and clouds")
	assert(game.RIVAL_SPEEDS[0] < game.RIVAL_SPEEDS[2], "difficulty should adjust rival speed")
	game.difficulty = 0
	game._build_course()
	game.start_circuit()
	game.step_circuit(1.0, 0, true, false)
	assert(game.player_distance > 220.0 and game.wing_energy < 100.0, "flapping should gain ground while consuming wing energy")
	var ring: Dictionary = game.track_items[0]
	game.altitude = int(ring.altitude)
	game.player_distance = float(ring.distance) - 1.0
	game._resolve_course(game.player_distance, float(ring.distance) + 1.0)
	assert(game.score >= 150 and game.collected.has(0), "matching a sky ring should award points")
	var thermal: Dictionary = game.track_items[1]
	game.altitude = int(thermal.altitude)
	game.player_distance = float(thermal.distance) - 1.0
	game.wing_energy = 20.0
	game._resolve_course(game.player_distance, float(thermal.distance) + 1.0)
	assert(game.wing_energy > 20.0 and game.altitude >= int(thermal.altitude), "thermal air should restore energy and lift the animal")
	var cloud: Dictionary = game.track_items[2]
	game.altitude = int(cloud.altitude)
	game.player_distance = float(cloud.distance) - 1.0
	var old_collisions: int = game.collisions
	game._resolve_course(game.player_distance, float(cloud.distance) + 1.0)
	assert(game.collisions == old_collisions + 1 and game.wing_energy < 55.0, "an unavoided cloud should slow the flyer and cost energy")
	game.wing_energy = 100.0
	game.tuck_cooldown = 0.0
	game._try_tuck()
	assert(game.tuck_timer > 0.0 and game.wing_energy == 92.0, "tucking should spend wing energy and open a brief dodge window")
	game.player_distance = game.FINISH_DISTANCE - 5.0
	game.rival_distance = game.FINISH_DISTANCE - 20.0
	game.collected.clear()
	game.step_circuit(0.1)
	assert(game.finished and game.won and game._best_time() > 0.0, "finishing ahead should win and save a record")
	var balance: int = game.inventory.balance()
	var xp: int = game.profile_store.get_progress("amber_beetle").xp_total
	game._finish_circuit()
	assert(game.inventory.balance() == balance and game.profile_store.get_progress("amber_beetle").xp_total == xp, "daily rewards should be idempotent")
	game._reset_circuit()
	assert(not game.started and game.altitude == 1 and game.wing_energy == 100.0, "R should reset course state for replay")
	game.start_circuit()
	game.player_distance = 120.0
	game.rival_distance = game.FINISH_DISTANCE - 10.0
	game.step_circuit(0.1)
	assert(game.finished and not game.won, "the animal rival should be able to win")
	print("aerial_circuit_smoke: PASS (animal, daily course, anatomy advantage, altitude, flapping, wing energy, rings, thermals, clouds, tuck dodge, rival, win/loss, record, idempotent rewards and replay)")
	game.queue_free()
	await process_frame
	for suffix in ["profile.json", "profile.json.tmp", "inventory.json", "inventory.json.tmp", "records.json"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://aerial_circuit_smoke_%s" % suffix))
	root.get_node("GameState").selected_creature_id = "ember_fox"
	var ground_animal = load("res://scenes/minigames/aerial_circuit.tscn").instantiate()
	ground_animal.profile_path = "user://aerial_circuit_smoke_ground_profile.json"
	ground_animal.inventory_path = "user://aerial_circuit_smoke_ground_inventory.json"
	ground_animal.record_path = "user://aerial_circuit_smoke_ground_records.json"
	root.add_child(ground_animal)
	await process_frame
	assert(ground_animal.flight_multiplier == 1.0 and ground_animal.wing_efficiency == 1.0, "other species should use common gliding parameters")
	ground_animal.queue_free()
	await process_frame
	for suffix in ["ground_profile.json", "ground_profile.json.tmp", "ground_inventory.json", "ground_inventory.json.tmp", "ground_records.json"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://aerial_circuit_smoke_%s" % suffix))
	ground_animal = null
	game = null
	quit(0)
