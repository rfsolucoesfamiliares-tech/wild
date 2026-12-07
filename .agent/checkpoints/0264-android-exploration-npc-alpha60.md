# Checkpoint 0264 — Moss Badger merchant movement animation

## Gap

In exploration the Moss Badger merchant wandered by position only while the sprite remained static; its visual scale also made motion hard to read beside the player on a phone.

## Change

- Use the authored four-frame Moss Badger idle and run strips for shop interaction and autonomous wandering.
- Stop merchant movement while the shop is open, then resume deterministic wandering afterward.
- Increase its visual scale from 0.14 to 0.20 for phone-scale legibility without changing simulation or hitboxes.
- Add assertions for four distinct selected frames in both states, scale, interaction stop and resumed wandering.
- Retain exact 800×360 OpenGL/Mesa runtime contact sheets for running and shop-idle states.

## Validation and release

Godot 4.6.1 `exploration_smoke` passed. `tools/validate_assets.py` passed with 128 animation strips, 119 integrated at runtime. The 800×360 runtime sheets were visually reviewed; run poses have distinct leg/body phases and the idle frames remain readable. Actions validation run `47742535732` passed. Release run `47742893975` passed export job `146377968294` and publish job `146378918016`; compiled manifest gate confirmed landscape. [v0.1.0-alpha.60](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.60) APK size 157,430,255 bytes; SHA-256 `71ca27929ca63c9b872c084b734b309336dea1a5f0fba6734272f0fb23ae5620` matched the published checksum and ZIP integrity passed. Local `build/` keeps only alpha60 APK/checksum/manifest.

The game and global PROJECT_SPEC.md §12 audit remain in progress; physical handset validation remains unverified.
