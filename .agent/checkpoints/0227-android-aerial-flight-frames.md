# Checkpoint 0227 — aerial flight art and Android alpha21

**Goal:** Active, Android-only Wilds development. Keep `PROJECT_SPEC.md` acceptance open, especially the high-priority audit of varied species/state animation frames and authored textures.

**Candidate:** four generated flight cycles (Ember Fox, Moss Badger, River Otter, Amber Beetle) integrated into the aerial circuit, plus a rich valley sky background. The old position-only flight bob remains only as small secondary motion; frame changes drive visible animation. Gameplay simulation and deterministic course logic are untouched.

**Review:** four OpenGL contact sheets were captured at 800×360 per view and inspected. The cycle frames are visibly varied, racers are separated/enlarged, and the course background reads clearly. Remaining visual limits are documented in `.agent/evidence/android-aerial-flight-animation-alpha21.md`.

**Local checks:** `aerial_circuit_smoke.gd` and `tools/validate_assets.py` pass. The Actions workflow now includes the aerial smoke and its default release tag is `v0.1.0-alpha.21`.

**Next:** `git diff --check`, push to `main`, resolve any Actions failures, dispatch Android arm64 export and publish `v0.1.0-alpha.21`, download/verify APK and release asset inclusion, update evidence/state, then remove `.godot` and temporary caches. Keep the broad Goal active.
