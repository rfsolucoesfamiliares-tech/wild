extends Node
"""Presentation-only attack frame adapter; it never writes combat state."""

const EMBER_FOX_BITE_STRIP: Texture2D = preload("res://assets/art/animation_sources/ember-fox-bite-attack-strip-v1.png")
const SPECIES_IDLE_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-idle-strip.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-idle-strip.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-idle-strip.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-idle-strip.png"),
}
const SPECIES_RUN_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-run-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-run-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-run-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-run-strip-v1.png"),
}
const EVOLVED_RUN_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-run-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-run-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-run-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-run-strip-v1.png"),
}
const EVOLVED_IDLE_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-idle-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-idle-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-idle-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-idle-strip-v1.png"),
}
const EVOLVED_TRANSITION_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-evolution-transition-strip-v2.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-evolution-transition-strip-v2.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-evolution-transition-strip-v2.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-evolution-transition-strip-v2.png"),
}
const EVOLVED_ATTACK_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-basic-attack-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-basic-attack-strip-v2.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-basic-attack-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-basic-attack-strip-v1.png"),
}
const EVOLVED_HEAVY_ATTACK_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-heavy-attack-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-heavy-attack-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-heavy-attack-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-heavy-attack-strip-v1.png"),
}
const EVOLVED_SPECIAL_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-special-attack-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-special-attack-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-special-attack-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-special-attack-strip-v1.png"),
}
const EVOLVED_GUARD_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-guard-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-guard-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-guard-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-guard-strip-v1.png"),
}
const EVOLVED_DODGE_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-dodge-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-dodge-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-dodge-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-dodge-strip-v1.png"),
}
const EVOLVED_HIT_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-hit-reaction-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-hit-reaction-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-hit-reaction-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-hit-reaction-strip-v1.png"),
}
const EVOLVED_KNOCKDOWN_RECOVERY_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-knockdown-recovery-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-knockdown-recovery-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-knockdown-recovery-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-knockdown-recovery-strip-v1.png"),
}
const EVOLVED_MATCH_OUTCOME_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-match-outcome-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-match-outcome-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-match-outcome-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-match-outcome-strip-v1.png"),
}
const EVOLVED_KNOCKOUT_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-knockout-strip-v2.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-knockout-strip-v2.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-knockout-strip-v2.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-knockout-strip-v2.png"),
}
const EVOLVED_AIRBORNE_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-airborne-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-airborne-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-airborne-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-airborne-strip-v1.png"),
}
const EVOLVED_LANDING_STRIPS: Dictionary = {
	"ember_fox_evolved": preload("res://assets/art/animation_sources/cindercrest-landing-strip-v1.png"),
	"moss_badger_evolved": preload("res://assets/art/animation_sources/bramblefort-landing-strip-v1.png"),
	"river_otter_evolved": preload("res://assets/art/animation_sources/tidecrest-landing-strip-v1.png"),
	"amber_beetle_evolved": preload("res://assets/art/animation_sources/auricrystal-landing-strip-v1.png"),
}
const SPECIES_AIRBORNE_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-airborne-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-airborne-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-airborne-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-airborne-strip-v1.png"),
}
const SPECIES_LANDING_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-landing-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-landing-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-landing-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-landing-strip-v1.png"),
}
const SPECIES_GUARD_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-guard-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-guard-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-guard-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-guard-strip-v1.png"),
}
const SPECIES_DODGE_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-dodge-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-dodge-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-dodge-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-dodge-strip-v1.png"),
}
const SPECIES_KNOCKDOWN_RECOVERY_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-knockdown-recovery-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-knockdown-recovery-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-knockdown-recovery-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-knockdown-recovery-strip-v1.png"),
}
const SPECIES_KNOCKOUT_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-knockout-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-knockout-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-knockout-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-knockout-strip-v1.png"),
}
const SPECIES_MATCH_OUTCOME_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-match-outcome-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-match-outcome-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-match-outcome-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-match-outcome-strip-v1.png"),
}
const SPECIES_ATTACK_STRIPS: Dictionary = {
	"ember_fox": EMBER_FOX_BITE_STRIP,
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-shoulder-ram-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-water-tail-sweep-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-horn-thrust-strip-v1.png"),
}
const SPECIES_SPECIAL_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-fireburst-special-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-rootwave-special-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-water-ring-special-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-amber-pulse-special-strip-v1.png"),
}
const SPECIES_HIT_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-hit-reaction-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-hit-reaction-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-hit-reaction-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-hit-reaction-strip-v1.png"),
}
const SPECIES_HEAVY_ATTACK_STRIPS: Dictionary = {
	"ember_fox": preload("res://assets/art/animation_sources/ember-fox-heavy-attack-strip-v1.png"),
	"moss_badger": preload("res://assets/art/animation_sources/moss-badger-heavy-attack-strip-v1.png"),
	"river_otter": preload("res://assets/art/animation_sources/river-otter-heavy-attack-strip-v1.png"),
	"amber_beetle": preload("res://assets/art/animation_sources/amber-beetle-heavy-attack-strip-v1.png"),
}
const SPECIES_GUARD_POSES: Dictionary = {
	"ember_fox": {"lead":-2.5, "lift":1.0, "squash_x":1.035, "squash_y":0.94, "tilt":-0.045},
	"moss_badger": {"lead":-1.0, "lift":3.0, "squash_x":1.055, "squash_y":0.91, "tilt":-0.018},
	"river_otter": {"lead":-3.0, "lift":-1.0, "squash_x":0.97, "squash_y":1.035, "tilt":0.038},
	"amber_beetle": {"lead":0.0, "lift":2.0, "squash_x":1.025, "squash_y":0.945, "tilt":-0.012},
}
const SPECIES_DODGE_POSES: Dictionary = {
	"ember_fox": {"stretch_x":1.105, "stretch_y":0.91, "tilt":0.055},
	"moss_badger": {"stretch_x":1.035, "stretch_y":0.965, "tilt":0.018},
	"river_otter": {"stretch_x":1.085, "stretch_y":0.925, "tilt":0.075},
	"amber_beetle": {"stretch_x":1.055, "stretch_y":0.94, "tilt":0.012},
}
const SPECIES_HEAVY_ATTACK_POSES: Dictionary = {
	"ember_fox": {"anticipation_x":-5.0, "anticipation_y":4.0, "drive_x":12.0, "drive_y":-5.0, "recovery_x":4.0, "recovery_y":2.0, "scale_x":1.075, "scale_y":0.93, "tilt":0.085},
	"moss_badger": {"anticipation_x":-2.0, "anticipation_y":6.0, "drive_x":8.0, "drive_y":-2.0, "recovery_x":2.0, "recovery_y":3.0, "scale_x":1.095, "scale_y":0.9, "tilt":0.028},
	"river_otter": {"anticipation_x":-6.0, "anticipation_y":1.0, "drive_x":10.0, "drive_y":-7.0, "recovery_x":5.0, "recovery_y":0.0, "scale_x":1.045, "scale_y":0.96, "tilt":0.105},
	"amber_beetle": {"anticipation_x":-1.0, "anticipation_y":3.0, "drive_x":14.0, "drive_y":-1.0, "recovery_x":1.0, "recovery_y":1.0, "scale_x":1.11, "scale_y":0.92, "tilt":0.018},
}
const SPECIES_AIRBORNE_POSES: Dictionary = {
	"ember_fox": {"jump_x":1.035, "jump_y":0.965, "jump_tilt":-0.055, "fall_x":1.04, "fall_y":0.955, "fall_tilt":0.08, "land_x":1.055, "land_y":0.91},
	"moss_badger": {"jump_x":1.02, "jump_y":0.97, "jump_tilt":-0.025, "fall_x":1.025, "fall_y":0.96, "fall_tilt":0.035, "land_x":1.075, "land_y":0.88},
	"river_otter": {"jump_x":0.985, "jump_y":1.045, "jump_tilt":-0.075, "fall_x":1.075, "fall_y":0.925, "fall_tilt":0.11, "land_x":1.04, "land_y":0.94},
	"amber_beetle": {"jump_x":1.04, "jump_y":0.95, "jump_tilt":-0.012, "fall_x":1.015, "fall_y":0.975, "fall_tilt":0.018, "land_x":1.09, "land_y":0.9},
}

