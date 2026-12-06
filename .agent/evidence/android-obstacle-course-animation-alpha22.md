# Android obstacle course animation and art — alpha22

## Scope audited

`PROJECT_SPEC.md` §12 treats frame variation as an per species/anatomy requirement: pose changes must be legible in authored frames, and transforms alone do not count. This update audits the obstacle course at the project's Android landscape viewport (640×360).

The existing four-frame idle, run, airborne, dodge, landing, match-outcome and knockout strips are now selected in the obstacle course for each base species: Ember Fox, Moss Badger, River Otter and Amber Beetle. Jump, duck and landing still use the existing deterministic course timers and collision rules. Animation time and sprite choice are visual-only.

The course now uses a newly authored, richly textured 640×360 woodland track background and four species-independent obstacle illustrations (fallen log, leafy branch, mossy boulder, berries). A procedural chasm has a layered irregular rim and interior shading. The rival is moved into a clear part of the track and given a subtle floor contrast; lane positions spread across the mobile viewport. HUD text sizes were raised to 12–14 px and the panel was enlarged to improve small-screen legibility.

## Visual review

Four OpenGL/Mesa captures were rendered at exactly 640×360 and assembled into 3×3 contact sheets. The seven inspected states in each sheet are idle, run, airborne, dodge, landing, match outcome and knockout; the remaining two cells are intentionally blank. Each species shows its own strip art, the frames change shape/pose, the rival and all four authored obstacle types are visible, and the HUD remains readable at native viewport scale.

- [Ember Fox contact sheet](android-obstacle-ember_fox-states-alpha22-640x360.png)
- [Moss Badger contact sheet](android-obstacle-moss_badger-states-alpha22-640x360.png)
- [River Otter contact sheet](android-obstacle-river_otter-states-alpha22-640x360.png)
- [Amber Beetle contact sheet](android-obstacle-amber_beetle-states-alpha22-640x360.png)

## Verification

- `tests/obstacle_course_smoke.gd`: PASS; course rules, lane hazards, stamina, rivalry, results, records, replay, and reward idempotency.
- `tools/validate_assets.py`: PASS; 4 authored obstacle sprites and provenance hashes included.
- OpenGL capture script: PASS; four species × seven states, exact 640×360 viewports.
- Simulation determinism remains unchanged; visual animation fields are not part of the course state hash.

## Remaining gaps

This is a focused obstacle-course slice, not completion of §12. Evolved forms are not covered by this course matrix. Attack variants, defense, damage, stun, knockdown, recovery, channeling, transformation, evolution, interaction and rest still need per-species review across the appropriate modes. The chasm remains procedural and simpler than the four illustrated hazards. Device-specific review on a physical Android phone is still pending. Keep the global animation and texture audit open.
