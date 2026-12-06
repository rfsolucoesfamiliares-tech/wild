# Release Android alpha43

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.43
- Commit: `26d18da7fc277666a6a29dbd4a59fc59a2b6dd6e`.
- GitHub Actions run `47691116239`: export job `146213576112` and release job `146214525528` both passed.
- Android small-screen UI, viewport coverage, touch, pause/navigation, animation, asset provenance, APK archive, package-ID and signature checks passed. The new viewport smoke verified 44 px arena controls and 12 px labels at 800×360 and 720×320.
- APK arm64-v8a, debug-signed test build, 149,172,628 bytes. Package ID `com.rfsolucoesfamiliares.animawilds`.
- SHA-256: `b5ec5a69c2fbc33b871cf3a62392a13862e0df364f73eacb03e0d9b21fe0b306`. Downloaded release checksum matches and `unzip -t` reports no archive errors.
- `build/` retains only APK, checksum and build manifest. Local `.godot` and temporary capture caches were removed.
- No new gameplay screenshot or physical handset check is claimed. The phone-scale UI observation and broader animation/texture matrix remain open.