var _overridden_sprite_ids: Dictionary = {}
var _run_overridden_sprite_ids: Dictionary = {}
var _airborne_overridden_sprite_ids: Dictionary = {}
var _defense_overridden_sprite_strips: Dictionary = {}
var _recovery_overridden_sprite_strips: Dictionary = {}
var _outcome_overridden_sprite_strips: Dictionary = {}
var _evolution_transition_time := 0.0
var _evolution_transition_direction := 1
var _evolution_transition_strip: Texture2D
var _evolution_transition_source: Texture2D
var _evolution_transition_source_scale := Vector2.ONE
var _evolution_transition_source_hframes := 1
var _evolution_transition_source_frame := 0


func play_evolution_transition(evolution_id: String, toward_evolved: bool, source_texture: Texture2D, source_scale: Vector2, source_hframes: int, source_frame: int) -> void:
	_evolution_transition_strip = EVOLVED_TRANSITION_STRIPS.get(evolution_id)
	if _evolution_transition_strip == null:
		return
	_evolution_transition_direction = 1 if toward_evolved else -1
	_evolution_transition_source = source_texture
	_evolution_transition_source_scale = source_scale
	_evolution_transition_source_hframes = source_hframes
	_evolution_transition_source_frame = source_frame
	_evolution_transition_time = 0.68


func is_evolution_transition_active() -> bool:
	return _evolution_transition_time > 0.0


