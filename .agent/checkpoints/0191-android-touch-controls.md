# Checkpoint 0191 — Android landscape menus and touch controls

- Android is the exclusive active platform by owner direction. Persistent Goal and operational addendum prioritize landscape, readable small-screen menus, right-lower directional control, left-lower command buttons and subtle haptics.
- Responsive menu layout and larger touch targets are implemented; 800×360 graphical captures for the main menu, minigames hub and collection are reviewed.
- Reusable gameplay touch overlay is implemented with multi-touch, diagonal movement, six commands, touch release cleanup and a short supported-device haptic pulse. Android export includes vibration permission.
- `make test` PASS; dedicated small-screen UI and touch-control smokes PASS. A bad `scene_changed` callback argument surfaced in the first full run and was corrected.
- GitHub Actions run `47595248898` passed resource import, both Android smokes, arm64 APK export, package/archive/signature checks and release publishing. `v0.1.0-alpha.2` is public with APK, checksum and manifest. APK SHA-256: `035e93d2e9e1710d1c82cc1d85ce73fb7c397077bc2b5d9daf7174ba671c08e6` (57,811,763 bytes). No physical handset test is claimed.
- Prior benchmark remains safely paused at 130 complete contiguous seeds / 56,160 matches; no benchmark files were removed.
