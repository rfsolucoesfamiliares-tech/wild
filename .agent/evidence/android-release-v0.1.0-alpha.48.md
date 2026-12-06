# Android alpha48 release verification

Date: 2026-12-06

- Release: [v0.1.0-alpha.48](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.48)
- Source commit: `5b338abd106b4880f0b42aafba3b762cd29c3554`
- GitHub Actions: [47703773678](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47703773678)
- Export job: `146253505817`; publish job: `146254346991`
- APK: Android arm64-v8a, Godot 4.6.1, 152,725,556 bytes
- SHA-256: `b3850763bd74c215506264d7092b67e66cac641397285741d8414262fd77976b`
- Verification: Actions passed Android small-screen landscape layout (800×360), HUD, touch/pause/navigation, arena visual and provenance smokes, Android export, and the compiled `AndroidManifest.xml` gate (`PASS: exported APK manifest forces Android landscape orientation`). Release publication succeeded.
- The downloaded APK checksum matches `ANDROID-SHA256SUMS`; `unzip -t` reports no errors. The build manifest records `orientation=landscape` and the source commit.
- This verifies the APK declaration and software UI checks. No physical handset validation or runtime capture of the new knockout animation is claimed.
- `build/` contains only the latest APK, checksum and build manifest; temporary Godot caches and capture clones were removed.
- Remaining: phone-scale runtime review for alpha48 knockout frames, broader `PROJECT_SPEC.md` §12 visual/gameplay coverage, and physical Android device validation.
