# Checkpoint 0195 — Android animation frame audit

- Confirmed the gap: arena walking/running uses transform-only motion while Sprite2D frame remains 0. Existing attack strips and idle breathing exist but do not solve locomotion variety.
- Generated a species-consistent Ember Fox four-frame run cycle (543×724 cells, transparent), added provenance and distinct-frame pixel-difference evidence.
- Integrated run/MOVE sprite frame selection into the presentation-only attack animation adapter with separate tracking and idle restoration; combat simulation remains isolated.
- Godot 4.6.1 import and frame-switch smoke pass; four frames are pairwise distinct, idle restore works, arena simulation hash remains unchanged, and `arena_smoke` passes. Android small-screen, controls, pause and audio regressions pass. Captured/inspected the game at 800×360: `.agent/evidence/android-ember-fox-run-cycle-800x360.png`. Physical handset testing is not claimed.
- Pending: compile and publish alpha5 through Actions.
- Current scope is a representative slice. Broader species, walk cycles and animation states remain open and are not being marked complete.
