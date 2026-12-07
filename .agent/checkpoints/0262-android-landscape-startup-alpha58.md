# Checkpoint 0262 — Android landscape startup reinforcement

## User-reported gap

The user reports that recent Android releases still launch in portrait although the APK/export configuration has claimed landscape. Alpha57's manifest was checked by Actions, but that check did not prove what the running application requested after startup.

## Change

- `scripts/game_state.gd` now calls `DisplayServer.screen_set_orientation(DisplayServer.SCREEN_LANDSCAPE)` from the autoload's `_ready()` on Android, so the lock is requested before the main scene.
- `tests/android_mobile_screen_coverage_smoke.gd` asserts the Android startup override is present, alongside its existing project-setting and export-preset checks.
- The existing Actions APK-manifest gate remains in place.

## Validation state

The local checkout was missing Godot-imported `.godot` resources during an initial smoke attempt, so that attempt is invalid and is not counted as a passing or failing test. Next, use the clean Actions import/export path with Godot 4.6.1, verify the compiled manifest, publish alpha58, download the APK, and check its checksum and ZIP integrity. Physical handset behavior remains unverified and is still an open goal item.