func _process(_delta: float) -> void:
	var arena := get_parent()
	if arena == null or arena.arena_roster.is_empty():
		return
	_evolution_transition_time = maxf(0.0, _evolution_transition_time - _delta)
	var player_fighter: Dictionary = arena._current_fighter()
	var rival_fighter: Dictionary = arena.arena_roster[int(arena.rival_team[0].get("fighter_index", 1))]
	var evolved_texture_path := ""
	var evolved_attack_strip: Texture2D
	var evolved_heavy_attack_strip: Texture2D
	var evolved_special_strip: Texture2D
	var evolved_guard_strip: Texture2D
	var evolved_dodge_strip: Texture2D
	var evolved_hit_strip: Texture2D
	var evolved_recovery_strip: Texture2D
	var evolved_outcome_strip: Texture2D
	var evolved_knockout_strip: Texture2D
	var evolved_airborne_strip: Texture2D
	var evolved_landing_strip: Texture2D
	var evolved_idle_strip: Texture2D
	if bool(arena.player_is_evolved):
		var evolution: Dictionary = arena.evolution_catalog.get(str(player_fighter.get("evolution_id", "")), {})
		evolved_texture_path = str(evolution.get("texture", ""))
		var evolution_id := str(player_fighter.get("evolution_id", ""))
		evolved_attack_strip = EVOLVED_ATTACK_STRIPS.get(evolution_id)
		evolved_heavy_attack_strip = EVOLVED_HEAVY_ATTACK_STRIPS.get(evolution_id)
		evolved_special_strip = EVOLVED_SPECIAL_STRIPS.get(evolution_id)
		evolved_guard_strip = EVOLVED_GUARD_STRIPS.get(evolution_id)
		evolved_dodge_strip = EVOLVED_DODGE_STRIPS.get(evolution_id)
		evolved_hit_strip = EVOLVED_HIT_STRIPS.get(evolution_id)
		evolved_recovery_strip = EVOLVED_KNOCKDOWN_RECOVERY_STRIPS.get(evolution_id)
		evolved_outcome_strip = EVOLVED_MATCH_OUTCOME_STRIPS.get(evolution_id)
		evolved_knockout_strip = EVOLVED_KNOCKOUT_STRIPS.get(evolution_id)
		evolved_airborne_strip = EVOLVED_AIRBORNE_STRIPS.get(evolution_id)
		evolved_landing_strip = EVOLVED_LANDING_STRIPS.get(evolution_id)
		evolved_idle_strip = EVOLVED_IDLE_STRIPS.get(evolution_id)
	_apply_combat_strip(
		arena.player_sprite,
		player_fighter,
		float(arena.player_attack_flash) > 0.0,
		float(arena.player_attack_elapsed),
		float(arena.player_attack_windup),
		float(arena.player_attack_impact),
		bool(arena.player_special_pending),
		float(arena.player_special_elapsed),
		float(arena.player_special_windup),
		float(arena.player_special_impact),
		float(arena.player_hit_flash) > 0.0,
		float(arena.player_hit_elapsed),
		0.18,
		evolved_texture_path,
		evolved_attack_strip,
		bool(arena.player_attack_heavy),
		evolved_heavy_attack_strip,
		evolved_special_strip,
		evolved_hit_strip
	)
	_apply_run_strip(arena.player_sprite, player_fighter, int(arena.player_animation_state), float(arena.player_animation_time), evolved_texture_path)
	_apply_airborne_strip(
		arena.player_sprite, player_fighter, int(arena.player_animation_state), float(arena.player_animation_time),
		float(arena.player_attack_flash) > 0.0 or bool(arena.player_special_pending) or float(arena.player_hit_flash) > 0.0,
		evolved_texture_path, evolved_airborne_strip, evolved_landing_strip
	)
	_apply_defense_strip(
		arena.player_sprite, player_fighter, int(arena.player_animation_state), float(arena.player_animation_time),
		bool(arena.player_guarding), float(arena.player_dash_animation_timer), float(arena.player_dash_animation_elapsed),
		float(arena.player_attack_flash) > 0.0 or bool(arena.player_special_pending) or float(arena.player_hit_flash) > 0.0,
		evolved_texture_path,
		evolved_guard_strip,
		evolved_dodge_strip
	)
	_apply_guard_dodge_pose(
		arena.player_sprite,
		player_fighter,
		bool(arena.player_guarding),
		float(arena.player_dash_animation_timer),
		float(arena.player_dash_animation_elapsed),
		float(arena.player_facing),
		float(arena.player_attack_flash) > 0.0 or bool(arena.player_special_pending) or float(arena.player_hit_flash) > 0.0
	)
	_apply_heavy_attack_pose(
		arena.player_sprite,
		player_fighter,
		bool(arena.player_attack_heavy),
		float(arena.player_attack_flash),
		float(arena.player_attack_elapsed),
		float(arena.player_attack_duration),
		float(arena.player_attack_windup),
		float(arena.player_attack_impact),
		float(arena.player_facing),
		float(arena.player_hit_flash) > 0.0 or bool(arena.player_special_pending)
	)
	_apply_heavy_attack_strip(
		arena.player_sprite, player_fighter, bool(arena.player_attack_heavy), float(arena.player_attack_flash),
		float(arena.player_attack_elapsed), float(arena.player_attack_windup), float(arena.player_attack_impact),
		float(arena.player_hit_flash) > 0.0 or bool(arena.player_special_pending),
		evolved_texture_path
	)
	_apply_airborne_pose(
		arena.player_sprite,
		player_fighter,
		float(arena.player_air_height),
		float(arena.player_jump_velocity),
		float(arena.player_landing_timer),
		float(arena.player_facing),
		float(arena.player_hit_flash) > 0.0 or float(arena.player_attack_flash) > 0.0 or bool(arena.player_special_pending)
	)
	_apply_knockdown_recovery_strip(
		arena.player_sprite, player_fighter, int(arena.player_animation_state), float(arena.player_animation_time),
		float(arena.player_knockdown_timer), arena._recovery_invulnerability_duration(player_fighter),
		float(arena.player_hit_flash) > 0.0 or float(arena.player_attack_flash) > 0.0 or bool(arena.player_special_pending),
		evolved_texture_path, evolved_recovery_strip
	)
	_apply_combat_strip(
		arena.rival_sprite,
		rival_fighter,
		float(arena.rival_attack_flash) > 0.0,
		float(arena.rival_attack_elapsed),
		float(rival_fighter.get("attack_profile", {}).get("windup", 0.12)),
		float(rival_fighter.get("attack_profile", {}).get("impact", 0.08)),
		bool(arena.rival_special_pending),
		float(arena.rival_special_elapsed),
		0.24,
		0.09,
		float(arena.rival_hit_flash) > 0.0,
		float(arena.rival_hit_elapsed),
		0.18
	)
	_apply_run_strip(arena.rival_sprite, rival_fighter, int(arena.rival_animation_state), float(arena.rival_animation_time))
	var rival_dash_remaining := float(arena.rival_team[0].get("dash_animation_remaining", 0.0)) if not arena.rival_team.is_empty() else 0.0
	var rival_dash_elapsed := float(arena.rival_team[0].get("dash_elapsed", 0.0)) if not arena.rival_team.is_empty() else 0.0
	_apply_guard_dodge_pose(
		arena.rival_sprite,
		rival_fighter,
		bool(arena.rival_guarding),
		rival_dash_remaining,
		rival_dash_elapsed,
		float(arena.rival_facing),
		float(arena.rival_attack_flash) > 0.0 or bool(arena.rival_special_pending) or float(arena.rival_hit_flash) > 0.0
	)
	var rival_heavy := bool(arena.rival_team[0].get("attack_heavy", false)) if not arena.rival_team.is_empty() else false
	var rival_attack_duration := float(arena.rival_team[0].get("attack_duration", 0.0)) if not arena.rival_team.is_empty() else 0.0
	var rival_profile: Dictionary = rival_fighter.get("attack_profile", {})
	var rival_attack_windup := float(rival_profile.get("windup", 0.12)) + (0.12 if rival_heavy else 0.0)
	var rival_attack_impact := float(rival_profile.get("impact", 0.08))
	_apply_heavy_attack_pose(
		arena.rival_sprite,
		rival_fighter,
		rival_heavy,
		float(arena.rival_attack_flash),
		float(arena.rival_attack_elapsed),
		rival_attack_duration,
		rival_attack_windup,
		rival_attack_impact,
		float(arena.rival_facing),
		float(arena.rival_hit_flash) > 0.0 or bool(arena.rival_special_pending)
	)
	_apply_heavy_attack_strip(
		arena.rival_sprite, rival_fighter, rival_heavy, float(arena.rival_attack_flash),
		float(arena.rival_attack_elapsed), rival_attack_windup, rival_attack_impact,
		float(arena.rival_hit_flash) > 0.0 or bool(arena.rival_special_pending)
	)
	_apply_airborne_strip(
		arena.rival_sprite, rival_fighter, int(arena.rival_animation_state), float(arena.rival_animation_time),
		float(arena.rival_attack_flash) > 0.0 or bool(arena.rival_special_pending) or float(arena.rival_hit_flash) > 0.0
	)
	_apply_defense_strip(
		arena.rival_sprite, rival_fighter, int(arena.rival_animation_state), float(arena.rival_animation_time),
		bool(arena.rival_guarding), rival_dash_remaining, rival_dash_elapsed,
		float(arena.rival_attack_flash) > 0.0 or bool(arena.rival_special_pending) or float(arena.rival_hit_flash) > 0.0
	)
	_apply_knockdown_recovery_strip(
		arena.rival_sprite, rival_fighter, int(arena.rival_animation_state), float(arena.rival_animation_time),
		float(arena.rival_knockdown_timer), arena._recovery_invulnerability_duration(rival_fighter),
		float(arena.rival_hit_flash) > 0.0 or float(arena.rival_attack_flash) > 0.0 or bool(arena.rival_special_pending)
	)
	_apply_match_outcome_strip(arena, arena.player_sprite, player_fighter, true, evolved_texture_path, evolved_outcome_strip, evolved_knockout_strip)
	_apply_match_outcome_strip(arena, arena.rival_sprite, rival_fighter, false)
	_apply_idle_strip(
		arena.player_sprite, player_fighter, int(arena.player_animation_state), float(arena.player_animation_time),
		bool(arena.ended) or float(arena.player_attack_flash) > 0.0 or bool(arena.player_special_pending) or float(arena.player_hit_flash) > 0.0 or bool(arena.player_guarding) or float(arena.player_dash_animation_timer) > 0.0,
		evolved_texture_path,
		evolved_idle_strip
	)
	_apply_idle_strip(
		arena.rival_sprite, rival_fighter, int(arena.rival_animation_state), float(arena.rival_animation_time),
		bool(arena.ended) or float(arena.rival_attack_flash) > 0.0 or bool(arena.rival_special_pending) or float(arena.rival_hit_flash) > 0.0 or bool(arena.rival_guarding) or rival_dash_remaining > 0.0
	)
	_apply_evolution_transition(arena)


