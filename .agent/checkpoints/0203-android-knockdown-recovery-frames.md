# Checkpoint 0203 — Android knockdown and recovery frames

- Added four anatomy-specific 4×1 strips. Frame 0 depicts the knockdown; frames 1–3 animate the get-up sequence. Runtime frame selection covers both player and rival using the deterministic knockdown/recovery timers.
- Removed the idle sprite squash and flattening from these presentation states so the authored poses carry the action. Gameplay timers, simulation hashes and hitboxes are unchanged.
- Inspected 16 live frames across four 800×360 landscape arena captures. The recovery-aware animation smoke and asset/provenance validator pass; the roster contact sheet now contains 36 integrated strips.
- Next: use Actions to compile and publish Android alpha9, then continue the remaining PROJECT_SPEC animation states and texture review.
