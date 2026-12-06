# Evolved heavy attacks — Android alpha25

## Scope

- Added four fully drawn heavy-attack poses for Cindercrest (tail-flame sweep) and Bramblefort (rootstone shoulder ram).
- Evolved heavy attacks now select their own frame strips in the arena. Basic attacks and the existing evolved idle/run presentation remain intact.
- Attack timers, combat state, hitboxes, movement rules and deterministic simulation hashes are unchanged.

## Verification

- `arena_attack_visual_smoke.gd`: PASS. Confirms four distinct 543×724 frames per evolved form, timing selects all four heavy-action frames, and simulation hashes remain unchanged.
- `tools/validate_assets.py`: PASS, including frame uniqueness, alpha and provenance hashes; 67 creature strips, 66 runtime-integrated.
- Runtime captures: Mesa OpenGL, native landscape 640×360. Each image is a 2×2 contact sheet of four actual arena viewport frames. The evolved creature and HUD remain in frame; Cindercrest's tail sweep and Bramblefort's low charge, shoulder drive and recovery are visible at phone scale.
  - [Cindercrest](android-cindercrest-heavy-attack-640x360.png)
  - [Bramblefort](android-bramblefort-heavy-attack-640x360.png)
- Strips use the same four-frame 543×724 cell size as existing evolved art; raw source atlases have provenance and are not runtime textures.

## Remaining audit gaps

This is a vertical slice only. Evolved special attacks, defense, hit reaction, knockdown/recovery/results, Tidecrest/Auricrystal, the remaining species-state combinations, procedural texture quality across modes and physical-device Android review remain open. Keep `android.animation_texture_audit_v2` in progress.

## Release

`v0.1.0-alpha.25` was compiled and published by GitHub Actions; the downloaded APK passed SHA-256 and ZIP validation. Release details: `.agent/evidence/android-release-v0.1.0-alpha.25.md`.
