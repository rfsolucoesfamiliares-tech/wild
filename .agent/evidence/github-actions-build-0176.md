# GitHub Actions build 0176

- Workflow: [Build Linux debug game](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47580267244)
- Commit: `a90cec077879ee6baf938bd390a4fa4f80a8be24` (`Keep Casual and Free ruleset exit accessible`).
- Result: success. Linux/X11 x86_64 export, packaged headless and graphical runtime smoke, checksum, manifest and artifact upload passed.
- Downloaded artifact: 101591408 bytes, SHA-256 `2cd8c4847e4fb1f6e96342b80c59ac517a7d9623af04cec349ea955dc74bd891`.
- Canonical local copy passes `cd build && sha256sum -c SHA256SUMS`; manifest pins Godot 4.6.1 stable, Linux/X11 x86_64 and the commit above.
- Temporary download and test/import caches removed; only one local executable remains.
