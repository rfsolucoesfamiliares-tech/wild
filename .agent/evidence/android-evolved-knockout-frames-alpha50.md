# Evolved knockout frames — alpha50

Four generated and provenance-recorded v2 sheets replace the too-similar final knockout poses from alpha48. At runtime, Cindercrest, Bramblefort, Tidecrest and Auricrystal each select four distinct authored frames. Every sequence changes body angle, limb arrangement and silhouette through stagger, collapse/impact and final rest, using each form's characteristic tail, webbed paws or shell/crest anatomy.

- `arena-recovery-visual-smoke` passed on Godot 4.6.1; it verifies four transparent/distinct frames for all four evolutions, frame selection, HUD low-pose behavior and unchanged simulation hashes.
- `tools/validate_assets.py` passed: 126 creature-animation strips, 117 runtime-integrated, valid source/runtime hashes and transparency.
- Runtime OpenGL capture script passed on Godot 4.7.2/Mesa at 640×360 landscape for all four evolutions. The four generated sheets were displayed together and reviewed at phone-sized viewport scale. Pose transitions were visible without rotation/scale-only motion. The Cindercrest tail settles behind the body; Bramblefort collapses under its mantle; Tidecrest lands with its webbed limbs and segmented tail splayed; Auricrystal tips its shell and tucks its legs.
- Capture PNGs were written to the isolated desktop clone at `/tmp/wild-alpha50-capture/.agent/evidence/` with filenames still carrying the capture script's alpha48 suffix. That filesystem is separate from the repository workspace, so the PNGs were reviewed but not retained in this commit. This is a documented evidence-retention gap.
- HUD copy remains small at 640×360 and full §12 coverage of species, states, game modes and procedural texture quality remains open. No physical-handset claim is made.
- Android Actions build/release and compiled landscape manifest verification: `.agent/evidence/android-landscape-preset-alpha50.md`.
