# Android landscape enforcement after app resume — alpha59

The user reported that recent Android releases still did not run in landscape. Alpha58 already declared `SCREEN_LANDSCAPE` in `project.godot`, the Android export preset and the compiled APK manifest, and its autoload requested landscape at startup. To cover lifecycle changes that could restore a prior orientation, `GameState` now reapplies the landscape request on `NOTIFICATION_APPLICATION_RESUMED` as well as during `_ready()`.

## Validation

- Godot 4.6.1 `android_mobile_screen_coverage_smoke.gd`: PASS at 800×360 and 720×320; it asserts project/preset landscape settings and the startup/resume enforcement paths.
- Godot 4.6.1 `exploration_smoke.gd`: PASS; the in-progress exploration animation edits remain in the working tree and are not part of alpha59.
- `python tools/validate_assets.py`: PASS (128 animation strips, 119 runtime-integrated; all current provenance checks pass).
- GitHub Actions validation run `47739940407`: PASS.
- GitHub Actions release run `47740330036`: export job `146369811855` and publish job `146370907086` passed. Export log: `PASS: exported APK manifest forces Android landscape orientation`.
- Release [v0.1.0-alpha.59](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.59) targets source commit `dc2f53b9de414f448ec6d1c6bd3920d225d74548`.
- Downloaded arm64 APK: 157,421,850 bytes; SHA-256 `de0b42363b4f623cf56f0d5764d7b61c92cf2f0b3135712bfc41e0a152aa4ce0`. Published checksum matched and `unzip -t` reported no errors. `ANDROID-BUILD-MANIFEST.txt` records `orientation=landscape`, Godot 4.6.1, and alpha59.
- Local `build/` retains only the alpha59 APK, checksum and build manifest. Temporary release download and Godot import/cache files were removed.

This verifies the export configuration, source lifecycle request, and compiled package. No Android handset is connected, so device behavior remains unobserved. The overall Android and PROJECT_SPEC.md §12 goal remains active.
