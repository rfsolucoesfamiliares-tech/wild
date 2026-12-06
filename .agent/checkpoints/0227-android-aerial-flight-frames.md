# Checkpoint 0227 — aerial flight art and Android alpha21

**Goal:** Active, Android-only Wilds development. Keep `PROJECT_SPEC.md` acceptance open, especially the high-priority audit of varied species/state animation frames and authored textures.

**Delivered:** four generated flight cycles (Ember Fox, Moss Badger, River Otter, Amber Beetle) integrated into the aerial circuit, plus a rich valley sky background. Frame changes drive visible animation; the old position bob is only secondary motion. Gameplay simulation and deterministic course logic remain untouched.

**Review:** four OpenGL contact sheets were captured at 800×360 per view and inspected. The cycle frames are visibly varied, racers are separated/enlarged, and the course background reads clearly. Remaining visual limits are documented in `.agent/evidence/android-aerial-flight-animation-alpha21.md`.

**Verification:** `aerial_circuit_smoke.gd`, the CI Android UI/gameplay/animation suite and `tools/validate_assets.py` pass. Push run `47635386671`; Android export/release run `47635577443`; jobs `146037838542` and `146038303281` succeeded. Release `v0.1.0-alpha.21` APK downloaded, SHA-256/ZIP/signature checked, new resources included and raw sources excluded. Release record: `.agent/evidence/android-release-v0.1.0-alpha.21.md`.

**Next:** keep the broad art/animation audit running through `PROJECT_SPEC.md`; the current remaining scope includes other species/forms/states/modes and texture quality. Local `build/` contains only the latest APK/checksum/manifest. The 87 MiB canonical and 76 MiB render-copy `.godot` caches, temporary XDG caches, downloaded APK copy and visual-review montages were removed after verification.
