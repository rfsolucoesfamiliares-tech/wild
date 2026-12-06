# Checkpoint 0255 — Android alpha50 candidate

- Goal remains active and scoped exclusively to Android.
- The Android export preset now explicitly fixes `screen/orientation=0` (landscape), in addition to `project.godot` declaring `SCREEN_LANDSCAPE`. The compact-screen Godot smoke asserts both settings; Actions still inspects the exported APK manifest.
- Integrated new four-frame knockout strips for Cindercrest, Bramblefort, Tidecrest and Auricrystal. Each sequence has distinct stagger, collapse/impact and final rest poses; v1 provenance is retained and marked superseded at runtime.
- Local checks: `arena-recovery-visual-smoke` PASS; `android_mobile_screen_coverage_smoke.gd` PASS at 800x360 and 720x320; `tools/validate_assets.py` PASS (126 animation strips, 117 runtime-integrated). Runtime captures were reviewed at 640x360. Actions push/release runs 47709719948 and 47710014544 passed, release v0.1.0-alpha.50 was published, downloaded APK SHA/ZIP passed, and compiled manifest explicitly declares landscape. The isolated desktop PNGs were not retained; written review evidence records this.
- Build target: `v0.1.0-alpha.50`. The alpha50 capture/evidence and release are now verified. Clean local `.godot` and temporary font/import caches, retain only the alpha50 APK/checksum/manifest in `build/`, then continue the global §12 audit.
- Remaining scope: full `PROJECT_SPEC.md` §12 species/state/mode visual audit, phone HUD breadth, touch/device validation, and texture quality remain open.
