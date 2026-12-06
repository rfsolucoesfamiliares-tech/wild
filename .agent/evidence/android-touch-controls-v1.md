# Android virtual touch controls — implementation check

- Gameplay overlay only; hidden on menu, collection, hub and network co-op lab screens.
- Directional joystick anchored at bottom-right; six command buttons at bottom-left (hit, heavy, burst, dodge, jump, guard).
- Touch tracking supports a movement finger and simultaneous command fingers; diagonal movement routes through the existing mapped actions. Touch release clears only the released action.
- A 14 ms, 0.18-strength handheld vibration is requested once when each accepted touch begins on Android; unsupported platforms are silent. Android export requests the vibration permission.
- `tests/android_touch_controls_smoke.gd`: PASS for positions, multi-touch, diagonal input, action routing, release, menu filtering and haptic trigger count.
- Full `make test`: PASS after correcting the SceneTree `scene_changed` callback signature.
- GitHub Actions Android APK export/release validation is pending; no physical handset haptic measurement is claimed.
