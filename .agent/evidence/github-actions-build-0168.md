# GitHub Actions build 0168

- Workflow: [Build Linux debug game](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47577188672)
- Commit: `2ce9ba0d416dd9780fbd91bc505696d6e1ef300b` (`Block competitive trial starts in Casual and Free`).
- Result: success. Linux/X11 x86_64 export, packaged headless and graphical runtime smoke, checksum, manifest and artifact upload all passed.
- Downloaded and verified Actions artifact: `build/anima-wilds-linux-debug.x86_64`, 101589536 bytes, SHA-256 `40d8a4ac18ce8180788bbe860681757dd5e2989f9f470da24f7c9fdd67cb2da5`.
- Canonical build copy passes `cd build && sha256sum -c SHA256SUMS`. Manifest identifies Godot 4.6.1 stable, Linux/X11 x86_64 debug and this commit.
- The temporary download was removed after copying the one canonical executable and its metadata. No `.godot`, Go, or test caches were retained.