func _apply_evolution_transition(arena: Node) -> void:
	if _evolution_transition_time <= 0.0 or _evolution_transition_strip == null:
		return
	if float(arena.player_attack_flash) > 0.0 or bool(arena.player_special_pending) or float(arena.player_hit_flash) > 0.0 or bool(arena.player_guarding) or float(arena.player_dash_animation_timer) > 0.0 or bool(arena.ended):
		return
	if _evolution_transition_time > 0.56 and _evolution_transition_source != null:
		arena.player_sprite.texture = _evolution_transition_source
		arena.player_sprite.scale = _evolution_transition_source_scale
		arena.player_sprite.hframes = _evolution_transition_source_hframes
		arena.player_sprite.frame = _evolution_transition_source_frame
		return
	var progress := 1.0 - (_evolution_transition_time / 0.56)
	var frame := mini(3, int(progress * 4.0))
	if _evolution_transition_direction < 0:
		frame = 3 - frame
	arena.player_sprite.texture = _evolution_transition_strip
	arena.player_sprite.hframes = 4
	arena.player_sprite.frame = frame


func _apply_idle_strip(sprite: Sprite2D, fighter: Dictionary, animation_state: int, animation_time: float, higher_priority_action: bool, evolved_texture_path: String = "", evolved_idle_strip: Texture2D = null) -> void:
	if sprite == null or animation_state != 0 or higher_priority_action: # FighterAnim.IDLE.
		return
	if not evolved_texture_path.is_empty():
		if evolved_idle_strip != null:
			sprite.texture = evolved_idle_strip
			sprite.hframes = 4
			sprite.vframes = 1
			sprite.frame = posmod(floori(animation_time / 0.22), 4)
			return
		sprite.texture = load(evolved_texture_path)
		sprite.hframes = 1
		sprite.vframes = 1
		sprite.frame = 0
		return
	var strip: Texture2D = SPECIES_IDLE_STRIPS.get(str(fighter.get("id", "")))
	if strip == null:
		return
	sprite.texture = strip
	sprite.hframes = 4
	sprite.vframes = 1
	sprite.frame = posmod(floori(animation_time / 0.22), 4)


