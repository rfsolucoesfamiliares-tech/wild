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
- Android landscape runtime screenshots: not captured in this environment. The headless dummy renderer returned a null viewport texture; no graphical runtime visual review is claimed here. The strip itself was reviewed at source resolution.
- Local `.godot` imports/caches and generated `.uid` files are transient and removed before checkpoint.
- Actions push validation `47694051630` and export/release `47694384252` passed. The exported APK manifest explicitly forces Android landscape; v3 texture was found in the APK. Release APK checksum/ZIP, package and signature passed. Full artifact details: `.agent/evidence/android-release-v0.1.0-alpha.45.md`.

This slice improves one state for one base species in the aquatic minigame. It does not close the broader §12 animation and texture audit.
