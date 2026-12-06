# Android release verification — alpha34

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.34
- Workflow run `47660624433`; export job `146117099641`; publish job `146117758290` — success.
- Source commit `da73178cf24b49cc16e54d54061fb91431db7f90`.
- Artifact: Android arm64-v8a debug-signed test APK, 127,333,190 bytes.
- SHA-256: `84ae3f0874686c761af799a25f099a3b8af59151dd03fc71fa69d6d3187bd94a`.
- Checksum and ZIP integrity passed. Tidecrest/Auricrystal guard textures are embedded; raw source sheets are excluded. CI ran Godot 4.6.1 Android export, UI small-screen, viewport, touch, pause navigation and animation checks.
- Local `build/` contains only APK, checksum and build manifest. Android handset installation/performance and full visual gate §12 remain open.
