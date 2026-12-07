# Android landscape startup reinforcement — alpha58

The alpha57 release's compiled manifest and preset report landscape, but the user still observes portrait orientation after installing recent versions. The `GameState` autoload now explicitly requests `DisplayServer.SCREEN_LANDSCAPE` on Android in `_ready()`, before the main menu scene loads. The Android mobile coverage smoke also guards this runtime request against removal.

The first local smoke attempt was invalid because this checkout had no imported Godot resources. After importing with Godot 4.6.1, `android_mobile_screen_coverage_smoke.gd` passed at 800×360 and 720×320. CI also passed the full Android/mobile smoke and asset provenance matrix in Actions run `47736427061`.

Actions release run `47736834818` passed export job `146358732925` and publish job `146359804527`. The export log states `PASS: exported APK manifest forces Android landscape orientation`. Release [v0.1.0-alpha.58](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.58) targets commit `36501c5e1f937aaf0d882977c1cf8f03970a1848`.

The downloaded 157,421,850-byte arm64 APK matched the published checksum: `cb3344036245e2f12bdd1fe26183ca3af39b843b171d5f62f0655856ad4520e`. `unzip -t` passed. The local `build/` directory keeps only this APK, `ANDROID-SHA256SUMS`, and `ANDROID-BUILD-MANIFEST.txt`.

This verifies project runtime enforcement and the compiled package configuration. No physical Android handset is connected, so observed behavior on the user's phone remains open for direct confirmation.
