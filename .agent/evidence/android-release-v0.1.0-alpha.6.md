# Android release v0.1.0-alpha.6

- Source commit: `62742fbfc81c6e621af7cb38c670708bb186d9d1` (includes the four-species locomotion work from `4d26d1039abb84668defe5fc7afaccad8f27c62c` and isolated, bounded Android smoke steps).
- Push build: Actions run [47604907678](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47604907678), success in 1m07s; all five Android UI, touch, pause and animation smokes passed.
- First push run [47603714783](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47603714783) remained in the combined smoke step for about 15 minutes and was cancelled after separating the checks and adding 120-second per-smoke limits. No test failure was reported from that cancelled run.
- Release build/publication: Actions run [47605041678](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47605041678), success; Android arm64 APK export, package/signature checks and prerelease publication passed.
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.6
- APK: Android arm64-v8a debug package, 61,737,515 bytes; 2,868,157 bytes larger than alpha5.
- SHA-256: `e5bdd93459a0a2f72f8a59ab0808aefe7eed6071f9ad5b43a87bdb704b6f00ea`.
- Downloaded from the release; `sha256sum -c ANDROID-SHA256SUMS` and `unzip -t` passed. Actions verified package identity and APK signature.
- No physical-device run was performed.
