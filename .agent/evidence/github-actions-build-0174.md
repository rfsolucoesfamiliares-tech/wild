# GitHub Actions build 0174

- Workflow: [Build Linux debug game](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47579533450)
- Commit: `57aca2a245fea847ce5753fa85de1f6ca69978b8` (`Require confirmation before entering Free Arena`).
- Result: success. Linux/X11 x86_64 export, packaged headless and graphical runtime smoke, checksum, manifest and artifact upload passed.
- Downloaded artifact: 101591408 bytes, SHA-256 `16d79863206f5b414075640df03ee33ac68effaafaf569669d8f3f0dc7273dd4`.
- Canonical local build `build/anima-wilds-linux-debug.x86_64` passes `cd build && sha256sum -c SHA256SUMS`; manifest pins Godot 4.6.1 stable, Linux/X11 x86_64 and this commit.
- Removed the temporary artifact copy and local import/test caches; one executable remains.
