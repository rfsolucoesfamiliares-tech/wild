# Checkpoint 0193 — Android pause navigation

## Scope

Implement touch-first pause, resume and safe return to menu for Android gameplay, including system Back, without changing offline match or saved progression. Keep online/network scenes out of a local whole-tree pause.

## Implementation

- Shared Android touch overlay remains processable when the game tree pauses.
- Top-right pause affordance and centered compact-landscape modal render through the overlay.
- Resume, Sound Settings and Return to Menu are touch actions. The mixer panel sits above the pause overlay and runs in always-process mode, so it remains usable while gameplay stays paused; Back closes sound settings back to pause, then resumes on the next Back. `quit_on_go_back=false` routes Android Back into the overlay.
- Virtual inputs are released when entering pause and before leaving gameplay.

## Verification

- Focused pause navigation smoke: PASS, Godot 4.6.1.
- Existing touch control smoke: PASS.
- Android mobile screen coverage smoke: PASS at 800×360 and 720×320.
- Saved creature progression hash/equality remains unchanged across pause/resume.
- Actions Android build and alpha release are pending in this checkpoint.

## Next

Finish Actions APK validation and publish alpha4, then start `android.creature_sprite_frame_art_v1` based on owner feedback and existing visual requirements in `PROJECT_SPEC.md` sections 7, 9 and 12. The Goal remains active.
