# Android release v0.1.0-alpha.8

- Source commit: `b72479a390a34e333298a5f14f5b4f3bd1ac0a83`.
- GitHub Actions push validation run: `47609569036` — success; import, Android small-screen UI/viewport/touch/pause smokes, creature animation smoke, Android arm64 export, package/signature validation and artifact upload passed.
- GitHub Actions release run: `47609678434` — success; Android checks and release publication passed.
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.8
- APK: `build/anima-wilds-android-debug.apk`, 73,315,901 bytes, SHA-256 `ae14a86c5b3d69c45df9873b2ba8d7240d5381a151c56ce92f6338836ae1c34e`.
- Downloaded release checksum validation passed (`sha256sum -c ANDROID-SHA256SUMS`); ZIP integrity passed (`unzip -t`). Actions validated the Android package and debug signature.
- Alpha8 adds authored guard and dodge cycles for four arena species. APK size increased 7,653,372 bytes over alpha7. Local `build/` contains only the APK, checksum and manifest.
- Goal remains active: recovery/outcomes, additional species and screens, texture quality, readable guard/dodge pose refinement at phone scale, and physical Android validation remain open.
