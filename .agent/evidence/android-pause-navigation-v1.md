# Android pause and navigation v1 — local verification

- Godot 4.6.1 focused smoke: `tests/android_pause_navigation_smoke.gd` — PASS.
- Touching the on-screen pause affordance pauses the offline arena; Resume restores processing. The Sound action opens the existing audio mixer above the still-paused game; Back closes it and returns to pause.
- Android system Back/Escape pauses/resumes through the shared overlay and closes the sound subpanel first.
- Pause affordance and panel action target bounds are checked at 800×360 and 720×320 landscape.
- Arena creature progression snapshot and selected creature remain unchanged across pause/resume.
- Exploration and offline minigame routes pause; return to main menu clears the pause state. Minigame Resume keeps the same active scene.
- Existing `android_touch_controls_smoke.gd` and Android mobile screen coverage smoke: PASS. Reproducible output is stored in `.agent/logs/android-pause-navigation-smoke.log`, `.agent/logs/android-touch-controls-smoke.log`, `.agent/logs/android-mobile-screen-coverage-smoke.log` and `.agent/logs/audio-settings-smoke.log`.
- Offline/network `Network*` scenes are excluded from whole-tree pause so multiplayer simulation is not stopped locally without a protocol-level pause.
- Physical Android hardware, system Back mapping on multiple OEMs and haptic motor remain untested. GitHub Actions Android export/release evidence is added after its run succeeds.
