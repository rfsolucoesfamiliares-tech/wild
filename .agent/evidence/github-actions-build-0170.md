# GitHub Actions build 0170

- Workflow: [Build Linux debug game](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47577989981)
- Commit: `6477faa225a982fc36694d6c2b02d9a87eaf892f` (`Verify Casual and Free mode entrypoint isolation`).
- Result: success. Linux/X11 x86_64 export, packaged headless and graphical runtime smoke, checksum, manifest and artifact upload all passed.
- Downloaded and verified the Actions artifact: `build/anima-wilds-linux-debug.x86_64`, 101589872 bytes, SHA-256 `78fc4d0e3b200c2ce05cb8fee228b920e587f308337f84a36c6542d1bc12f566`.
- The canonical executable and metadata pass `cd build && sha256sum -c SHA256SUMS`. Manifest pins Godot 4.6.1 stable, Linux/X11 x86_64 debug and this commit.
- Temporary artifact copy and `.godot`/Go test caches were removed; one canonical executable remains locally.
