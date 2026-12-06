# Anima Wilds Android test build

This is an Android arm64 debug build exported and validated by GitHub Actions. It is a test pre-release, not the finished Anima Wilds 1.0 or a Google Play production package.

- Alpha44 corrects the prior orientation mismatch: alpha42/alpha43 used a portrait Godot enum despite landscape viewport tests. This APK explicitly forces landscape in `AndroidManifest.xml`, and GitHub Actions verifies the compiled manifest. It requires Android 7.0 (API 24) or newer.
- Package ID: `com.rfsolucoesfamiliares.animawilds`.
- Gameplay includes a directional control at the lower right and six command buttons at the lower left. Multi-touch and diagonal movement are supported.
- A short, subtle haptic pulse is requested when a gameplay control is touched on supported Android devices.
- The APK is signed with a temporary debug key. A later APK signed with a different temporary key must be installed as a fresh app rather than used to update this one.
- Automated Godot smokes validate small-screen landscape menus and touch routing. Physical handset/emulator testing is reported separately when available.

GitHub Actions checks the APK archive, package ID, signature and SHA-256.
