# 0210 — Android alpha12 release

- Integrated and reviewed four anatomy-specific idle loops across the playable base roster; captures show each of four runtime frames per species at 800×360.
- Runtime animation advances presentation only; simulation hash remains unchanged. `tools/validate_assets.py` passes for all 44 strips and provenance hashes.
- Actions push validation 47617337991 passed. Actions export/release 47617476350 passed and published `v0.1.0-alpha.12`.
- Downloaded arm64 APK checksum and ZIP verified. SHA-256: `c4df09b46d3620893314aaf9b7635105bd9a4c9c3d25ac4ebc1791d021fa0741`; 84,378,968 bytes.
- Goal/task remain active: cover remaining priority animation states/species, audit procedural textures at phone scale, and verify on physical Android hardware.
