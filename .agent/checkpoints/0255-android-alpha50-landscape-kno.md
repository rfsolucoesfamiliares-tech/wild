# Checkpoint 0255 — Android alpha50 candidate

- Goal remains active and scoped exclusively to Android.
- The Android export preset now explicitly fixes `screen/orientation=0` (landscape), in addition to `project.godot` declaring `SCREEN_LANDSCAPE`. The compact-screen Godot smoke asserts both settings; Actions still inspects the exported APK manifest.
- Integrated new four-frame knockout strips for Cindercrest, Bramblefort, Tidecrest and Auricrystal. Each sequence has distinct stagger, collapse/impact and final rest poses; v1 provenance is retained and marked superseded at runtime.
- Local checks: `arena-recovery-visual-smoke` PASS; `android_mobile_screen_coverage_smoke.gd` PASS at 800x360 and 720x320; `tools/validate_assets.py` PASS (126 animation strips, 117 runtime-integrated). Runtime capture, Actions, APK and release not yet verified.
- Build target: `v0.1.0-alpha.50`. Next: capture/review 640x360 runtime, finish evidence/state, push to GitHub, await validation, then publish via Actions and verify APK checksum/ZIP/compiled landscape manifest. Clean local `.godot`, temporary import/font caches and old APK after new release verification.
- Remaining scope: full `PROJECT_SPEC.md` §12 species/state/mode visual audit, phone HUD breadth, touch/device validation, and texture quality remain open.
