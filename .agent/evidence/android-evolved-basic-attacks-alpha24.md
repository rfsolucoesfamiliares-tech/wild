# Arena attacks for evolved forms — Android alpha24

## Scope

- Added four anatomy-specific basic attack drawings for Cindercrest (bite lunge) and Bramblefort (shoulder ram).
- Combat presentation keeps the evolved artwork and uses the evolved attack strips for basic attacks. Heavy attacks, specials, hit reactions, defense, recovery and results still lack evolved-specific strips; those actions preserve the evolved base illustration rather than falling back to base-species attack art.
- No simulation, hitbox, timing, or random-state behavior was changed.

## Verification

- `arena_attack_visual_smoke.gd`: PASS. Checks 4 distinct 543×724 frames for each evolution, action-frame selection, restoration/priority and unchanged simulation hashes.
- `tools/validate_assets.py`: PASS, including provenance hashes; 65 creature animation strips, 64 runtime-integrated.
- Runtime capture: Mesa OpenGL, native landscape viewport 640×360. Each contact sheet contains the four actual arena viewport frames (2×2). Both species show anatomy-specific windup, contact and recovery poses at phone scale. HUD remains in frame and no capture assertion failed.
  - [Cindercrest](android-cindercrest-basic-attack-640x360.png)
  - [Bramblefort](android-bramblefort-basic-attack-640x360.png)
- Source pose sheets and runtime strip images have separate provenance entries. Raw sheets are not runtime textures.

## Remaining audit gaps

This is a vertical slice, not approval of `PROJECT_SPEC.md` §12. Evolved heavy/special/defense/hit/knockdown/recovery/result states, Tidecrest/Auricrystal coverage, remaining species-state combinations, procedural texture quality across modes, and physical-device Android review remain open. Keep `android.animation_texture_audit_v2` in progress.
