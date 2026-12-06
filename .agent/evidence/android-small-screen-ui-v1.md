# Android landscape menus — implementation check

- Project orientation stays landscape; viewport uses `expand` to preserve a 640×360 logical design while exposing wider phone space.
- Main menu, minigames hub and creature collection center their primary panels in wider landscape viewports. Menu buttons and settings/remap text use larger touch targets and fonts.
- Graphical captures at 800×360 were reviewed for the main menu, minigames hub and collection: no clipping, with content centered and visible.
- `tests/android_small_screen_ui_smoke.gd`: PASS at 800×360 (main menu, credits, minigames hub and collection bounds/touch targets).
- `tests/main_menu_smoke.gd`: PASS (full route regression).
- Device-specific handset/emulator testing remains separate from this desktop layout smoke; Actions Android APK export is pending.
