# Anima Wilds Android test build

This is an early Android arm64 debug build exported and validated by GitHub Actions. It is a pre-release for owner testing, not the finished Anima Wilds 1.0 or a Google Play production package.

- Minimum Android version: Android 7.0 (API 24).
- Package ID: `com.rfsolucoesfamiliares.animawilds`.
- The APK is signed with a temporary debug key. It can be sideloaded for testing; a later build signed with a different temporary key will need to be installed as a fresh app rather than updating this one.
- Arena combat currently has no on-screen touch control layer; use a supported keyboard/gamepad for combat input.

GitHub Actions checks APK archive integrity, package ID, signature and SHA-256. No device/emulator runtime test is performed.
