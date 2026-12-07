# Android exploration HUD — alpha54

- Reviewed the exact 800×360 exploration capture from the `main` code at commit `9cb615c14b76583f17ef78ddc68a05c01dc816da` in the isolated desktop session.
- The expanded creature/status panel and compact four-line controls are legible at phone scale; the Ember Fox remains visible below the panel. The AUDIO control stays in the upper-right with clear separation from the left HUD. The rendered view is landscape and the HUD does not overlap the creature.
- Focused exploration smoke and the Android Actions run both passed. Actions run `47723231598` exported the Android APK and passed the small-screen HUD test plus the compiled `AndroidManifest.xml` landscape gate.
- Actions release run `47723717880` passed export job `146317041262` and publish job `146318067846`, producing [v0.1.0-alpha.54](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.54).
- Downloaded APK: 155,794,504 bytes. SHA-256 `61525ff98224eaf1088f16814a881c92d7fa310d42fc665915ac90d3038c72ef`; published checksum matched and `unzip -t` passed. Build manifest identifies Godot 4.6.1, Android arm64-v8a and `orientation=landscape`.
- Orientation is fixed in both `project.godot` (`window/handheld/orientation=0`, `SCREEN_LANDSCAPE`) and `export_presets.cfg` (`screen/orientation=0`). The workflow rejects the build unless the exported APK manifest explicitly declares landscape.
- APK retained locally at `build/anima-wilds-android-debug.apk`; only the latest APK, checksum and build manifest remain in `build/`. The temporary verification download was removed.
- Physical handset behavior is still unverified. The global species/form/state/mode and procedural-texture audit in `PROJECT_SPEC.md` §12 remains active.
