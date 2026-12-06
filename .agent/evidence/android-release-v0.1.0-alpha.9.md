# Android release v0.1.0-alpha.9

- Source commit: `08082fdfc34f86d3d8ddea4337021d376d27bbdf`.
- GitHub Actions push validation run: `47610970726` — success; Godot import, Android small-screen UI/viewport/touch/pause smokes, creature animation smoke, Android arm64 export, package/signature validation and artifact upload passed.
- GitHub Actions release run: `47611106889` — success; Android checks and release publication passed.
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.9
- APK: `build/anima-wilds-android-debug.apk`, 76,655,466 bytes, SHA-256 `03ba1cd43f64e8076ffbe024c7931c56c94164d566433ead6509402b1b5f56e6`.
- Downloaded release checksum validation passed (`sha256sum -c ANDROID-SHA256SUMS`); ZIP integrity passed (`unzip -t`). Actions validated the Android package and debug signature.
- Alpha9 adds knockdown/get-up recovery frames for four arena species. APK size increased 3,339,565 bytes over alpha8. Local `build/` contains only the APK, checksum and manifest.
- Goal remains active: other §12 states, additional families/screens, procedural texture quality, and physical Android validation remain open.
