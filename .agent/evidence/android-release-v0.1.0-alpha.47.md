# Android alpha47 release verification

Date: 2026-12-06

- Release: [v0.1.0-alpha.47](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.47)
- Source commit: `a97ac1905c5d41e5dae7fe511a0d5567b75eb1bb`
- GitHub Actions: [47699274662](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47699274662)
- Export job: `146239342713`; publish job: `146240299143`
- APK: Android arm64-v8a, Godot 4.6.1, 149,869,391 bytes
- SHA-256: `cd8b79a03ccb2d2ccdda1dc2bc29414d2b0fc54fa716350fbc703d4282b53ae5`
- Verification: Actions passed Android viewport/UI/HUD/touch/navigation/gameplay/animation/provenance smokes and export. The aquatic swim smoke passed for all four species after the 30% sprite-scale increase. APK manifest gate printed `PASS: exported APK manifest forces Android landscape orientation`. The published APK was downloaded locally; checksum matches and `unzip -t` passes.
- Four species runtime sheets were captured/reviewed at exact 800×360 landscape using Godot 4.7.2 and OpenGL/Mesa. This is desktop visual review, not a physical handset test.
- `build/` contains only the latest APK, checksum and build manifest. No `.godot` project cache remains.
- Remaining: no physical Android handset validation; comprehensive PROJECT_SPEC.md animation/texture coverage remains open.
