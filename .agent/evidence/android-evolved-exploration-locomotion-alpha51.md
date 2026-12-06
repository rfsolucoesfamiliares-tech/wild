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

The four-frame Cindercrest run strip was inspected directly: the silhouettes and limb extension vary across the four poses, while the character remains small relative to the exploration viewport. This is source-strip inspection, not a rendered Android runtime capture. The runtime capture script now covers all four base species and all four evolved forms at 800×360, but this executor's desktop is isolated from the active clone, so its OpenGL capture could not be produced here. The all-form runtime capture, phone-scale legibility review, and physical handset check remain open; this slice does not close `PROJECT_SPEC.md` §12.

The implementation is in the alpha51 candidate. GitHub Actions build and release verification are pending in this checkpoint draft.
