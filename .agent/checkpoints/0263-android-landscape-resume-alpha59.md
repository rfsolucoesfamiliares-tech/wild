# Checkpoint 0263 — Android landscape resume reinforcement

## Trigger

The user reported that recent Android versions were still not compiled/run in landscape.

## Implementation

`GameState` now calls a shared `_enforce_android_landscape()` helper on startup and on `NOTIFICATION_APPLICATION_RESUMED`. The Android mobile-screen smoke checks both requests, while the project/preset landscape assertions and compiled APK manifest gate remain in force.

## Validation

Godot 4.6.1 Android mobile coverage passed at 800×360 and 720×320; exploration animation smoke and `tools/validate_assets.py` also passed locally. Actions validation `47739940407` passed. Actions release `47740330036` passed export job `146369811855` and publish job `146370907086`; the exported manifest gate reported landscape. Release alpha59 APK was downloaded, checksum matched (`de0b42363b4f623cf56f0d5764d7b61c92cf2f0b3135712bfc41e0a152aa4ce0`), and ZIP integrity passed. The `build/` directory holds only alpha59 release assets.

Physical handset behavior remains unverified. Continue the Android-only goal and the open PROJECT_SPEC.md §12 species/form/state/mode visual audit.
