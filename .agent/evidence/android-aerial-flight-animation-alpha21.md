# Android aerial flight cycle review — alpha21 candidate

## Scope

The aerial circuit previously used the base portrait sprite and a five-pixel vertical sine bob. Its sky was a flat gradient with geometric sunbeams and polygon lanes. This increment adds one four-pose flight cycle for each base species and replaces that sky with provenance-tracked illustrated art.

## Android-scale capture

Reviewed four real OpenGL/Godot captures at 800×360 per panel. Each 1600×720 contact sheet shows four successive runtime views for one species and the Amber Beetle rival:

- `.agent/evidence/android-aerial-ember_fox-flight-frames-alpha21-800x360.png`
- `.agent/evidence/android-aerial-moss_badger-flight-frames-alpha21-800x360.png`
- `.agent/evidence/android-aerial-river_otter-flight-frames-alpha21-800x360.png`
- `.agent/evidence/android-aerial-amber_beetle-flight-frames-alpha21-800x360.png`

At this scale, the fox tail and limbs change silhouette; the badger's leafy mantle and paws shift; the otter's legs and tail articulate; and the beetle changes wing and leg pose. All four are distinguishable over time. The racers now occupy separate horizontal positions and are larger than the old static sprites, while course rings and cloud pickups remain visible. The sky valley frames the flight lane, and the HUD retains dark contrast at the top.

## Integration and limits

Flight-frame selection is presentation-only. The existing distance, altitude, energy, collision, course, reward, record, and hitbox rules are unchanged. The four RGB sheets are normalized to 4×543×724 RGBA runtime strips. The 640×360 sky retains 142,527 colors after cover crop, preserving fine cloud, canopy, valley and mountain texture. Provenance and the deterministic local processor record all source/output hashes; raw sheets are excluded from the Android export.

The imagery is still a single course backdrop and four cycles for the base species; this is a focused vertical-slice improvement, not completion of the full `PROJECT_SPEC.md` art matrix. Other modes, evolved forms, animation states and procedural textures still need the same audit. The new sprites are illustrated, softly shaded art rather than a strict low-color pixel-art pass, which remains a broader art-direction consistency item.

## Verification

- `tests/aerial_circuit_smoke.gd`: verifies all four species have four distinct cells, selects every frame, checks the 640×360 background, and preserves simulation distance/time during visual frame selection.
- Existing aerial gameplay checks cover deterministic course setup, altitude, flight energy, rings, thermals, clouds, tucking, rival outcomes, records, idempotent rewards and replay.
- `tools/validate_assets.py`: validates strip dimensions/transparency/frame uniqueness, source/reference/output hashes and rich RGB background provenance.
- Exact-size capture script: `tools/capture_android_aerial_flight_frames.gd`.