func _apply_match_outcome_strip(arena: Node, sprite: Sprite2D, fighter: Dictionary, blue_side: bool, evolved_texture_path: String = "", evolved_outcome_strip: Texture2D = null, evolved_knockout_strip: Texture2D = null) -> void:
	if sprite == null:
		return
	var sprite_id := sprite.get_instance_id()
	var selected_strip: Texture2D
	var selected_frame := 0
	if bool(arena.ended):
		var won := bool(arena.match_won_for_blue) == blue_side
		if evolved_outcome_strip != null:
			var elapsed := float(arena.match_end_visual_elapsed)
			if not won and elapsed < 0.68 and evolved_knockout_strip != null:
				selected_strip = evolved_knockout_strip
				selected_frame = mini(3, floori(elapsed / 0.17))
			else:
				selected_strip = evolved_outcome_strip
			if won:
				selected_frame = 2 + posmod(floori(elapsed / 0.32), 2)
			elif elapsed < 0.68 and evolved_knockout_strip == null:
				selected_frame = posmod(floori(elapsed / 0.17), 2)
			elif elapsed >= 0.68:
				selected_frame = 1
		elif not won and float(arena.match_end_visual_elapsed) < 0.68:
			selected_strip = SPECIES_KNOCKOUT_STRIPS.get(str(fighter.get("id", "")))
			selected_frame = mini(3, floori(float(arena.match_end_visual_elapsed) / 0.17))
		else:
			selected_strip = SPECIES_MATCH_OUTCOME_STRIPS.get(str(fighter.get("id", "")))
			selected_frame = (posmod(floori(float(arena.match_end_visual_elapsed) / 0.32), 2) if won else 2 + posmod(floori((float(arena.match_end_visual_elapsed) - 0.68) / 0.32), 2))
	if selected_strip == null:
		if _outcome_overridden_sprite_strips.has(sprite_id):
			var previous_strip: Texture2D = _outcome_overridden_sprite_strips[sprite_id]
			if sprite.texture == previous_strip:
				sprite.texture = load(evolved_texture_path if not evolved_texture_path.is_empty() else str(fighter.get("idle_animation", fighter.get("texture", ""))))
				sprite.hframes = 1 if not evolved_texture_path.is_empty() else (4 if fighter.has("idle_animation") else 1)
				sprite.vframes = 1
				sprite.frame = 0
			_outcome_overridden_sprite_strips.erase(sprite_id)
		return
	sprite.texture = selected_strip
	sprite.hframes = 4
	sprite.vframes = 1
	sprite.frame = selected_frame
	_outcome_overridden_sprite_strips[sprite_id] = selected_strip


func _apply_knockdown_recovery_strip(
	sprite: Sprite2D,
	fighter: Dictionary,
	animation_state: int,
	animation_time: float,
	knockdown_remaining: float,
	recovery_duration: float,
	higher_priority_action: bool,
	evolved_texture_path: String = "",
	evolved_strip: Texture2D = null
) -> void:
	if sprite == null:
		return
	var sprite_id := sprite.get_instance_id()
	var species_id := str(fighter.get("id", ""))
	var strip: Texture2D = SPECIES_KNOCKDOWN_RECOVERY_STRIPS.get(species_id)
	if evolved_strip != null:
		strip = evolved_strip
	var selected_frame := -1
	if animation_state == 13 and knockdown_remaining > 0.0: # FighterAnim.KNOCKED_DOWN.
		selected_frame = 0
	elif animation_state == 14: # FighterAnim.RECOVER; animate the three get-up keys.
		var progress := clampf(animation_time / maxf(recovery_duration, 0.001), 0.0, 0.999)
		selected_frame = 1 + mini(2, floori(progress * 3.0))
	if higher_priority_action or selected_frame < 0 or strip == null:
		if _recovery_overridden_sprite_strips.has(sprite_id):
			var previous_strip: Texture2D = _recovery_overridden_sprite_strips[sprite_id]
			if sprite.texture == previous_strip:
				sprite.texture = load(evolved_texture_path if not evolved_texture_path.is_empty() else str(fighter.get("idle_animation", fighter.get("texture", ""))))
				sprite.hframes = 1 if not evolved_texture_path.is_empty() else (4 if fighter.has("idle_animation") else 1)
				sprite.vframes = 1
				sprite.frame = 0
			_recovery_overridden_sprite_strips.erase(sprite_id)
		return
	sprite.texture = strip
	sprite.hframes = 4
	sprite.vframes = 1
	sprite.frame = selected_frame
	_recovery_overridden_sprite_strips[sprite_id] = strip


