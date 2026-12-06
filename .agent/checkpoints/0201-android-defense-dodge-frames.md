# Checkpoint 0201 — Android defense and dodge frames

- Added per-species four-frame guard and dodge strips and integrated state-based frame selection for the player and rival.
- Added assertions for transparent cells, unique frame content, player/rival strip selection, action priority, idle restore and unchanged deterministic combat hashes.
- Reviewed 32 frame captures in eight OpenGL arena sheets at 800×360. Several pose silhouettes still need art refinement at phone scale, so this checkpoint closes only the first defense/dodge slice.
- Focused Android UX and animation smoke tests pass; asset validation passes for all 32 runtime-integrated strips.
- Next: recovery and outcomes, broader state/species coverage, texture audit and further phone-scale visual review. Publish this compiling version through Actions as `v0.1.0-alpha.8`.
