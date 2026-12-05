# GitHub Actions build 0172

- Workflow: [Build Linux debug game](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47578799196)
- Commit: `45d127f502b8c936179c62f693cc48a36df8f326` (`Guard alternate mode setters in Casual and Free`).
- Result: success. Linux/X11 x86_64 export, packaged headless and graphical runtime smoke, checksum, manifest and artifact upload all passed.
- Downloaded artifact verified: `build/anima-wilds-linux-debug.x86_64`, 101590624 bytes, SHA-256 `2ac3fa0d7ee3ab579a3f11ecc3e9b7086f490fe67300279f784fc3c615daa3c3`.
- Canonical local copy passes `cd build && sha256sum -c SHA256SUMS`. Manifest identifies Godot 4.6.1 stable and the gameplay commit above.
- Removed the temporary downloaded copy and all test/import caches; one canonical executable remains.
