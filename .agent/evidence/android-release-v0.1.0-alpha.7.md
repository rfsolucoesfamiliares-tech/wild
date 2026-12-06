# Android release v0.1.0-alpha.7

- Source commit: `f2ac07120968e2bd26b0346d2be072e40d26cf27`.
- GitHub Actions push validation run: `47607313483` — success; Godot import, small-screen UI, viewport, touch controls, pause/navigation, creature animation, Android arm64 export, package/signature validation and artifact upload all passed.
- GitHub Actions release run: `47607471244` — success; same Android checks and APK release publication passed.
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.7
- APK: `build/anima-wilds-android-debug.apk`, 65,662,529 bytes, SHA-256 `52a1f835dba4d99d3dfbf79027ae4cfc43248eea59be5521db349b53d72ea357`.
- Downloaded release checksum validation passed (`sha256sum -c ANDROID-SHA256SUMS`); ZIP integrity passed (`unzip -t`). Actions validated Android package ID and debug signature.
- Alpha7 adds four distinct airborne animation frames for each of the four playable species. Project remains in progress: other action states, screens/species families and texture quality still need coverage; no physical Android device run.
