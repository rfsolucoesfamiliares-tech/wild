# Android landscape regression check — alpha48

- The current source has `window/handheld/orientation=0`, Godot's `SCREEN_LANDSCAPE`; `tests/android_mobile_screen_coverage_smoke.gd` asserts that project setting.
- The latest published APK before this increment, alpha47, was exported by Actions run [47699274662](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47699274662). Its Android viewport coverage smoke and compiled `AndroidManifest.xml` orientation gate passed; the action log reports `PASS: exported APK manifest forces Android landscape orientation`.
- Alpha48 repeats both checks and adds `orientation=landscape` to the downloadable build manifest after the APK manifest check succeeds. The alpha48 Actions result is recorded in `android-release-v0.1.0-alpha.48.md` after publication.
- This verifies the Android package setting, not a physical handset. Device-specific behavior remains unverified.
