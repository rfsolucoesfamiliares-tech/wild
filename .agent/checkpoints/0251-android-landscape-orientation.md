# Checkpoint 0251 — Android landscape export

- Root cause: project setting value `1` was `SCREEN_PORTRAIT`, while prior UI smokes only exercised horizontal virtual viewports.
- Code now sets `window/handheld/orientation=0` (`SCREEN_LANDSCAPE`).
- Added source-setting assertion to Android mobile coverage smoke and APK manifest orientation gate (`aapt dump xmltree`) to GitHub Actions.
- CI/release alpha44 pending. Do not mark compiled landscape verified until the manifest gate passes.
- Physical handset validation remains open; complete §12 visual/gameplay goal remains active.
- Next: push, run Actions; fix and retry if any gate fails; download/check alpha44 APK and record its hash.
