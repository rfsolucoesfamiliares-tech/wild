# Android release v0.1.0-alpha.25

Release: [v0.1.0-alpha.25](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.25)

- Source commit: `4e22a2cb2d491e2cecf241b41be9d7157cfdf861`.
- Push CI: [Actions 47645060560](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47645060560), success; all Android screen, touch, pause, animation and asset checks passed; export job `146067975688`.
- Build/release: [Actions 47645229945](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47645229945), success; export job `146068511457`, publish job `146069029471`.
- Pre-release artifact: arm64 debug-signed Android test APK, 104,039,272 bytes.
- SHA-256: `9208f08e7aa084ec412e6c50f92a0335783324d7e94d3552f3d69777b185fe28`.
- Downloaded release checksum passed; `unzip -t` reported no compressed-data errors. Workflow completed package ID (`com.rfsolucoesfamiliares.animawilds`) and `apksigner verify` checks successfully.
- Android sparse resource bundle includes both evolved heavy-attack strips. Raw heavy-attack source sheets are excluded from exported textures.
- Local `build/` keeps only this APK, `ANDROID-SHA256SUMS` and `ANDROID-BUILD-MANIFEST.txt`.

The release adds evolved heavy-attack animation only. `PROJECT_SPEC.md` §12 remains open.
