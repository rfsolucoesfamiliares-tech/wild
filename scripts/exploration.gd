extends Node2D

const ProfileStoreScript = preload("res://scripts/profile_store.gd")
const EquipmentInventoryScript = preload("res://scripts/equipment_inventory.gd")
const TILE_SIZE := 32.0
const EXPLORATION_RUN_FRAME_SECONDS := 0.12
const EXPLORATION_IDLE_FRAME_SECONDS := 0.42
const NPC_RUN_FRAME_SECONDS := 0.12
const NPC_IDLE_FRAME_SECONDS := 0.42
const FALLBACK_WORLD_SEED := 48317
const BACKGROUND_PATH := "res://assets/backgrounds/mosslight-grove-background.png"
const BACKGROUND_HALF_SIZE := Vector2(320.0, 180.0)
const ARENA_GATE := Vector2(232.0, -100.0)
const ROSTER_PATH := "res://content/arena_roster.json"
const MOSS_LIGHT_AMBIENCE_PATH := "res://assets/audio/ambience_mosslight.wav"
const NPC_IDLE_TEXTURE: Texture2D = preload("res://assets/art/animation_sources/moss-badger-idle-strip.png")
const NPC_RUN_TEXTURE: Texture2D = preload("res://assets/art/animation_sources/moss-badger-run-strip-v1.png")
const EVOLVED_IDLE_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-idle-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-idle-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-idle-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-idle-strip-v1.png"),
}
const EVOLVED_RUN_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-run-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-run-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-run-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-run-strip-v1.png"),
}
const EVOLVED_PHONE_SCALE_MULTIPLIERS: Dictionary = {
	"river_otter_evolved": 1.3,
	"amber_beetle_evolved": 1.3,
}

var roster: Array = []
var evolutions: Dictionary = {}
var player_index := 0
var player: Node2D
var player_sprite: Sprite2D
var player_idle_texture: Texture2D
var player_run_texture: Texture2D
var player_idle_hframes := 1
var player_run_elapsed := 0.0
var camera: Camera2D
var npc: Node2D
var npc_sprite: Sprite2D
var npc_animation_elapsed := 0.0
var npc_animation_state := "idle"
var npc_velocity := Vector2(36.0, 0.0)
var npc_wander_timer := 2.0
var ui: CanvasLayer
var hint_label: Label
var creature_label: Label
var grove_music: AudioStreamPlayer
var grove_ambience: AudioStreamPlayer
var profile_store
var equipment_inventory
var profile_path := "user://anima_wilds_profile.json"
var inventory_path := "user://anima_wilds_inventory.json"
var world_clock := 0.0
var world_seed := FALLBACK_WORLD_SEED
var shop_panel: PanelContainer
var shop_label: Label
var shop_open := false
var shop_selection := 0
var shop_message := ""
var exploration_notice := ""
var exploration_notice_timer := 0.0


func _ready() -> void:
	var audio_settings := get_node("/root/AudioSettings")
	audio_settings.stop_ambience_track()
	grove_ambience = audio_settings.play_ambience_track(MOSS_LIGHT_AMBIENCE_PATH, -19.0)
	profile_store = ProfileStoreScript.new(profile_path)
	equipment_inventory = EquipmentInventoryScript.new(inventory_path)
	var file := FileAccess.open(ROSTER_PATH, FileAccess.READ)
	var data: Dictionary = JSON.parse_string(file.get_as_text())
	roster = data.get("fighters", [])
	var game_state := get_node_or_null("/root/GameState")
	var world_session := get_node_or_null("/root/WorldSession")
	if world_session != null and bool(world_session.active):
		world_seed = int(world_session.world_seed)
	for evolution in data.get("evolutions", []):
		evolutions[evolution.id] = evolution
	for index in roster.size():
		if game_state != null and str(roster[index].id) == game_state.selected_creature_id:
			player_index = index
			break
	_create_background()
	_create_player()
	_create_npc()
	_create_hud()
	_create_grove_music()
	_update_creature()
	_update_shop_panel()
	queue_redraw()


func _exit_tree() -> void:
	var world_session := get_node_or_null("/root/WorldSession")
	if world_session != null and is_instance_valid(player):
		world_session.save_exploration_checkpoint(player.position)
	if is_instance_valid(grove_music):
		grove_music.stop()
		grove_music.stream = null
	get_node("/root/AudioSettings").stop_ambience_track()


