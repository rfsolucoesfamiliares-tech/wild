# 0211 — Android heavy attack frames

- Added four anatomy-specific heavy-attack strips, each with four distinct frames for load-up, launch, impact, and recovery. Runtime selects them for player and rival heavy attacks; basic/special/hit priorities remain unchanged.
- Added frame hash/dimension/transparency and phase selection checks; simulation hashes stay unchanged. Local Godot smoke passed for all four species and player/rival selection.
- `tools/validate_assets.py` passes for 48 runtime-integrated creature animation strips. Animation review contact sheet and live 800×360 Android-landscape arena captures were inspected.
- GitHub Actions push 47619278411 and export/release 47619437583 passed; release evidence is `.agent/evidence/android-release-v0.1.0-alpha.13.md` (checkpoint 0212).
- Remaining: all other priority state/family coverage, texture audit beyond these character materials, and physical Android device performance.
