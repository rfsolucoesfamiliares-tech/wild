# Checkpoint 0258 — Android HUD alpha54 and landscape release

The exploration HUD was reviewed from an 800×360 landscape runtime capture after the alpha54 HUD change. Text, creature status and AUDIO placement are readable, and the creature remains unobscured. Android Actions run `47723231598` passed the game and small-screen checks and explicitly inspected the compiled APK manifest for landscape orientation. Release Actions run `47723717880` passed export job `146317041262` and publish job `146318067846`. Release `v0.1.0-alpha.54` has an arm64 APK whose published SHA-256 (`61525ff98224eaf1088f16814a881c92d7fa310d42fc665915ac90d3038c72ef`) and ZIP integrity were verified after download.

Both the Godot project setting and Android export preset explicitly select landscape; the release workflow gates publication on the compiled manifest. The latest APK/checksum/manifest are retained in `build/` and the temporary download is removed.

Open: physical Android handset orientation/UI review and full `PROJECT_SPEC.md` §12 species/form/state/mode and procedural-texture coverage. Continue the animation/texture audit.
