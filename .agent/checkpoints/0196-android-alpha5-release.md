# Checkpoint 0196 — Android alpha5 and frame-animation slice

Published Android prerelease `v0.1.0-alpha.5` from commit `801ffd93694fd06d0c3ce97a41051d118357c382`.

- Push Actions run 47601199952 succeeded.
- Build and release Actions run 47601325165 succeeded, including Android small-screen smoke, arm64 APK export, and release publication.
- APK: `build/anima-wilds-android-debug.apk`, 58,869,358 bytes; SHA-256 `5e55cf12754505a9fa52c223fd26d97853c3490ca5c346dc02e1a2dab056c70d`.
- Downloaded release APK checksum and ZIP integrity verified. Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.5
- The four-pose Ember Fox MOVE/RUN sprite cycle is runtime integrated and visually reviewed at 800x360. Regression smokes for arena, mobile layout, touch controls, pause/navigation, and audio passed before the Actions build.
- The representative visual-slice task is complete. Broader coverage remains open: other species and required animation states, and weak procedural textures. Next task is `android.creature_sprite_frame_roster_v1`; the overall Goal remains active and Android-only.
- No physical Android device was available for validation.
