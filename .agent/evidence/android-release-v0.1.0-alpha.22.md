# Android release v0.1.0-alpha.22

Release: [v0.1.0-alpha.22](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.22)

- Source commit: `20d7ed79a4bcae3c9e29d00aa42b90c07028d861`.
- Push build and full CI: [Actions 47638562334](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47638562334), success.
- Android export and release: [Actions 47638714330](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47638714330), success. Export job `146047903151`, publish job `146048440128`.
- Artifact: Android arm64 debug test APK, 98,085,380 bytes.
- SHA-256: `3cfcad91e6eb1d0ed8c4c7c49fae31fbf6c03eafcfb5fe00144476aec5c8d8a3`.
- Actions verified package ID `com.rfsolucoesfamiliares.animawilds`, debug APK signature and archive. Downloaded APK checksum matches the release checksum file; local ZIP integrity passes.
- All four obstacle sprites and the obstacle background are packaged as imported textures. Raw obstacle/background source sheets are excluded from the APK.
- Local `build/` contains only the latest APK, SHA-256 file and build manifest.

The release adds seven four-frame course animation states across the four base species, richer woodland track art and a larger HUD. This does not complete the global animation/texture audit: evolved forms, other combat states and a physical Android device still need review.
