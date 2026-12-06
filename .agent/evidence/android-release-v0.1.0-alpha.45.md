# Android pre-release v0.1.0-alpha.45

- Commit: `d3292fb28cbc0984b625e8ecd65434ae975bb339`
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.45
- Push validation run: https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47694051630 (passed)
- Export and release run: https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47694384252 (export job `146223913477`; release job `146224789866`; passed)
- Godot: 4.6.1 stable; Android arm64-v8a.
- APK size: 149,865,106 bytes.
- APK SHA-256: `32ea994a7474a8745bb4855e97b4217cb6baae03bfab75e1e5697e9a7f02a6a1`.
- Checks: all Android UI/touch/pause/gameplay animation smokes passed; asset provenance validation passed; exported APK ZIP integrity, release checksum, package, debug signature and Android landscape manifest passed. CI log states `PASS: exported APK manifest forces Android landscape orientation`.
- The APK includes the imported Moss Badger swim v3 texture.
- Build cache and older local APK were removed; `build/` retains only this APK, SHA-256 file and build manifest.

No physical handset test or v3 runtime screenshot was available; those remain open. This release does not close the full PROJECT_SPEC.md §12 audit.
