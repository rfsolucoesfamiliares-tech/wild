# Android alpha16 release verification

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.16
- Source commit: `21bef570f56bb35286e84a390525104762fba432`
- GitHub Actions push build `47624757746`: PASS.
- GitHub Actions Android release build `47624924137`, publish job `146004529460`: PASS.
- APK: Android arm64-v8a debug-signed test package, 94,622,672 bytes.
- SHA-256: `addc322f8ccf355c83163385fb1ab3ce78b752dcf60e2017544eeb9807bc2b03`.
- Downloaded release assets; `sha256sum -c` and `unzip -t` passed. The workflow verified package ID and APK signature.
- APK and its checksum/manifest are retained under ignored `build/` locally. This is a test APK; no physical-device test is claimed.
- Alpha16 adds species-specific idle/run strips to exploration for the four base species. The overall animation/texture Goal remains active; see `.agent/evidence/android-exploration-run-frames-alpha16.md`.
