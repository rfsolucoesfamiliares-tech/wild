# Checkpoint 0192 — Android small-screen menu and settings coverage

- Owner-prioritized Android-only Goal remains active.
- Fixed the audio settings overlay: it now uses a viewport-sized Control root, centers on the visible viewport, scrolls its settings content, and offers a 44 px on-screen close button instead of requiring F2.
- Increased main menu destinations to 28 px; the collection entry and dialogue actions are larger. Control remap and arena settings use 44 px rows; arena remap panel centers and resizes for short landscapes.
- Enabled explicit Android touch-to-GUI button routing.
- Added a landscape screen-coverage smoke for settings/audio/remapping/support/community/new-world, minigame grid, creature collection, arena controls, touch-safe areas, and target bounds at requested 800×360 and 720×320 viewports.
- Godot 4.6.1 focused Android, audio, arena and menu smokes pass. The full `make test` passed before the final responsive arena panel extension; those affected smokes passed afterward.
- The current project has no pause menu. Real handset notch/safe-inset and haptic behavior remain unverified.
- Actions run `47597984198` passed the new mobile-screen smoke and touch-control checks, exported and validated the APK, and published `v0.1.0-alpha.3`. Downloaded checksum and ZIP checks pass; hash and assets are recorded in the release evidence.
- Current task: `android.in_game_pause_navigation_v1`, a touch-first resume/return flow because the app currently has no in-game pause menu.
