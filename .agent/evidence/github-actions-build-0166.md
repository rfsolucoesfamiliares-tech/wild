# GitHub Actions build 0166

- Workflow: [Build Linux debug game](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47576210588)
- Commit: `e6a3ab1630abd4efed8e4acc9ab6aaf3c657b67c` (`Guard competitive modes during local duels`).
- Result: success. Linux/X11 x86_64 export, packaged headless and graphical runtime smoke, checksum, manifest and artifact upload all passed.
- Downloaded and verified the Actions artifact: `build/anima-wilds-linux-debug.x86_64`, 101589632 bytes, SHA-256 `98c163be12f64243c23e2c9d822e1876222bdbe065115be8481209714d06302c`.
- Canonical local copy verified with `cd build && sha256sum -c SHA256SUMS`; manifest identifies Godot 4.6.1 stable, Linux/X11 x86_64 debug and the commit above.
- The downloaded temporary copy was removed after verification. Only one canonical executable remains locally; no project import or Go caches were retained.
