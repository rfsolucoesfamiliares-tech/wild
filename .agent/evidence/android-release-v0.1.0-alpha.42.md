# Release Android alpha42

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.42
- Commit: `c46489d5acec3e93f72e4487ca7dcbfd1ef37c68`
- GitHub Actions run `47688924749`: export job `146206706540` passed; release job `146207572578` passed.
- APK Android arm64-v8a, debug-signed, 149,172,628 bytes.
- SHA-256: `088377fa66b6f86c96ee3afe9b5a9ef78e5443770fb6511dc33c8a6da610ee29`.
- The first alpha42 workflow attempt failed because Godot treated `Array.min()` and `Array.max()` inference as warnings-as-errors. Their results are now explicitly cast to `int`; the repeated workflow passed the full Android smoke suite, asset provenance, APK export, package-ID and signature checks.
- Downloaded release APK passed its published checksum and ZIP integrity checks. All four v2 transition strips are embedded; raw source sheets are absent. `build/` contains only the current APK, checksum and manifest.
- Visual capture review: `.agent/evidence/android-evolution-transitions-alpha42.md`. Goal remains active; the remaining `PROJECT_SPEC.md` §12 matrix, small-screen menus and physical-device review are still open.
