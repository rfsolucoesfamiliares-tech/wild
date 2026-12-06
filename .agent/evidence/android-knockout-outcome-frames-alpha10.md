# Android knockout and match outcome frames — alpha10 work

## Specification audit

`PROJECT_SPEC.md` §12 already listed knockout, victory and defeat among a global set of required states and §7 required hybrid animation plus anatomy and frame validation. It did not require every species/state pair to use distinct drawn poses, nor explicitly reject position/rotation/scale changes as substitutes for frames. The revised §12 now states this acceptance gate, requires per-species visual review at Android phone scale, and requires procedural textures to be elevated when they lack a defined finish. The priority Android addendum records landscape, small-screen menus, tactile controls and Actions APK releases.

## Delivered in this increment

- Four anatomy-specific 4-frame knockout strips and four 4-frame victory/defeat strips, fully integrated in the arena presentation layer.
- Losing fighter plays a staged KO strip before the authored defeat loop; winner uses its own two-frame victory loop. Sprite transforms remain stable for authored KO art.
- The match-end timer and win-side selection affect presentation only; deterministic combat-state hash remains unchanged in smoke coverage. Hitboxes and simulation timing were not modified.
- `tests/arena_attack_visual_smoke.gd` checks dimensions, alpha transparency, distinct hashes for all four frames, player/rival selection, result poses, idle restoration and simulation hash isolation.
- `.agent/evidence/android-animation-review-alpha10.png` and sidecar present 44 strips across four roster species and 11 action states. Runtime capture sheets `android-{species}-knockout-outcome-frames-800x360.png` show winner and KO/defeat poses inside the running Android-landscape-scaled arena.

## Review notes and open gaps

At 800×360, the species poses remain distinguishable and match their anatomy. The arena mode labels at the top overlap/compress at this viewport in the alpha10 capture; this historical Android HUD defect was fixed and re-captured for alpha11 (`android-small-screen-arena-hud-alpha11.md`). The contact sheet covers only the four playable roster species, not the broader species families/archetypes in the complete project spec. Idle, movement, combat and outcome strips do not complete unimplemented interaction/rest/transformation/evolution and applicable swim/flight coverage. Procedural environment textures still require their own quality audit and evidence. No physical Android device/haptic test is claimed.

## Local verification

- `arena_attack_visual_smoke`: PASS; the simulation hash remained identical through presentation-only frame choices.
- `validate_assets.py`: PASS; 44 animation strips and manifest hashes validated.
- `validate_content.py`: PASS.
- Contact sheet builder: PASS, 44 species/state strips, SHA-256 `77fda59cd220554135f93c779939dafada6e108285d782691753b588e3a9326f`.
- Live 800×360 OpenGL runtime capture: PASS for all four species (see PNGs).
- Alpha10 was later validated and published by Actions as v0.1.0-alpha.10; see `android-release-v0.1.0-alpha.10.md`.
