# Release Android v0.1.0-alpha.15

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.15
- Commit: `15e3e138f5479d67f39a3f47edf3a48ebfe13498`.
- Actions push build `47623194780` — PASS, including small-screen UI, viewport/touch/pause, animation and background smokes, Android arm64 export, APK/package/signature checks and artifact upload.
- Actions release build `47623343627` — PASS; publish job `145999570401` — PASS.
- APK: arm64-v8a debug-signed test APK, 94,618,367 bytes; SHA-256 `be817f07c3d532827ff17d1eae0495dc9463bf26ae9a0fc345181c98e4cb702f`.
- APK downloaded from release, verified against `ANDROID-SHA256SUMS`, and `unzip -t` passed. Same APK/SHA/manifest retained in local ignored `build/`; no build output is committed.
- Visual evidence: Rootstone arena capture and corrected alpha14 landing captures are exact 800×360; texture/provenance/runtime review in `.agent/evidence/android-arena-texture-alpha15.md`.
- Goal remains active: broader procedural textures, additional species/screens/modes, visual families and physical Android validation are unfinished.