func _create_background() -> void:
	var background := Sprite2D.new()
	background.name = "MosslightGroveBackground"
	background.texture = load(BACKGROUND_PATH)
	background.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	background.position = Vector2.ZERO
	background.z_index = -1
	add_child(background)


func _create_grove_music() -> void:
	grove_music = get_node("/root/AudioSettings").play_music_track("res://assets/audio/mosslight_theme.wav", -17.0)


func _create_player() -> void:
	player = Node2D.new()
	player.name = "ExplorerCreature"
	var world_session := get_node_or_null("/root/WorldSession")
	player.position = world_session.start_position() if world_session != null else Vector2(-150.0, 0.0)
	add_child(player)
	player_sprite = Sprite2D.new()
	player_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	player_sprite.scale = Vector2(0.19, 0.19)
	player_sprite.position.y = -14.0
	player.add_child(player_sprite)
	camera = Camera2D.new()
	camera.position = Vector2.ZERO
	camera.zoom = Vector2(1.0, 1.0)
	player.add_child(camera)
	camera.make_current()


func _create_npc() -> void:
	npc = Node2D.new()
	npc.name = "WanderingMossBadger"
	npc.position = Vector2(112.0, -90.0)
	add_child(npc)
	npc_sprite = Sprite2D.new()
	npc_sprite.texture = NPC_IDLE_TEXTURE
	npc_sprite.hframes = 4
	npc_sprite.vframes = 1
	npc_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	npc_sprite.scale = Vector2(0.2, 0.2)
	npc_sprite.position.y = -10.0
	npc.add_child(npc_sprite)


func _create_hud() -> void:
	ui = CanvasLayer.new()
	add_child(ui)
	var panel := PanelContainer.new()
	panel.name = "ExplorationHud"
	panel.position = Vector2(18.0, 15.0)
	var viewport_width := get_viewport_rect().size.x
	panel.size = Vector2(minf(540.0, maxf(420.0, viewport_width - 196.0)), 124.0)
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#12251fdf")
	style.border_color = Color("#87aa81")
	style.set_border_width_all(1)
	style.set_corner_radius_all(8)
	panel.add_theme_stylebox_override("panel", style)
	ui.add_child(panel)
	var stack := VBoxContainer.new()
	panel.add_child(stack)
	creature_label = Label.new()
	creature_label.add_theme_color_override("font_color", Color("#f0d69b"))
	creature_label.add_theme_font_size_override("font_size", 15)
	stack.add_child(creature_label)
	hint_label = Label.new()
	hint_label.text = "Move WASD  |  Creature Q  |  Arena Enter\nGround M  |  Swim U  |  Flight F  |  Obstacles O  |  Waves V\nFootball Y  |  Knockout K  |  Co-op J  |  Flags C\nHunt N  |  Aim P  |  Puzzle L"
	hint_label.add_theme_color_override("font_color", Color("#d7e5d2"))
	hint_label.add_theme_font_size_override("font_size", 12)
	hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	stack.add_child(hint_label)
	shop_panel = PanelContainer.new()
	shop_panel.name = "AnimalCharmShop"
	shop_panel.position = Vector2(18.0, 180.0)
	shop_panel.size = Vector2(385.0, 140.0)
	shop_panel.visible = false
	shop_panel.add_theme_stylebox_override("panel", style)
	ui.add_child(shop_panel)
	shop_label = Label.new()
	shop_label.add_theme_color_override("font_color", Color("#f0e5c5"))
	shop_label.add_theme_font_size_override("font_size", 10)
	shop_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	shop_panel.add_child(shop_label)
	var audio_button := Button.new()
	audio_button.name = "AudioSettingsButton"
	audio_button.text = "AUDIO"
	audio_button.set_anchors_and_offsets_preset(Control.PRESET_TOP_RIGHT)
	audio_button.offset_left = -124.0
	audio_button.offset_top = 16.0
	audio_button.offset_right = -16.0
	audio_button.offset_bottom = 48.0
	audio_button.add_theme_font_size_override("font_size", 12)
	audio_button.pressed.connect(func(): get_node("/root/AudioSettings").toggle_panel())
	ui.add_child(audio_button)


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_ESCAPE:
				if shop_open:
					_toggle_shop()
				else:
					get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
			KEY_Q:
				_cycle_creature_selection()
			KEY_ENTER, KEY_KP_ENTER:
				if not shop_open:
					_try_enter_arena()
			KEY_T:
				if not shop_open:
					_enter_arena()
			KEY_M:
				if not shop_open:
					_enter_ground_race()
			KEY_U:
				if not shop_open:
					_enter_aquatic_race()
			KEY_F:
				if not shop_open:
					_enter_aerial_circuit()
			KEY_O:
				if not shop_open:
					_enter_obstacle_course()
			KEY_V:
				if not shop_open:
					_enter_survival_waves()
			KEY_Y:
				if not shop_open:
					_enter_creature_football()
			KEY_K:
				if not shop_open:
					_enter_knockout_arena()
			KEY_J:
				if not shop_open:
					_enter_cooperative_expedition()
			KEY_C:
				if not shop_open:
					_enter_flag_capture()
			KEY_N:
				if not shop_open:
					_enter_treasure_hunt()
			KEY_P:
				if not shop_open:
					_enter_precision_trial()
			KEY_L:
				if not shop_open:
					_enter_elemental_memory()
			KEY_B:
				_toggle_shop()
			KEY_G:
				_claim_merchant_greeting()
			KEY_BRACKETLEFT:
				_cycle_shop_selection(-1)
			KEY_BRACKETRIGHT:
				_cycle_shop_selection(1)
			KEY_E:
				if shop_open:
					_equip_selected_shop_item()
			KEY_1, KEY_2, KEY_3, KEY_4, KEY_5, KEY_6:
				if shop_open:
					_purchase_shop_item(int(event.keycode) - int(KEY_1))


