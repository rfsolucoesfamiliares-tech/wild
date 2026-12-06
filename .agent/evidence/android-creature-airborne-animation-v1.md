# Android creature airborne frames — v1

- Four authored transparent airborne sprite strips are integrated in the arena for Ember Fox, Moss Badger, River Otter and Amber Beetle.
- Each 4×1 strip contains 543×724 cells for takeoff anticipation, rising, falling and braced landing. Jump selects frames 0–1; fall cycles frames 2–3; landing displays frame 3.
- Player and rival use the active species strip. Attack, special and hit animation retain priority. Presentation changes do not alter combat state or hitboxes.
- The review sheet `.agent/evidence/animation-roster-contact-sheet-v1.png` now covers all 24 species/state pairs: idle, locomotion, airborne, basic attack, special and hit reaction.
- Sixteen OpenGL captures at 800×360 show each authored airborne frame in the arena for all four species. These are a desktop OpenGL render at Android landscape dimensions, not a physical-device run.
- `tests/arena_attack_visual_smoke.gd`: PASS for transparent cells, distinct full-frame hashes, frame routing for all airborne states, player and rival species selection, attack priority, idle restore and unchanged simulation hashes.
- Android checks: landscape small-screen menu, viewport coverage, virtual touch controls/haptics, pause/navigation, and creature animation all PASS. The touch test now waits for the next physics frame before checking command-log delivery, removing a timing-dependent assertion.
- `tools/validate_assets.py`: PASS (24 provenance-tracked integrated animation strips). `tools/build_animation_contact_sheet.py`: PASS (24 species/state entries).
- Full creature-state coverage remains open: defense/dodge, heavy/recovery/outcomes, exploration and minigames still need visual audit and frame integration; project-wide procedural texture review and physical Android device testing remain open.
