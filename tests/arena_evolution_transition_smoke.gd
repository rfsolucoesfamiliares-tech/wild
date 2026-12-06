extends SceneTree

const ProfileStore = preload("res://scripts/profile_store.gd")
const FORMS := [
	{"index":0,"evolution":"ember_fox_evolved","strip":"cindercrest-evolution-transition-strip-v2.png"},
	{"index":1,"evolution":"moss_badger_evolved","strip":"bramblefort-evolution-transition-strip-v2.png"},
	{"index":2,"evolution":"river_otter_evolved","strip":"tidecrest-evolution-transition-strip-v2.png"},
	{"index":3,"evolution":"amber_beetle_evolved","strip":"auricrystal-evolution-transition-strip-v2.png"},
]

func _initialize() -> void:
	_run.call_deferred()

func _run() -> void:
	var arena = load("res://scenes/arena.tscn").instantiate()
	root.add_child(arena)
	await process_frame
	arena.set_process(false)
	arena.set_physics_process(false)
	var adapter: Node = arena.get_node("AttackAnimationVisuals")
	adapter.set_process(false)
	arena.profile_store = ProfileStore.new("user://evolution-transition-smoke.json")
	for form in FORMS:
		arena.player_species_index = int(form.index)
		var fighter: Dictionary = arena._current_fighter()
		assert(str(fighter.get("evolution_id", "")) == form.evolution)
		arena.profile_store.grant_xp(str(fighter.id), 100000)
		arena.player_is_evolved = false
		arena._update_player_appearance()
		arena._toggle_evolution_form()
		assert(arena.player_is_evolved, "%s toggle should evolve" % form.evolution)
		var strip: Texture2D = load("res://assets/art/animation_sources/%s" % form.strip)
		var img := strip.get_image()
		assert(img.get_size() == Vector2i(2172, 724) and img.get_format() == Image.FORMAT_RGBA8)
		assert(img.get_pixel(0, 0).a == 0.0)
		var hashes: Array[String] = []
		for frame in range(4):
			var digest := HashingContext.new()
			digest.start(HashingContext.HASH_SHA256)
			digest.update(img.get_region(Rect2i(frame * 543, 0, 543, 724)).get_data())
			hashes.append(digest.finish().hex_encode())
		assert(hashes[0] != hashes[1] and hashes[1] != hashes[2] and hashes[2] != hashes[3], "%s transition poses need distinct drawn frames" % form.evolution)
		var core_heights: Array[int] = []
		for frame in range(4):
			var pose := img.get_region(Rect2i(frame * 543 + 136, 0, 271, 724))
			var core_bounds := pose.get_used_rect()
			assert(not core_bounds.size.y == 0, "%s frame %d lacks a central body core" % [form.evolution, frame])
			core_heights.append(core_bounds.size.y)
		var min_core: int = int(core_heights.min())
		var max_core: int = int(core_heights.max())
		assert(float(max_core - min_core) / max(1.0, float(core_heights.reduce(func(sum: int, value: int) -> int: return sum + value, 0)) / 4.0) <= 0.12, "%s central body scale varies too much across transition poses" % form.evolution)
		var base_texture: Texture2D = load("res://assets/art/animation_sources/%s-idle-strip.png" % str(fighter.id).replace("_", "-"))
		var phases := [{"delta":0.02,"source":true,"frame":0}]
		for frame in range(4):
			phases.append({"delta":0.14,"source":false,"frame":frame})
		for phase in phases:
			var before := str(arena._simulation_state_hash())
			adapter._process(float(phase.delta))
			if bool(phase.source):
				assert(arena.player_sprite.texture == base_texture, "%s transition must begin on the base creature" % form.evolution)
			else:
				assert(arena.player_sprite.texture == strip and arena.player_sprite.hframes == 4 and arena.player_sprite.frame == int(phase.frame), "%s evolution transition expected frame %d" % [form.evolution, phase.frame])
			assert(str(arena._simulation_state_hash()) == before, "%s visual transition must not mutate deterministic combat state" % form.evolution)
		adapter._process(0.2)
		assert(arena.player_sprite.texture == adapter.EVOLVED_IDLE_STRIPS[str(form.evolution)], "transition should return to evolved idle art")
		arena.player_attack_flash = 0.0
		arena._toggle_evolution_form()
		assert(not arena.player_is_evolved, "%s should return to base" % form.evolution)
		assert(adapter._evolution_transition_direction == -1, "%s reversion should play frames in reverse" % form.evolution)
		adapter._process(0.02)
		assert(arena.player_sprite.texture == adapter.EVOLVED_IDLE_STRIPS[str(form.evolution)], "%s reverse transition should begin on evolved art" % form.evolution)
		adapter._process(0.14)
		assert(arena.player_sprite.texture == strip and arena.player_sprite.frame == 3, "%s reversion should start at the final anatomy phase" % form.evolution)
		arena.player_attack_flash = 0.0
		adapter._process(0.52)
		print("arena_evolution_transition_smoke: %s PASS" % form.evolution)
	arena.queue_free()
	await process_frame
	quit(0)
