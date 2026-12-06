# Android landscape regression check — alpha48

- `project.godot` keeps `window/handheld/orientation=0` (`SCREEN_LANDSCAPE`); the Android mobile screen smoke asserts that setting.
- GitHub Actions run [47703773678](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47703773678), export job `146253505817`, passed the 800×360 small-screen layout smoke and inspected the exported APK manifest. Log: `PASS: exported APK manifest forces Android landscape orientation`.
- The successful artifact manifest records `orientation=landscape`; it is written only after the compiled APK manifest gate passes.
- Published APK: [v0.1.0-alpha.48](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.48). Checksum and ZIP integrity passed; details are in `android-release-v0.1.0-alpha.48.md`.
- This confirms the Android package declaration and CI layout checks, not behavior on a physical handset. Device testing remains open.