func _process(delta: float) -> void:
	world_clock += delta
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	_move_player(direction if not shop_open else Vector2.ZERO, delta)
	_update_npc(delta)
	if shop_open:
		hint_label.text = "B close  |  Q creature  |  1–6 buy  |  [ ] choose charm  |  E equip"
	elif exploration_notice_timer > 0.0:
		hint_label.text = exploration_notice
		exploration_notice_timer = maxf(0.0, exploration_notice_timer - delta)
	elif _near_merchant():
		hint_label.text = "B trade with the Moss Badger  |  G greet for a one-time friendship gift  |  Q creature"
	elif _near_gate():
		hint_label.text = "Move WASD  |  Creature Q  |  Arena Enter\nGround M  |  Swim U  |  Flight F  |  Obstacles O  |  Waves V\nFootball Y  |  Knockout K  |  Co-op J  |  Flags C\nHunt N  |  Aim P  |  Puzzle L"
	else:
		hint_label.text = "Move WASD  |  Creature Q  |  Arena Enter\nGround M  |  Swim U  |  Flight F  |  Obstacles O  |  Waves V\nFootball Y  |  Knockout K  |  Co-op J  |  Flags C\nHunt N  |  Aim P  |  Puzzle L"
	_update_shop_panel()
	queue_redraw()


func _move_player(direction: Vector2, delta: float) -> void:
	if direction.length_squared() > 0.0:
		direction = direction.normalized()
		player.position += direction * 170.0 * delta
		if absf(direction.x) > 0.05:
			player_sprite.flip_h = direction.x < 0.0
		player_sprite.position.y = -14.0 + sin(world_clock * 12.0) * 1.5
		if player_run_texture != null:
			if player_sprite.texture != player_run_texture or player_sprite.hframes != 4:
				player_sprite.texture = player_run_texture
				player_sprite.hframes = 4
				player_sprite.vframes = 1
				player_sprite.frame = 0
			player_run_elapsed += delta
			player_sprite.frame = posmod(floori(player_run_elapsed / EXPLORATION_RUN_FRAME_SECONDS), 4)
	else:
		player_run_elapsed = 0.0
		if player_idle_texture != null:
			if player_sprite.texture != player_idle_texture:
				player_sprite.texture = player_idle_texture
				player_sprite.hframes = player_idle_hframes
				player_sprite.vframes = 1
			if player_sprite.hframes == 4:
				player_sprite.frame = posmod(floori(world_clock / EXPLORATION_IDLE_FRAME_SECONDS), 4)
		player_sprite.position.y = -14.0 + sin(world_clock * 3.2) * 1.0


func _cycle_creature_selection() -> void:
	player_index = (player_index + 1) % roster.size()
	_update_creature()
	if shop_open:
		_update_shop_panel()