func _apply_guard_dodge_pose(sprite: Sprite2D, fighter: Dictionary, guarding: bool, dash_remaining: float, dash_elapsed: float, facing: float, higher_priority_action: bool) -> void:
	if sprite == null or higher_priority_action:
		return
	var species_id := str(fighter.get("id", ""))
	if guarding:
		var guard_pose: Dictionary = SPECIES_GUARD_POSES.get(species_id, {})
		if guard_pose.is_empty():
			return
		sprite.position += Vector2(facing * float(guard_pose.lead), float(guard_pose.lift))
		sprite.scale *= Vector2(float(guard_pose.squash_x), float(guard_pose.squash_y))
		sprite.rotation += facing * float(guard_pose.tilt)
		return
	if dash_remaining <= 0.0:
		return
	var dash_pose: Dictionary = SPECIES_DODGE_POSES.get(species_id, {})
	if dash_pose.is_empty():
		return
	var progress := clampf(dash_elapsed / 0.18, 0.0, 1.0)
	var burst := sin(progress * PI)
	sprite.scale *= Vector2(lerpf(1.0, float(dash_pose.stretch_x), burst), lerpf(1.0, float(dash_pose.stretch_y), burst))
	sprite.rotation += facing * float(dash_pose.tilt) * burst


func _apply_heavy_attack_pose(sprite: Sprite2D, fighter: Dictionary, heavy: bool, attack_remaining: float, elapsed: float, duration: float, windup: float, impact: float, facing: float, higher_priority_action: bool) -> void:
	if sprite == null or not heavy or attack_remaining <= 0.0 or higher_priority_action:
		return
	var profile: Dictionary = SPECIES_HEAVY_ATTACK_POSES.get(str(fighter.get("id", "")), {})
	if profile.is_empty():
		return
	var impact_end := windup + impact
	if elapsed < windup:
		var load := smoothstep(0.0, maxf(windup, 0.001), elapsed)
		sprite.position += Vector2(-facing * float(profile.anticipation_x) * load, float(profile.anticipation_y) * load)
		sprite.scale *= Vector2(lerpf(1.0, float(profile.scale_x), load * 0.45), lerpf(1.0, float(profile.scale_y), load * 0.45))
		sprite.rotation -= facing * float(profile.tilt) * load * 0.35
	elif elapsed < impact_end:
		var drive := 1.0 - clampf((elapsed - windup) / maxf(impact, 0.001), 0.0, 1.0) * 0.28
		sprite.position += Vector2(facing * float(profile.drive_x) * drive, float(profile.drive_y) * drive)
		sprite.scale *= Vector2(float(profile.scale_x), float(profile.scale_y))
		sprite.rotation += facing * float(profile.tilt)
	else:
		var recovery_duration := maxf(duration - impact_end, 0.001)
		var settle := 1.0 - smoothstep(0.0, 1.0, clampf((elapsed - impact_end) / recovery_duration, 0.0, 1.0))
		sprite.position += Vector2(facing * float(profile.recovery_x) * settle, float(profile.recovery_y) * settle)
		sprite.scale *= Vector2(lerpf(1.0, float(profile.scale_x), settle * 0.35), lerpf(1.0, float(profile.scale_y), settle * 0.35))
		sprite.rotation += facing * float(profile.tilt) * 0.35 * settle


func _apply_airborne_pose(sprite: Sprite2D, fighter: Dictionary, air_height: float, jump_velocity: float, landing_timer: float, facing: float, higher_priority_action: bool) -> void:
	if sprite == null or higher_priority_action:
		return
	var profile: Dictionary = SPECIES_AIRBORNE_POSES.get(str(fighter.get("id", "")), {})
	if profile.is_empty():
		return
	if landing_timer > 0.0:
		var landing := clampf(landing_timer / 0.12, 0.0, 1.0)
		sprite.scale *= Vector2(lerpf(1.0, float(profile.land_x), landing), lerpf(1.0, float(profile.land_y), landing))
		sprite.position.y += 2.5 * landing
		return
	if air_height <= 0.0:
		return
	var jump_profile: Dictionary = fighter.get("jump_profile", {})
	var gravity := maxf(float(jump_profile.get("gravity", 920.0)), 0.001)
	var jump_peak := maxf(float(jump_profile.get("velocity", 348.0)) ** 2 / (2.0 * gravity), 1.0)
	var lift := clampf(air_height / jump_peak, 0.0, 1.0)
	if jump_velocity > 0.0:
		sprite.scale *= Vector2(lerpf(1.0, float(profile.jump_x), lift), lerpf(1.0, float(profile.jump_y), lift))
		sprite.rotation += facing * float(profile.jump_tilt) * lift
	else:
		var fall := clampf(1.0 - air_height / jump_peak, 0.0, 1.0)
		sprite.scale *= Vector2(lerpf(1.0, float(profile.fall_x), fall), lerpf(1.0, float(profile.fall_y), fall))
		sprite.rotation += facing * float(profile.fall_tilt) * fall


