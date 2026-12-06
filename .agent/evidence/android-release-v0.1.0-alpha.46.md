# Android alpha46 release verification

Date: 2026-12-06

- Release: [v0.1.0-alpha.46](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.46)
- Source commit: `f7183ee9af168f1c67fad7e7af3c5f0458b8206d`
- GitHub Actions: [47697715606](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47697715606)
- Export job: `146234426678`; publish job: `146235109468`
- APK: Android arm64-v8a, Godot 4.6.1, 149,869,391 bytes
- SHA-256: `d9cb4d9325f357b85464eb7f7c5c94bc11e59a791f838729354001eba25bb41b`
- Verification: release checksum matches downloaded APK; `unzip -t` passes. Actions passed the Android small-screen, viewport, aquatic HUD, touch, pause navigation, minigame animation, asset provenance, export, package and signing checks. The exported APK manifest gate printed `PASS: exported APK manifest forces Android landscape orientation`.
- Feature in this build: aquatic race phone HUD uses viewport width, 15/13 px text and wrapped instructions; focused HUD smoke covers intro, race and results at 800×360 and 720×320.
- Local `build/` retains only the latest release APK, checksum and build manifest.
- Still open: no physical Android handset validation; aquatic swimmers are small at phone scale; full PROJECT_SPEC.md §12 species/form/state/mode animation and texture audit is not complete.
