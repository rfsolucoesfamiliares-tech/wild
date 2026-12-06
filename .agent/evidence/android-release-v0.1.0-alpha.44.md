# Release Android alpha44

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.44
- Commit: `54920ad3ad295078934c62128de0a9d07ff5e487`.
- GitHub Actions run `47692224568`: export job `146217081585` and release job `146218091258` passed.
- The project-setting smoke and compiled `AndroidManifest.xml` gate passed. Actions log: `PASS: exported APK manifest forces Android landscape orientation`.
- Android small-screen, viewport/touch, pause/navigation, animation, asset-provenance, package ID and signing checks passed.
- APK arm64-v8a debug test build, 149,172,628 bytes; SHA-256 `f29740ef67066b12c0b22d9ac1349ad73f130b5cec5d24ab1b18070e23029815`. Downloaded release checksum and `unzip -t` passed.
- `build/` retains only current APK, checksum and build manifest; local caches were removed.
- No physical handset check is claimed. Broader game and §12 visual coverage remains in progress.