func _update_npc(delta: float) -> void:
	if shop_open:
		npc_velocity = Vector2.ZERO
		npc_sprite.flip_h = player.global_position.x < npc.global_position.x
		_set_npc_animation("idle", delta)
		return
	npc_wander_timer -= delta
	if npc_wander_timer <= 0.0:
		var angle := float(_coordinate_hash(int(world_clock * 0.2), int(npc.position.x), 23) % 628) / 100.0
		npc_velocity = Vector2.RIGHT.rotated(angle) * (24.0 + float(_coordinate_hash(int(world_clock), int(npc.position.y), 91) % 18))
		npc_wander_timer = 2.5 + float(_coordinate_hash(int(npc.position.x), int(world_clock), 13) % 25) / 10.0
	npc.position += npc_velocity * delta
	if absf(npc_velocity.x) > 0.05:
		npc_sprite.flip_h = npc_velocity.x < 0.0
	_set_npc_animation("run" if npc_velocity.length_squared() > 1.0 else "idle", delta)


func _set_npc_animation(state: String, delta: float) -> void:
	if state != npc_animation_state:
		npc_animation_state = state
		npc_animation_elapsed = 0.0
	var texture: Texture2D = NPC_RUN_TEXTURE if state == "run" else NPC_IDLE_TEXTURE
	if npc_sprite.texture != texture:
		npc_sprite.texture = texture
		npc_sprite.hframes = 4
		npc_sprite.vframes = 1
		npc_sprite.frame = 0
	npc_animation_elapsed += delta
	var frame_seconds := NPC_RUN_FRAME_SECONDS if state == "run" else NPC_IDLE_FRAME_SECONDS
	npc_sprite.frame = posmod(floori(npc_animation_elapsed / frame_seconds), 4)


func _tile_kind(tile_x: int, tile_y: int) -> int:
	if tile_y == 0 and tile_x >= -6 and tile_x <= 12:
		return 100
	return _coordinate_hash(tile_x, tile_y, 0) % 100


func _coordinate_hash(x: int, y: int, salt: int) -> int:
	var value: int = (x * 73856093) ^ (y * 19349663) ^ (world_seed * 83492791) ^ (salt * 2654435761)
	value = value & 0x7fffffff
	value = ((value >> 16) ^ value) * 0x45d9f3b
	value = value & 0x7fffffff
	value = ((value >> 16) ^ value) * 0x45d9f3b
	return ((value >> 16) ^ value) & 0x7fffffff


func _update_creature() -> void:
	var fighter: Dictionary = roster[player_index]
	get_node("/root/GameState").selected_creature_id = str(fighter.id)
	var texture_path := str(fighter.texture)
	var is_evolved := false
	var evolution_id := str(fighter.get("evolution_id", ""))
	var progress: Dictionary = profile_store.get_progress(str(fighter.id))
	var evolution: Dictionary = evolutions.get(evolution_id, {})
	if not evolution.is_empty() and int(progress.level) >= int(evolution.get("level", 100)) and ResourceLoader.exists(str(evolution.get("texture", ""))):
		texture_path = str(evolution.texture)
		is_evolved = true
	player_idle_texture = load(texture_path)
	player_run_texture = null
	if is_evolved:
		player_idle_texture = EVOLVED_IDLE_STRIPS.get(evolution_id, player_idle_texture)
		player_run_texture = EVOLVED_RUN_STRIPS.get(evolution_id)
	elif fighter.has("idle_animation"):
		player_idle_texture = load(str(fighter.idle_animation))
		var run_path := "res://assets/art/animation_sources/%s-run-strip-v1.png" % str(fighter.id).replace("_", "-")
		if ResourceLoader.exists(run_path):
			player_run_texture = load(run_path)
	player_sprite.texture = player_idle_texture
	player_idle_hframes = 4 if is_evolved or fighter.has("idle_animation") else 1
	player_sprite.hframes = player_idle_hframes
	player_sprite.vframes = 1
	player_sprite.frame = 0
	player_run_elapsed = 0.0
	var sprite_scale := 0.19
	if player_idle_hframes == 4:
		var base_texture: Texture2D = load(str(fighter.texture))
		sprite_scale *= float(base_texture.get_height()) / float(player_idle_texture.get_height())
	if is_evolved:
		sprite_scale *= float(EVOLVED_PHONE_SCALE_MULTIPLIERS.get(evolution_id, 1.0))
	player_sprite.scale = Vector2.ONE * sprite_scale
	creature_label.text = "%s  ·  LV %02d  ·  SEED %d" % [str(fighter.title), int(progress.level), world_seed]


