# Checkpoint 0256 — Android evolved exploration locomotion

- Added evolved idle/run strip selection to exploration for all four forms, using their existing anatomy-specific four-frame arena assets.
- Extended exploration smoke to unlock each form in-memory and check all four frames and idle restoration. Godot 4.6.1 exploration, landscape screen coverage (800×360 and 720×320), small-screen UI, touch controls and pause/navigation smokes passed; asset provenance validation passed.
- The updated runtime capture tool checks evolved idle and run frames at 800×360. Runtime image output was not captured in this isolated executor; visual review of rendered evolved gameplay and a physical handset remain open. Global §12 audit remains active.
- GitHub Actions push validation `47713459724` and release run `47713786616` passed; release v0.1.0-alpha.51 is published. The compiled APK manifest gate explicitly passed landscape, and the downloaded 155,794,504-byte APK checksum/ZIP passed. See `.agent/evidence/android-evolved-exploration-locomotion-alpha51.md`.
