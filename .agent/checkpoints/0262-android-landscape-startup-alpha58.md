# Checkpoint 0262 — Android landscape startup reinforcement

## User-reported gap

The user reports that recent Android releases still launch in portrait although the APK/export configuration has claimed landscape. Alpha57's manifest was checked by Actions, but that check did not prove what the running application requested after startup.

## Change

- `scripts/game_state.gd` now calls `DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)` from the autoload's `_ready()` on Android, so the lock is requested before the main scene.
- `tests/android_mobile_screen_coverage_smoke.gd` asserts the Android startup override is present, alongside its existing project-setting and export-preset checks.
- The existing Actions APK-manifest gate remains in place.

## Validation

- The first local smoke attempt was invalid because this checkout lacked imported Godot resources. After importing with Godot 4.6.1, `android_mobile_screen_coverage_smoke.gd` passed at 800×360 and 720×320, including the runtime-lock source assertion. Temporary `.godot`, import sidecars and XDG caches were removed after the smoke.
- Actions validation run `47736427061` passed all Android/mobile smokes and asset provenance checks.
- Actions release run `47736834818`: export job `146358732925` passed and confirmed `PASS: exported APK manifest forces Android landscape orientation`; publish job `146359804527` published `v0.1.0-alpha.58`.
- Downloaded APK size 157,421,850 bytes; SHA-256 `cb3344036245e2f12bdd1fe26183ca3af39b843b171d5f62f0655856ad4520e` matched `ANDROID-SHA256SUMS`; `unzip -t` passed.

The source/export/build checks are complete. Physical handset behavior remains unverified and is still an open goal item.
