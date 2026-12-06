# Checkpoint 0194 — Android alpha4 release

## Delivery

- Commit `97eb35397249f27a3b945f06743ab4faac044be2` is on `main`.
- GitHub Actions push build `47599463778` passed Godot resource import, small-screen/mobile/touch/pause smokes, Android arm64 export, package/signature/archive validation, and artifact upload.
- Manual release run `47599611134` passed and published `v0.1.0-alpha.4` as a GitHub pre-release.
- Downloaded release APK is `build/anima-wilds-android-debug.apk`, 57,828,541 bytes, SHA-256 `9c90e82ed848e6feaaeb287b2a75413e009cc96883ceb5fd7075bf706ebcdffe`; published checksum and ZIP test pass.
- This is a debug-signed test APK; no handset test was made.

## Goal status

Pause navigation task `android.in_game_pause_navigation_v1` is complete. Native Anima Wilds 1.0 Goal remains active with all specification gates open as recorded. Next Android priority is `android.creature_sprite_frame_art_v1`: audit runtime frame variety/textures and deliver an inspected, genuinely frame-based creature animation slice at phone landscape scale.
