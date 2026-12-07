# Checkpoint 0265 — landscape and River Otter swim, alpha61

## Scope

- Keep Android exclusively landscape, including both sensor landscape rotations.
- Reapply the Android orientation on startup, app resume and window focus.
- Replace the visually repetitive River Otter aquatic race cycle with a species-specific four-frame cycle, integrate it for both racers and prove adjacent silhouette changes.
- Build and release the next APK through GitHub Actions, then verify the downloaded release artifact.

## Implemented

- `project.godot` and `export_presets.cfg` select sensor landscape (Godot enum value 4).
- `scripts/game_state.gd` reapplies `SCREEN_SENSOR_LANDSCAPE` at startup, `NOTIFICATION_APPLICATION_RESUMED` and `NOTIFICATION_WM_WINDOW_FOCUS_IN`.
- Android coverage smoke checks the project, preset, runtime behavior and compact 800x360/720x320 layouts.
- Godot 4.6.1 exports `SCREEN_SENSOR_LANDSCAPE` as Android `userLandscape` (enum value 11/`0xb`). Actions checks that exact compiled APK manifest value, then validates/signs and uploads the APK.
- River Otter swim v2 is integrated for player and rival. Its source sheet is normalized with connected translucent background removal; provenance records hashes and generation process.

## Local verification

- Godot 4.6.1 import: PASS.
- `android_mobile_screen_coverage_smoke.gd`: PASS at 800x360 and 720x320.
- `aquatic_race_swim_animation_smoke.gd`: PASS for four unique frames, at least 2.5% adjacent silhouette changes, runtime player/rival frame selection and simulation isolation.
- `tools/process_aquatic_swim_frames.py`: PASS; River Otter strip SHA-256 `1fb84073e9bf000132a26df71a9ef01f241cc482240411e54d54c5fa5b3f3392`.
- `tools/validate_assets.py`: PASS (129 creature animation strips, 120 runtime-integrated).
- Reviewed the River Otter normalized swim contact sheet at phone-scale framing. The OpenGL/Mesa 800x360 runtime capture is reviewed at `.agent/evidence/android-aquatic-race-river_otter-swim-frames-alpha61-800x360.png`. Actions validation `47746496101` passed and validated Android `userLandscape` (`0xb`) in the compiled APK. Release `v0.1.0-alpha.61` is published by Actions run `47746945541` (export `146390807756`, publish `146391824830`). Downloaded APK SHA-256 `806b28bdae90dab142095102d684f0174e3b922f5808ec812d31da569a02746d` matched the published checksum and ZIP integrity passed; `build/` now contains only alpha61 APK/checksum/manifest.

## Open limits

- This environment has no connected Android handset; runtime behavior on the user's device is not yet confirmed.
- The full PROJECT_SPEC.md §12 audit and all other playable-scope gates remain open.
