# Android release v0.1.0-alpha.23

Release: [v0.1.0-alpha.23](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.23)

- Source commit: `c4c7fe939a2ea5660f7e4075aba108e0bf15a3bc`.
- Push build and full CI: [Actions 47641019919](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47641019919), success; export job `146055190762`.
- Android export and release: [Actions 47641197603](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47641197603), success; export job `146055763415`, publish job `146056301424`.
- Artifact: Android arm64 debug test APK, 100,117,699 bytes.
- SHA-256: `6c0f7e53ffbfafba83ff79cc7720caa2f002ee04ae44b29a27cbdd2493c88837`.
- Actions verified package ID `com.rfsolucoesfamiliares.animawilds` and debug APK signature. The downloaded APK checksum matches the release checksum file and `unzip -t` passes.
- The packaged Godot resource bundle contains both evolved run strips and the static Cindercrest/Bramblefort art; the generated source sheets are excluded.
- Local `build/` contains only this APK, its SHA-256 file and build manifest.

This alpha adds four-frame MOVE/RUN strips for Cindercrest and Bramblefort. The focused animation smoke and asset provenance validator passed. The runtime phone-scale capture was blocked by the shared executor display, so art scale/cropping still needs a visual Android runtime review. Evolved combat actions and the broader `PROJECT_SPEC.md` §12 art gate remain open.