func _try_enter_arena() -> bool:
	if not _near_gate():
		hint_label.text = "Chegue perto do portal de pedra para entrar na arena."
		return false
	_enter_arena()
	return true


func _near_gate() -> bool:
	return player.global_position.distance_to(ARENA_GATE) < 78.0


func _near_merchant() -> bool:
	return player.global_position.distance_to(npc.global_position) < 88.0


func _toggle_shop() -> void:
	if shop_open:
		shop_open = false
		shop_panel.visible = false
		shop_message = ""
		camera.position = Vector2.ZERO
		return
	if not _near_merchant():
		_set_exploration_notice("Move closer to the wandering badger to trade.")
		return
	shop_open = true
	shop_panel.visible = true
	camera.position = -player.position
	exploration_notice_timer = 0.0
	_update_shop_panel()


func _claim_merchant_greeting() -> void:
	if not _near_merchant():
		_set_exploration_notice("Move closer to greet the wandering badger.")
		return
	var result: Dictionary = equipment_inventory.grant_currency(100, "moss_badger:first_greeting")
	shop_message = "The Moss Badger offers 100 Grove Tokens." if result.ok else "The Moss Badger already gave you its friendship gift."
	_update_shop_panel()
	if not shop_open:
		_set_exploration_notice(shop_message)


func _set_exploration_notice(message: String) -> void:
	exploration_notice = message
	exploration_notice_timer = 2.8
	hint_label.text = message


func _purchase_shop_item(index: int) -> void:
	var items: Array = equipment_inventory.equipment_catalog.keys()
	items.sort()
	if index < 0 or index >= items.size():
		return
	var equipment_id := str(items[index])
	var result: Dictionary = equipment_inventory.purchase_equipment(equipment_id)
	var item: Dictionary = equipment_inventory.equipment_catalog[equipment_id]
	shop_message = "%s adquirido." % str(equipment_id) if result.ok else _purchase_failure_text(str(result.get("reason", "purchase_failed")), item)
	_update_shop_panel()


func _purchase_failure_text(reason: String, item: Dictionary) -> String:
	if reason == "already_owned":
		return "You already own this charm."
	if reason == "insufficient_currency":
		return "Not enough tokens for %s (%d)." % [str(item.get("id", "charm")), int(item.get("purchase_price", 0))]
	return "The purchase could not be completed."


func _cycle_shop_selection(direction: int) -> void:
	if not shop_open:
		return
	var owned: Array = equipment_inventory.owned_equipment()
	if owned.is_empty():
		shop_selection = 0
	else:
		shop_selection = posmod(shop_selection + direction, owned.size())
	_update_shop_panel()


func _equip_selected_shop_item() -> void:
	var owned: Array = equipment_inventory.owned_equipment()
	if owned.is_empty():
		shop_message = "Your bag is empty."
		_update_shop_panel()
		return
	shop_selection = posmod(shop_selection, owned.size())
	var fighter: Dictionary = roster[player_index]
	var item: Dictionary = owned[shop_selection]
	var result: Dictionary = equipment_inventory.equip_for_creature(str(item.instance_id), str(fighter.id))
	shop_message = "%s equipped for %s." % [str(item.equipment_id), str(fighter.title)] if result.ok else "That charm cannot be equipped."
	_update_shop_panel()


func _update_shop_panel() -> void:
	if shop_label == null:
		return
	var lines := ["MOSS BADGER · CHARMS · %d TOKENS" % equipment_inventory.balance()]
	var ids: Array = equipment_inventory.equipment_catalog.keys()
	ids.sort()
	for index in ids.size():
		var equipment_id := str(ids[index])
		var item: Dictionary = equipment_inventory.equipment_catalog[equipment_id]
		var marker := "✓" if equipment_inventory.has_equipment(equipment_id) else ""
		lines.append("%d  %s  %d tokens  %s" % [index + 1, equipment_id.replace("_", " ").capitalize(), int(item.purchase_price), marker])
	var owned: Array = equipment_inventory.owned_equipment()
	if not owned.is_empty():
		shop_selection = posmod(shop_selection, owned.size())
		var item: Dictionary = owned[shop_selection]
		var fighter: Dictionary = roster[player_index]
		lines.append("Bag %d/%d: %s · %s" % [shop_selection + 1, owned.size(), str(item.equipment_id), str(fighter.title)])
		var equipped: Dictionary = equipment_inventory.equipment_for(str(fighter.id))
		if not equipped.is_empty():
			lines.append("Equipped: %s" % str(equipped.equipment_id))
	if not shop_message.is_empty():
		lines.append(shop_message)
	shop_label.text = "\n".join(lines)


