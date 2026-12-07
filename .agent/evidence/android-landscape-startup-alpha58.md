# Android landscape startup reinforcement — alpha58

The alpha57 release's compiled manifest and preset report landscape, but the user still observes portrait orientation after installing recent versions. The `GameState` autoload now explicitly requests `DisplayServer.SCREEN_LANDSCAPE` on Android in `_ready()`, before the main menu scene loads. The Android mobile coverage smoke also guards this runtime request against removal.

The first local smoke attempt was invalid evidence: this checkout had no imported Godot resources, so the test could not load project textures. The CI flow imports resources with Godot 4.6.1 before running the smoke and exporting. Actions validation, APK manifest verification, publication, and downloaded APK checksums are pending. A physical Android handset is not connected in this environment; confirm the actual device behavior when available.
