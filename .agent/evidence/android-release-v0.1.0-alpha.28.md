# Release Android v0.1.0-alpha.28

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.28
- GitHub Actions workflow: `47650335373` (success); export job `146084693130`; publish job `146085336851`.
- Commit: `9b43cbc5abc78315f3ef23329f59d117f4bb39e0`.
- Android arm64-v8a debug APK, 113,963,163 bytes; SHA-256 `58624d9292a9bbe74c78478884dfb3f6fbc9f7d2a91f6a354ebd1d0b0e1d7135`.
- Downloaded release files; `sha256sum -c ANDROID-SHA256SUMS`: PASS; `unzip -t`: PASS. Workflow passed Android small-screen/viewport/touch/pause/navigation and game-mode smoke steps, asset provenance validation, APK export and apksigner verification.
- APK sparse pack includes the four new Cindercrest/Bramblefort recovery and match-result strips; raw source sheets are absent from the APK. Manifest confirms package `com.rfsolucoesfamiliares.animawilds`, version and commit.
- Local `build/` contains only APK, SHA file and manifest. The visual scope and physical Android device validation remain open; see `.agent/evidence/android-evolved-recovery-outcome-alpha28.md`.
