# Android alpha49 release verification

Date: 2026-12-06

- Release: [v0.1.0-alpha.49](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.49)
- Source commit: `42e07ca25a5139270655f69aa289e2fe1cefdc8b`
- Validation build: [47706528431](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47706528431), export job `146262226558` (push validation)
- Release build: [47706866780](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47706866780), export job `146263293651`, publish job `146264155993`
- APK: Android arm64-v8a, Godot 4.6.1, 152,725,556 bytes
- SHA-256: `3e989488fb24313a559f29240a7f567bf47a792c29d53575b4cf30ea75eb67be`
- Verification: all Android smokes passed, including compact landscape menu (800×360), mobile viewport coverage, touch controls, pause/navigation and arena animation; exported APK manifest gate printed `PASS: exported APK manifest forces Android landscape orientation`.
- Downloaded release APK matches `ANDROID-SHA256SUMS`; `unzip -t` reports no errors. Build manifest records `orientation=landscape` and the source commit.
- Local `build/` retains only the alpha49 APK, checksum and build manifest; the local Godot import cache and generated sidecar files were removed.
- No post-fix runtime screenshot or physical Android handset validation is claimed. The global `PROJECT_SPEC.md` §12 audit remains open.
