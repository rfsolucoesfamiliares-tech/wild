# Android — Moss Badger swim frames, candidate alpha45

Date: 2026-12-06

## Gap reviewed

The Android small-screen main menu capture remains legible at 800×360. Review of the aquatic race animation strip showed that the Moss Badger already had four different images, but limb silhouette changes were still restrained during the paddle cycle. The existing v2 strip was in runtime; v1 had been superseded earlier.

## Change

Generated a new transparent 4×1 Moss Badger strip with distinct foreleg reach, paddle compression, hind-leg kick and recovery poses. The strip preserves the Moss Badger’s leaves, facial bands, colors and low quadruped anatomy. Runtime now loads v3 for Moss Badger; the prior versions and their historical hashes remain in provenance. The player and rival still use offset four-frame cycles, and simulation values remain separate from frame selection.

- Asset: `assets/art/animation_sources/moss-badger-swim-strip-v3.png`
- SHA-256: `db6ec8312016264efba4161225440da11a6e10ae0c6a290ed7a0780660553958`
- Provenance: `assets/art/animation-provenance.json`, `moss_badger_swim_cycle_v3`
- Runtime selection: `scripts/minigames/aquatic_race.gd`

## Validation

- `python tools/validate_assets.py`: PASS, including RGBA transparency, four non-empty distinct frames, source reference and recorded hashes.
- Godot 4.6.1 aquatic swim animation smoke: PASS; all four creatures load four frames, Moss Badger selects v3, player/rival frame timing works, and the simulation remains unchanged.
- Four runtime contact sheets were captured with the checked-out alpha45 source at an 800×360 viewport per frame, using the desktop OpenGL/Mesa renderer and Godot 4.7.2 (the Actions release build uses Godot 4.6.1). The capture script passed and displays all four swimmers with their offset river-otter rivals. Moss Badger paw reach, compression, kick and recovery read as different poses at phone scale; the rival remains in its separate lane. Visual limitation observed: creatures are small in the 800×360 race scene and HUD text remains tiny. No physical Android handset was tested.
- Local `.godot` imports/caches and generated `.uid` files are transient and removed before checkpoint.
- Runtime captures: `android-aquatic-race-moss_badger-swim-frames-alpha45-800x360.png`, plus the Ember Fox, River Otter and Amber Beetle sheets of the same name. Each is a 2×2 contact sheet containing four 800×360 runtime views.
- Actions push validation `47694051630` and export/release `47694384252` passed. The exported APK manifest explicitly forces Android landscape; v3 texture was found in the APK. Release APK checksum/ZIP, package and signature passed. Full artifact details: `.agent/evidence/android-release-v0.1.0-alpha.45.md`.

## Phone HUD readability follow-up

Review of the runtime sheets found the race HUD too small. The panel now spans the landscape viewport with 16 px side margins, uses 15 px heading / 13 px body text, and wraps long instructions. Added `tests/aquatic_race_hud_mobile_smoke.gd` to verify the intro, race and results layouts at 800×360 and 720×320. Local Godot 4.7.2 headless smoke passed. Release Actions/Godot 4.6.1 validation and the next compiled APK are pending; the checked alpha45 artifact itself remains landscape by manifest.

This slice improves one state for one base species in the aquatic minigame. It does not close the broader §12 animation and texture audit.
