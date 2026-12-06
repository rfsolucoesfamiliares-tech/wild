# Android heavy attack animation — alpha13

The four base species now use dedicated heavy-attack artwork with four distinct drawings instead of relying on the normal attack strip plus body scaling and rotation. Each action has anatomy-specific loading, launch, impact, and recovery poses. The adapter only selects rendered sprite frames; the combat sim and hitboxes are unchanged. Normal attacks, specials, hits, and match outcomes retain their priority.

- `.agent/evidence/android-heavy-attack-review-alpha13.png` and JSON: 48 integrated species/state strips reviewed in the animation contact sheet.
- `.agent/evidence/android-{ember_fox,moss_badger,river_otter,amber_beetle}-heavy-attack-frames-800x360.png`: four live 800×360 game captures per species, arranged 2×2; frame selector and simulation-hash assertions passed.
- `tests/arena_attack_visual_smoke.gd` checks 4-frame dimensions, alpha transparency, frame-image hashes, every player species phase, rival species selection, and unchanged simulation hashes.
- `tools/validate_assets.py`: PASS for 48 runtime-integrated strips and provenance hashes.
- Added compressed source art totals 4,658,285 bytes; raw imported RGBA allocation is approximately 24 MiB across four 2172×724 strips. Physical Android memory/runtime measurement remains open.

The overall acceptance gate in `PROJECT_SPEC.md` §12 remains open: this slice covers only heavy attacks for four species. Other priority states/families and procedural environmental textures still need work and phone-scale review.
