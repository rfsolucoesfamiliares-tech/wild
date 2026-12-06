# Checkpoint 0228 — obstacle course frames and mobile art

**Goal:** continue Android-only Wilds development. `PROJECT_SPEC.md` §12 animation/art gate remains open.

**Implemented:** obstacle course now selects the existing per-species four-frame idle/run/airborne/dodge/landing/match-outcome/knockout strips for four base species. Added a textured 640×360 woodland background, four authored obstacle illustrations, improved lane/rival separation, and a larger mobile HUD. Course rules and collision distances are unchanged.

**Review:** four OpenGL contact sheets at the actual 640×360 viewport are in `.agent/evidence/android-obstacle-course-animation-alpha22.md`. Seven states per species and the obstacles/rival are visible. The procedural chasm remains simpler than the other art; physical handset and evolved forms remain uncovered.

**Verification:** obstacle course smoke, art/provenance validator and native-size capture passed. Next: commit/push, verify GitHub Actions, publish Android APK release `v0.1.0-alpha.22`, inspect APK resources/checksum/signature, keep only the latest local APK/checksum/manifest, then continue the global §12 audit.

**Release:** `v0.1.0-alpha.22` published after successful Actions `47638562334` and `47638714330`. Downloaded APK arm64 (98,085,380 bytes), SHA-256 and ZIP match; Actions verified package ID and signature. See `.agent/evidence/android-release-v0.1.0-alpha.22.md`. The broad goal remains active.