func _apply_combat_strip(
	sprite: Sprite2D,
	fighter: Dictionary,
	attack_active: bool,
	attack_elapsed: float,
	attack_windup: float,
	attack_impact: float,
	special_active: bool,
	special_elapsed: float,
	special_windup: float,
	special_impact: float,
	hit_active: bool,
	hit_elapsed: float,
	hit_duration: float,
	evolved_texture_path: String = "",
	evolved_attack_strip: Texture2D = null,
	evolved_heavy_attack: bool = false,
	evolved_heavy_attack_strip: Texture2D = null,
	evolved_special_strip: Texture2D = null,
	evolved_hit_strip: Texture2D = null
) -> void:
	if sprite == null:
		return
	var sprite_id := sprite.get_instance_id()
	var species_id := str(fighter.get("id", ""))
	var is_evolved := not evolved_texture_path.is_empty()
	var hit_strip: Texture2D = evolved_hit_strip if is_evolved else SPECIES_HIT_STRIPS.get(species_id)
	var special_strip: Texture2D = evolved_special_strip if is_evolved else SPECIES_SPECIAL_STRIPS.get(species_id)
	var attack_strip: Texture2D = evolved_attack_strip if is_evolved else SPECIES_ATTACK_STRIPS.get(species_id)
	var heavy_attack_strip: Texture2D = evolved_heavy_attack_strip if is_evolved else SPECIES_HEAVY_ATTACK_STRIPS.get(species_id)
	var selected_strip: Texture2D
	var selected_frame := 0
	if hit_active and hit_strip != null:
		selected_strip = hit_strip
		selected_frame = _reaction_frame(hit_elapsed, hit_duration)
	elif special_active and special_strip != null:
		selected_strip = special_strip
		selected_frame = _attack_frame(special_elapsed, special_windup, special_impact)
	elif attack_active and is_evolved and evolved_heavy_attack and heavy_attack_strip != null:
		selected_strip = heavy_attack_strip
		selected_frame = _attack_frame(attack_elapsed, attack_windup, attack_impact)
	elif attack_active and attack_strip != null and not (is_evolved and evolved_heavy_attack):
		selected_strip = attack_strip
		selected_frame = _attack_frame(attack_elapsed, attack_windup, attack_impact)
	if selected_strip == null:
		if _overridden_sprite_ids.has(sprite_id):
			var restore_path := evolved_texture_path if is_evolved else str(fighter.get("idle_animation", fighter.get("texture", "")))
			sprite.texture = load(restore_path)
			sprite.hframes = 1 if is_evolved else (4 if fighter.has("idle_animation") else 1)
			sprite.vframes = 1
			sprite.frame = 0
			_overridden_sprite_ids.erase(sprite_id)
		return
	sprite.texture = selected_strip
	sprite.hframes = 4
	sprite.vframes = 1
	sprite.frame = selected_frame
	_overridden_sprite_ids[sprite_id] = true


func _attack_frame(elapsed: float, windup: float, impact: float) -> int:
	if elapsed < windup * 0.72:
		return 0
	if elapsed < windup + impact * 0.35:
		return 1
	if elapsed < windup + impact:
		return 2
	return 3


func _apply_heavy_attack_strip(
	sprite: Sprite2D,
	fighter: Dictionary,
	heavy: bool,
	attack_remaining: float,
	elapsed: float,
	windup: float,
	impact: float,
	higher_priority_action: bool,
	evolved_texture_path: String = ""
) -> void:
	if sprite == null or not heavy or attack_remaining <= 0.0 or higher_priority_action or not evolved_texture_path.is_empty():
		return
	var strip: Texture2D = SPECIES_HEAVY_ATTACK_STRIPS.get(str(fighter.get("id", "")))
	if strip == null:
		return
	sprite.texture = strip
	sprite.hframes = 4
	sprite.vframes = 1
	sprite.frame = _attack_frame(elapsed, windup, impact)


func _reaction_frame(elapsed: float, duration: float) -> int:
	return mini(3, maxi(0, int(floor(elapsed / maxf(duration, 0.001) * 4.0))))


