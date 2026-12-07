# Moss Badger merchant movement frames — alpha60

The Moss Badger merchant previously changed position while its sprite remained static. Exploration now uses the anatomy-specific authored four-frame run strip while wandering and the four-frame idle strip during shop interaction. It stops moving while the shop is open. Its visual scale increased from 0.14 to 0.20 so its poses remain readable beside the player on an 800×360 landscape phone viewport; this does not alter movement, hitboxes or deterministic simulation.

## Evidence and validation

- `tests/exploration_smoke.gd` checks the merchant uses authored idle/run strips, selects each of four frames in both states, stops while shopping, resumes wandering, and uses the phone-readable 0.20 visual scale.
- Godot 4.6.1 exploration smoke passed.
- `tools/validate_assets.py` passes with the existing source-tracked Moss Badger strips; they remain part of the 119 runtime-integrated strips.
- Godot 4.7.2/Mesa captured the actual exploration runtime at 800×360. Both four-frame contact sheets were visually reviewed. The run poses show distinct leg/body phases; interaction idle keeps a readable species-specific resting pose. Full screenshots preserve the Android HUD and grove context.

Release details will be recorded after Actions publishes and the downloaded APK is verified. Physical handset and full PROJECT_SPEC.md §12 coverage remain open.

## Android release

Actions validation run `47742535732` passed. Release run `47742893975` passed export job `146377968294` and publish job `146378918016`; its compiled APK manifest gate explicitly confirmed landscape. Release [v0.1.0-alpha.60](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.60) targets commit `e44421fb0739573c1b02a267c77e88a3089f3a09`. The downloaded 157,430,255-byte arm64 APK SHA-256 `71ca27929ca63c9b872c084b734b309336dea1a5f0fba6734272f0fb23ae5620` matched the published checksum; ZIP integrity passed. Local `build/` now retains only the alpha60 APK, checksum and build manifest.
