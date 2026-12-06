# 0209 — Android idle animation frames

- Replaced near-static idle loops with distinct generated anatomy-specific poses for four playable species.
- Integrated idle-frame cycling in the presentation adapter without simulation mutation.
- Asset provenance and SHA checks pass; contact sheet includes 44 roster/state strips.
- Runtime captures of all four poses for each species were reviewed in 800×360 Android-landscape view; each 1600×720 sheet arranges four live captures in a 2×2 grid. The capture script asserts the expected runtime frame index and identical simulation hash before each screenshot.
- `tools/validate_assets.py` passes for all 44 runtime-integrated strips and provenance hashes; `git diff --check` passes.
- Actions push/build and release completed; see `.agent/evidence/android-release-v0.1.0-alpha.12.md` and checkpoint 0210.
- Broader species/state completeness, procedural textures and physical-device validation remain open.
