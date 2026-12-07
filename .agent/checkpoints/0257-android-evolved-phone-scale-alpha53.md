# Checkpoint 0257 — Android evolved phone-scale readability

- Increased only the exploration sprite rendering scale by 1.3x for evolved Tidecrest and Auricrystal after 800x360 runtime sheets showed those low-profile forms were too small. Hitboxes, movement, progression, simulation and orientation settings are unchanged.
- Godot 4.7.2 `tests/exploration_smoke.gd` passes exact per-form scale assertions and all evolved idle/run frame checks.
- Godot 4.7.2/Mesa capture passed for runtime at exact 800x360; four revised Tidecrest/Auricrystal idle/run sheets were visually reviewed. The creatures are more legible and poses remain distinct without HUD overlap. No physical handset test was performed.
- Actions run `47720607359` passed the Android landscape-manifest gate and full configured smokes; capture commit `ceda4c6` passed in run `47721669012`.
- Actions release run `47722035056` published [v0.1.0-alpha.53](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.53). The compiled manifest explicitly forces landscape. Downloaded 155,794,504-byte APK checksum/ZIP verification passed; SHA-256 `e376b5fae2b41ee65c52b3e8afa87f593e8fcf3ba2f1898216646d3ea65e302b`.
- Broader `PROJECT_SPEC.md` §12 species/state/mode and physical handset checks remain open.
