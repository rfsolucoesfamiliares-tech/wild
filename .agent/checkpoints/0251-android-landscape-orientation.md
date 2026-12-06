# Checkpoint 0251 — Android landscape export

- Root cause: project setting value `1` was `SCREEN_PORTRAIT`, while prior UI smokes only exercised horizontal virtual viewports.
- Code now sets `window/handheld/orientation=0` (`SCREEN_LANDSCAPE`).
- Added source-setting assertion to Android mobile coverage smoke and APK manifest orientation gate (`aapt dump xmltree`) to GitHub Actions.
- GitHub Actions `47692224568` passed the project-setting smoke and compiled APK manifest orientation gate (`PASS: exported APK manifest forces Android landscape orientation`). Alpha44 was published; the downloaded APK checksum and ZIP passed.
- Physical handset validation remains open; complete §12 visual/gameplay goal remains active.
- Next: continue the Android-only audit, phone-scale evidence and physical handset validation; preserve the new project and compiled-APK landscape gates.
