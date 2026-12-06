# Checkpoint 0199 — Android airborne sprite frames

- Added species-specific, 4-frame transparent jump/fall/landing strips to the arena presentation adapter for all four playable species, including the rival. Gameplay state, timing and hitboxes are unchanged; attack/special/hit retain visual priority.
- Updated the 24-entry animation contact sheet with airborne rows and reviewed all four species/state cycles at mobile landscape scale. Sixteen OpenGL arena captures (four airborne frames × four species) are 800×360; this validates desktop rendering at phone dimensions, not a physical Android device.
- Fixed landing to use the authored braced impact frame. Expanded deterministic smoke to verify every frame's pixel hash, all state/frame selectors, priority, idle restore, rival selection and unchanged combat hashes.
- `tools/validate_assets.py`, contact-sheet builder, animation smoke, Android small-screen menu/viewport, touch-control and pause/navigation smokes passed.
- `android_touch_controls_smoke.gd` was timing-dependent because it checked `command_log` after a render frame. Waiting for a physics frame makes the existing end-to-end input assertion deterministic; rerun passed.
- This is an intermediate art slice only. Defense/dodge/recovery/outcomes, exploration/minigame coverage, remaining project/species families, procedural texture quality review and physical Android validation remain open. Continue the Android Actions build/release cadence.
