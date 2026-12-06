# Android small-screen screen coverage — local validation

- Tested Godot 4.6.1 viewports requested at 800×360 and 720×320 landscape.
- Main menu settings, sound mixer, keyboard/gamepad remapping, support, community-server form and new-world confirmation panels are checked for nonzero, in-viewport bounds. The same checks cover minigame destinations, creature selection and the arena controls panel.
- GUI touch-to-button routing is enabled explicitly through `input_devices/pointing/emulate_mouse_from_touch`. Settings dialogs now have a visible sound close action; remapping and arena control bindings, audio sliders and modal actions meet 44 px minimum touch targets. Main navigation buttons are 28 px and remain within the fixed card.
- Audio controls and the arena remapping panel center inside the live viewport. Scroll areas keep large binding targets reachable at short landscape heights.
- The virtual joystick and all six command areas were checked against the runtime display-safe rectangle returned by `DisplayServer.get_display_safe_area()`; haptic/touch routing smoke still passes.
- `make test` passed before the final panel/responsive additions; focused Android small-screen, settings, arena, touch and main-menu smokes passed after them.
- The project currently has no in-game pause menu. Hardware notches and physical touch/haptics were not tested on a handset/emulator; headless safe-area checks use the runtime-reported rectangle.
- GitHub Actions run `47597984198` passed both Android screen/control smokes, exported/validated the arm64 APK and published `v0.1.0-alpha.3`. The downloaded APK checksum and ZIP integrity passed.
