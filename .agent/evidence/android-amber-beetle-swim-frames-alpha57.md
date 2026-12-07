# Android alpha57 — Amber Beetle aquatic swim frames

## Visual gap

Review of the existing four-frame 800×360 aquatic-race capture showed the Amber Beetle cycle read as only two limb poses at phone scale. The hard shell stayed consistent, but the six-leg stroke and recovery were too similar to distinguish while playing.

## Art and runtime change

Created an original transparent 2×2 Amber Beetle sheet, preserving the copper-gold segmented shell, compound eye, horn, and six articulated legs. Its runtime strip has four redrawn phases: streamlined glide, foreleg reach with rear kick, six-leg power paddle, and recovery. The carapace remains fixed while leg joints, angles, stance, and small antenna details change. The deterministic strip processor now regenerates this v2 output. `aquatic_race.gd` selects v2 for Amber Beetle; movement, speed, depth lanes, collisions, oxygen, rewards, hitboxes, and simulation determinism are unchanged.

- Source sheet: `assets/art/source_sheets/amber-beetle-swim-source-v2.png` (SHA-256 `0d9e1d312d9324436b7343706181df8690cdba4ea0e8f5f0516efb488830e994`). Generation prompt and provenance are recorded as `amber_beetle_swim_cycle_v2` in `assets/art/animation-provenance.json`.
- Runtime strip: `assets/art/animation_sources/amber-beetle-swim-strip-v2.png` (RGBA 2172×724; SHA-256 `7348e3d619088239421910c1476e2b22e17cec66dff6490b285ed83aea2aee77`).
- Processor: `tools/process_aquatic_swim_frames.py` (SHA-256 `dc2fbf4b7e53afe4376014d02258316014fc93eade197b15f5157b1786655320`). It regenerates v1 cycles plus the selected Moss Badger and Amber Beetle v2 strips.
- Runtime contact sheet: [four 800×360 landscape frames](android-aquatic-race-amber_beetle-swim-frames-alpha57-800x360.png), SHA-256 `258a63b6c6c6d597327a1a77af34500137107286769cba0f1ea612dbaae07a06`. Captured in Godot 4.7.2/OpenGL/Mesa llvmpipe and visually reviewed at phone scale.

## Validation and Android release

- Godot 4.6.1 import and `tests/aquatic_race_swim_animation_smoke.gd`: PASS. The smoke verifies all four distinct frames, v2 runtime selection, phase-offset rival, phone-scale multiplier, and unchanged simulation state.
- `python3 tools/process_aquatic_swim_frames.py`: PASS; generated the Amber Beetle v2 strip reproducibly.
- `python3 tools/validate_assets.py`: PASS (128 creature strips, 119 integrated in runtime; provenance hashes and distinct frames validated).
- Actions validation run `47733938088`: PASS, including Android UI, touch/pause, aquatic swim, provenance, export, and compiled APK manifest checks.
- Actions release run `47734350462`: PASS; export job `146350788251`, publish job `146351811011`.
- [Release v0.1.0-alpha.57](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.57) contains the Android arm64 APK (157,421,850 bytes). SHA-256 `c1e4ac7b424989535f8b7fec3f325187312bebebb0c90382208f8be50c614ddd` matches `ANDROID-SHA256SUMS`; ZIP integrity passed. The manifest reports Godot 4.6.1, Android arm64-v8a, version alpha57, and `orientation=landscape`. Actions log confirms that the compiled APK manifest forces Android landscape orientation. The APK contains the imported Amber Beetle v2 texture; source sheets are excluded.
- Local `build/` retains only the alpha57 APK, checksum, and build manifest. Temporary export/import caches and verification downloads were removed.

No physical Android handset was used. This closes one aquatic animation gap only; the full `PROJECT_SPEC.md` §12 species/form/state/mode and procedural-texture audit remains active.
