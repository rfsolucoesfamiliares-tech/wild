# Android release v0.1.0-alpha.24

Release: [v0.1.0-alpha.24](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.24)

- Source commit: `126dcb0e7401aa358871750032464b4cc205c65f`.
- Push CI: [Actions 47643593969](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47643593969), success; all Android screen, touch, pause, animation and asset checks passed; export job `146063289150`.
- Build/release: [Actions 47643785450](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47643785450), success; export job `146063933392`, publish job `146064468083`.
- Pre-release artifact: arm64 debug-signed Android test APK, 101,916,787 bytes.
- SHA-256: `203cf050dc5c61efe6242eb5e40c9e537596147891f6c0b0e83aa5e7c7fba228`.
- Downloaded release checksum passed. `unzip -t` reported no compressed-data errors. Workflow completed the package ID check (`com.rfsolucoesfamiliares.animawilds`) and `apksigner verify` successfully.
- The Android resource bundle contains the Cindercrest and Bramblefort attack strips; the raw source sheets are excluded from exported textures.
- Local `build/` keeps only this APK, `ANDROID-SHA256SUMS` and `ANDROID-BUILD-MANIFEST.txt`.

The release adds evolved basic-attack animation only. The wider `PROJECT_SPEC.md` §12 visual gate remains open.