func _enter_arena() -> void:
	get_tree().change_scene_to_file("res://scenes/arena.tscn")


func _enter_ground_race() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/ground_race.tscn")


func _enter_aquatic_race() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/aquatic_race.tscn")


func _enter_aerial_circuit() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/aerial_circuit.tscn")


func _enter_obstacle_course() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/obstacle_course.tscn")


func _enter_flag_capture() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/flag_capture.tscn")


func _enter_survival_waves() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/survival_waves.tscn")


func _enter_creature_football() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/creature_football.tscn")


func _enter_knockout_arena() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/knockout_arena.tscn")


func _enter_cooperative_expedition() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/cooperative_expedition.tscn")


func _enter_treasure_hunt() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/treasure_hunt.tscn")


func _enter_precision_trial() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/precision_trial.tscn")


func _enter_elemental_memory() -> void:
	get_tree().change_scene_to_file("res://scenes/minigames/elemental_memory.tscn")


func _draw() -> void:
	if player == null:
		return
	var center_tile := Vector2i(floori(player.position.x / TILE_SIZE), floori(player.position.y / TILE_SIZE))
	for y in range(center_tile.y - 8, center_tile.y + 9):
		for x in range(center_tile.x - 12, center_tile.x + 13):
			var tile_position := Vector2(x, y) * TILE_SIZE
			var tile_rect := Rect2(tile_position, Vector2.ONE * TILE_SIZE)
			var background_rect := Rect2(-BACKGROUND_HALF_SIZE, BACKGROUND_HALF_SIZE * 2.0)
			if tile_rect.intersects(background_rect):
				continue
			var kind := _tile_kind(x, y)
			var color := Color("#355741")
			if kind == 100:
				color = Color("#887957")
			else:
				color = color.lerp(color.lightened(0.22), float(kind % 19) / 60.0)
			draw_rect(Rect2(tile_position, Vector2.ONE * TILE_SIZE), color)
			if kind == 100:
				draw_line(tile_position + Vector2(0, 16), tile_position + Vector2(TILE_SIZE, 16), Color("#b7a078"), 1.0)
			elif kind % 100 < 3:
				_draw_tree(tile_position + Vector2(26, 28), _coordinate_hash(x, y, 5))
			elif kind % 100 < 7:
				var tuft_color := Color("#96bf72") if kind % 2 == 0 else Color("#d2ba77")
				draw_circle(tile_position + Vector2(15 + kind % 18, 19 + kind % 20), 2.0, tuft_color)
	_draw_arena_gate()
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _draw_tree(base: Vector2, variety: int) -> void:
	draw_rect(Rect2(base + Vector2(-5, -2), Vector2(10, 25)), Color("#584333"))
	var leaf := Color("#6f9857") if variety % 2 == 0 else Color("#789f60")
	draw_circle(base + Vector2(0, -10), 20.0, leaf.darkened(0.22))
	draw_circle(base + Vector2(-9, -17), 15.0, leaf)
	draw_circle(base + Vector2(9, -18), 16.0, leaf.lightened(0.08))
	draw_circle(base + Vector2(0, -24), 12.0, leaf.lightened(0.13))
	draw_circle(base + Vector2(-4, -27), 2.0, Color("#d6d58e"))


func _draw_arena_gate() -> void:
	draw_set_transform(ARENA_GATE, 0.0, Vector2.ONE)
	draw_circle(Vector2(0, 1), 25.0 + sin(world_clock * 2.0) * 2.0, Color(0.42, 0.93, 0.73, 0.10))
	draw_circle(Vector2(0, 1), 15.0 + sin(world_clock * 2.0) * 1.2, Color(0.66, 0.98, 0.78, 0.08))
	draw_string(ThemeDB.fallback_font, Vector2(-25, 45), "ARENA", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#f0db9f"))
