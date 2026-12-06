# Evolved exploration locomotion — alpha51 slice

## Change

Exploration now selects four-frame, evolved-form-specific idle and run strips for Cindercrest, Bramblefort, Tidecrest and Auricrystal after each species reaches its configured evolution level. The same strips already used in arena are reused; eight provenance entries now identify both `arena` and `exploration` runtime modes. Base-creature behavior and movement simulation are unchanged.

## Validation

- Godot 4.6.1 `tests/exploration_smoke.gd`: PASS. For each evolved form, the smoke sets the configured unlock level in memory, asserts the evolved idle strip, selects all four run frames, returns to the evolved idle strip, and restores the original progress dictionary.
- Android landscape coverage: PASS at 800×360 and 720×320, including project orientation and explicit Android export-preset orientation.
- Android small-screen menu: PASS at 800×360.
- Android touch controls: PASS for the right-side directional control, left-side command buttons, simultaneous touch, release and haptic routing.
- Android pause/navigation: PASS for touch resume, system Back and arena/exploration/minigame routes.
- `tools/validate_assets.py`: PASS; all 126 strips validate, with 117 currently marked runtime-integrated.
- No simulation state or hitbox code changed.

## Visual evidence limits and remaining gap

Runtime OpenGL captures at exact 800x360 now cover idle and run for all four evolved forms. The Godot capture script passed and verified each selected frame index in the exploration runtime.

- Captures: android-cindercrest-exploration-{idle,run}-frames-800x360.png, android-bramblefort-exploration-{idle,run}-frames-800x360.png, android-tidecrest-exploration-{idle,run}-frames-800x360.png, and android-auricrystal-exploration-{idle,run}-frames-800x360.png. Each 1600x720 sheet contains four actual 800x360 game frames.
- Visual review: all eight sheets show visibly different anatomy-specific idle/run poses rather than position or scale-only motion. Runtime integration is confirmed for all four forms.
- Remaining visual gap: the evolved creatures occupy few pixels in the full phone viewport, especially Tidecrest and Auricrystal, so their anatomy and pose detail remain difficult to read at native phone scale. Larger, clearer gameplay sprites and a physical handset review remain open.
- Capture used Godot 4.7.2 and Mesa/llvmpipe on desktop at phone-resolution viewport. This is rendered runtime evidence, not a physical Android handset test. The global PROJECT_SPEC.md section 12 audit remains open.

## Actions release

- Push validation run `47713459724`: all checks and Android arm64 APK export passed.
- Release run `47713786616`: export job `146285287041` and publish job `146286327972` passed.
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.51
- Published APK: 155,794,504 bytes; SHA-256 `95350af159be70a33db2bf4795582328ebbf07668e3debb5cb9c4ec7d8fe4d71`.
- The Actions compiled-APK manifest gate passed: `PASS: exported APK manifest forces Android landscape orientation`. Published build manifest records Godot 4.6.1, Android arm64-v8a, landscape and source commit `0bcf55c2ec4a30289eff60771cb0e8b6e032c38e`.
- The downloaded APK matches `ANDROID-SHA256SUMS`; `unzip -t` reports no compressed-data errors. Only this release's APK, checksum and build manifest remain in local `build/`.

This increment closes the evolved-form idle/run implementation and Android APK delivery slice. It does not close the global §12 visual audit.