func _apply_run_strip(sprite: Sprite2D, fighter: Dictionary, animation_state: int, animation_time: float, evolved_texture_path: String = "") -> void:
	if sprite == null:
		return
	var sprite_id := sprite.get_instance_id()
	var species_id := str(fighter.get("id", ""))
	var evolution_id := str(fighter.get("evolution_id", ""))
	var run_strip: Texture2D = EVOLVED_RUN_STRIPS.get(evolution_id) if not evolved_texture_path.is_empty() else SPECIES_RUN_STRIPS.get(species_id)
	if run_strip != null and animation_state in [1, 8]: # MOVE and RUN from Arena.FighterAnim.
		sprite.texture = run_strip
		sprite.hframes = 4
		sprite.vframes = 1
		var frame_duration := 0.12 if animation_state == 1 else 0.085
		sprite.frame = posmod(floori(animation_time / frame_duration), 4)
		_run_overridden_sprite_ids[sprite_id] = {"strip": run_strip, "evolved_texture_path": evolved_texture_path}
		return
	if not _run_overridden_sprite_ids.has(sprite_id):
		return
	var previous_override: Dictionary = _run_overridden_sprite_ids[sprite_id]
	if sprite.texture == previous_override.strip:
		var restore_path := str(previous_override.evolved_texture_path)
		if restore_path.is_empty():
			restore_path = str(fighter.get("idle_animation", fighter.get("texture", "")))
		sprite.texture = load(restore_path)
		sprite.hframes = 1 if not str(previous_override.evolved_texture_path).is_empty() else (4 if fighter.has("idle_animation") else 1)
		sprite.vframes = 1
		sprite.frame = 0
	_run_overridden_sprite_ids.erase(sprite_id)


func _apply_airborne_strip(
	sprite: Sprite2D,
	fighter: Dictionary,
	animation_state: int,
	animation_time: float,
	higher_priority_action: bool,
	evolved_texture_path: String = "",
	evolved_airborne_strip: Texture2D = null,
	evolved_landing_strip: Texture2D = null
) -> void:
	if sprite == null:
		return
	var sprite_id := sprite.get_instance_id()
	var species_id := str(fighter.get("id", ""))
	var evolved_strip: Texture2D = evolved_landing_strip if animation_state == 11 else evolved_airborne_strip
	var strip: Texture2D = evolved_strip if evolved_strip != null else (SPECIES_LANDING_STRIPS.get(species_id) if animation_state == 11 else SPECIES_AIRBORNE_STRIPS.get(species_id))
	var active := animation_state in [9, 10, 11] # JUMP, FALL, LAND from Arena.FighterAnim.
	if higher_priority_action or not active or strip == null:
		if _airborne_overridden_sprite_ids.has(sprite_id):
			var previous_strip: Texture2D = _airborne_overridden_sprite_ids[sprite_id]
			if sprite.texture == previous_strip:
				sprite.texture = load(evolved_texture_path if not evolved_texture_path.is_empty() else str(fighter.get("idle_animation", fighter.get("texture", ""))))
				sprite.hframes = 1 if not evolved_texture_path.is_empty() else (4 if fighter.has("idle_animation") else 1)
				sprite.vframes = 1
				sprite.frame = 0
			_airborne_overridden_sprite_ids.erase(sprite_id)
		return
	sprite.texture = strip
	sprite.hframes = 4
	sprite.vframes = 1
	if animation_state == 9: # Jump: anticipation then take-off.
		sprite.frame = 0 if animation_time < 0.08 else 1
	elif animation_state == 10: # Fall: alternate extended and braced descent frames.
		sprite.frame = 2 + posmod(floori(animation_time / 0.13), 2)
	else: # Land: authored impact, compression, rebound, and settle poses.
		sprite.frame = mini(floori(animation_time / 0.03), 3)
	_airborne_overridden_sprite_ids[sprite_id] = strip


func _apply_defense_strip(
	sprite: Sprite2D,
	fighter: Dictionary,
	animation_state: int,
	animation_time: float,
	guarding: bool,
	dash_remaining: float,
	dash_elapsed: float,
	higher_priority_action: bool,
	evolved_texture_path: String = "",
	evolved_guard_strip: Texture2D = null,
	evolved_dodge_strip: Texture2D = null
) -> void:
	if sprite == null:
		return
	var sprite_id := sprite.get_instance_id()
	var species_id := str(fighter.get("id", ""))
	var guard_strip: Texture2D = evolved_guard_strip if not evolved_texture_path.is_empty() else SPECIES_GUARD_STRIPS.get(species_id)
	var dodge_strip: Texture2D = evolved_dodge_strip if not evolved_texture_path.is_empty() and evolved_dodge_strip != null else SPECIES_DODGE_STRIPS.get(species_id)
	var selected_strip: Texture2D
	var selected_frame := 0
	if guarding and animation_state == 6 and guard_strip != null: # FighterAnim.GUARD.
		selected_strip = guard_strip
		selected_frame = posmod(floori(animation_time / 0.12), 4)
	elif dash_remaining > 0.0 and animation_state == 3 and dodge_strip != null: # FighterAnim.DASH.
		selected_strip = dodge_strip
		var progress := clampf(dash_elapsed / 0.18, 0.0, 0.999)
		selected_frame = mini(3, floori(progress * 4.0))
	if higher_priority_action or selected_strip == null:
		if _defense_overridden_sprite_strips.has(sprite_id):
			var previous_strip: Texture2D = _defense_overridden_sprite_strips[sprite_id]
			if sprite.texture == previous_strip:
				var restore_path := evolved_texture_path if not evolved_texture_path.is_empty() else str(fighter.get("idle_animation", fighter.get("texture", "")))
				sprite.texture = load(restore_path)
				sprite.hframes = 1 if not evolved_texture_path.is_empty() else (4 if fighter.has("idle_animation") else 1)
				sprite.vframes = 1
				sprite.frame = 0
			_defense_overridden_sprite_strips.erase(sprite_id)
		return
	sprite.texture = selected_strip
	sprite.hframes = 4
	sprite.vframes = 1
	sprite.frame = selected_frame
	_defense_overridden_sprite_strips[sprite_id] = selected_strip
