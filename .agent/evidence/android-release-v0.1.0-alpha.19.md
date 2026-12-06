# Release Android alpha19 — quadros de nado

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.19
- Source commit: `9e0d9a82d975fcab9a59eb140fa627b3ac9cd32b`
- Actions push smoke/export: run `47631534227` — success.
- Actions export and release: run `47631712614` — success; export job `146025543837`, publish job `146025973789`.
- APK arm64: `anima-wilds-android-debug.apk`, 93,232,292 bytes, SHA-256 `b8a482479d89c0e5335cd02233dbf3adea8adc72414433f3cfb14651395bd7d0`.
- The release checksum and manifest were downloaded. SHA-256 check and `unzip -t` pass. Actions also validated Android package identity and APK signing.
- ZIP inspection confirms all four compiled swim textures are present and original `source_sheets`/background source PNGs are excluded. The published APK is the only local APK retained in `build/`.
- A timeout fetching `actions/download-artifact` was retried by Actions and the publish job completed successfully.

No physical Android handset run is claimed. Full visual gaps remain listed in `.agent/evidence/android-aquatic-swim-animation-alpha19.md`; this alpha release does not close the `PROJECT_SPEC.md` §12 art gate.
