# Android release v0.1.0-alpha.10

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.10
- Source commit: `36c7aaad559eb609b60f64e2924706551bd60d4d`.
- Actions push build: `47612974517` (PASS).
- Actions Android export and release: `47613110350` (PASS).
- Required Android UI, viewport, touch controls, pause navigation and creature-animation checks passed; arm64 APK export, archive/package/signature checks passed.
- Downloaded release APK size: 81 MB (81,xxx,xxx bytes reported by `ls -lh`; exact bytes are recorded by the Actions artifact). SHA-256: `640bf5579a5afbbbf3c132be7b72b0af4c03aa2e19bcde3c0120a3e6635cda90`. Downloaded checksum passed and ZIP integrity check passed. APK is a debug-signed test build.
- Source includes four-species authored KO and victory/defeat strips; visual captures and animation review evidence are recorded in `android-knockout-outcome-frames-alpha10.md`.
- Release workflow emitted a non-blocking GitHub Actions Node.js 20 deprecation annotation for `android-actions/setup-android@v3`; all jobs succeeded.
- Goal remains active: Android HUD labels overlap/compress at 800×360; broader species/state coverage, procedural texture review and physical-device checks remain.
