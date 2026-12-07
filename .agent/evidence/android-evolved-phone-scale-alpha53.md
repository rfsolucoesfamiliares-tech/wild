# Evolved phone-scale sprite readability — alpha53 candidate

## Change

Tidecrest and Auricrystal were difficult to read at the full 800x360 landscape viewport. Exploration now applies a 1.3x visual-only scale multiplier to these two evolved forms. Frame selection remains anatomy-specific; hitboxes, progression, movement and simulation are unchanged.

## Runtime review

Godot 4.7.2/Mesa rendered the running game at exact 800x360. Revised idle and run sheets were reviewed for both forms:

- `.agent/evidence/android-tidecrest-exploration-idle-frames-800x360.png`
- `.agent/evidence/android-tidecrest-exploration-run-frames-800x360.png`
- `.agent/evidence/android-auricrystal-exploration-idle-frames-800x360.png`
- `.agent/evidence/android-auricrystal-exploration-run-frames-800x360.png`

Both creatures are more distinguishable at phone scale. Their four poses remain visibly varied and do not overlap the exploration HUD. This is desktop-rendered Android landscape evidence, not a physical handset test.

## Validation

- Godot 4.7.2 `tests/exploration_smoke.gd`: PASS; exact scale assertions, all four evolved idle/run frames, idle restoration.
- GitHub Actions run `47720607359`: PASS; Android screen layout, landscape orientation, touch, pause/navigation, animation, asset provenance, APK export, signature and compiled landscape manifest.
- Capture evidence commit `ceda4c6` triggered Actions run `47721669012`, which passed.
- Actions release run `47722035056` published [v0.1.0-alpha.53](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.53). The APK manifest gate passed with orientation landscape; the downloaded 155,794,504-byte APK matched SHA-256 `e376b5fae2b41ee65c52b3e8afa87f593e8fcf3ba2f1898216646d3ea65e302b`, and ZIP integrity passed.
- `PROJECT_SPEC.md` section 12 remains open for the complete species/state/mode audit and physical handset validation.
