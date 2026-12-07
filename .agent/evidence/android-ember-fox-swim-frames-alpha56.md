# Ember Fox aquatic swim cycle — alpha56

## Visual gap and change

The prior 800×360 runtime contact sheet made the Ember Fox's four-frame swim cycle read as two near-repeated poses: a low glide and an extended stroke. Replaced the cycle with a new anatomy-specific strip whose silhouettes visibly progress through a streamlined glide, forepaw reach and alternating kick, compressed power stroke, and recovery. Shoulder/back shape, hind-leg angles, paw placement and tail steering change in each pose. Movement, race speed/distance, collisions, lanes, rewards, hitboxes and deterministic simulation are unchanged.

## Art provenance and runtime

- Source reference: `assets/creatures/ember_fox.png`; generated 2×2 RGBA sheet: `assets/art/source_sheets/ember-fox-swim-source-v2.png` (1536×1024). Original prompt is recorded in `assets/art/animation-provenance.json` under `ember_fox_swim_cycle_v2`.
- Deterministic processor: `tools/process_aquatic_swim_frames.py` (SHA-256 `d90ab082d7d537d2a55b7877443bd5d9332f63401fed8e2eec4afb80776e54e5`) crops alpha, aligns the poses and normalizes each cell.
- Runtime strip: `assets/art/animation_sources/ember-fox-swim-strip-v2.png` (RGBA, 2172×724, four 543×724 frames), SHA-256 `7ef5d5ae640c585fa67ffd1d3a8052c39c539e9c1554d64db1d567acaa618d87`. Source sheet SHA-256 `9a534803c816e84d93ecbbeb0678658140e888e078fc4b5f532582efcc437ea3`.
- `scripts/minigames/aquatic_race.gd` now selects v2 for Ember Fox; the existing swim smoke asserts four distinct cell hashes, player/rival frame selection, phone scale and simulation isolation. The exported APK contains the imported v2 runtime texture; raw source sheets are excluded.

## Review and validation

- `tools/validate_assets.py`: PASS (four RGBA frames are non-empty, distinct, source and output hashes match provenance).
- Godot 4.6.1 local project import and `tests/aquatic_race_swim_animation_smoke.gd`: PASS.
- OpenGL/Mesa runtime capture: [four 800×360 landscape frames](android-ember-fox-swim-frames-alpha56-800x360.png), captured at 2×2 contact-sheet resolution and visually reviewed. Capture used Godot 4.7.2 with Mesa llvmpipe; Actions used Godot 4.6.1.
- Actions validation run `47730775010` passed the swim smoke, full Android UI/control/animation/background smoke suite, asset provenance validation, APK export and compiled-manifest gate. Release run `47731114194` passed export job `146340460838` and publish job `146341330675`.
- [Release v0.1.0-alpha.56](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.56) contains the arm64 APK (156,667,930 bytes). The downloaded APK SHA-256 `a429951c433f4343daea7c6f244fc051e618d557f0dfc9aa9c87f3fc73184978` matched `ANDROID-SHA256SUMS`; `unzip -t` passed. The build manifest reports Godot 4.6.1, Android arm64-v8a and `orientation=landscape`. Actions log confirms the compiled APK manifest forces Android landscape orientation.
- `build/` retains only the current APK, checksum and build manifest. Verification downloads and local Godot caches were removed.
- Physical Android handset behavior remains unverified. This closes one animation-quality gap only; the full species/form/state/mode and procedural-texture audit remains active.
