# Android phone HUD — alpha43 candidate

## Change

- Arena top-row controls increased from 22 px to 44 px high, with label size increased from 10 to 12.
- Tournament/boss status moved below the enlarged row.
- Control help and energy/loadout text increased to 12; progression to 11.
- Added assertions to `tests/android_mobile_screen_coverage_smoke.gd` for 44 px control height and 12 px labels at 800×360 and 720×320.

## Verification status

- `git diff --check`: passed locally.
- GitHub Actions `47691116239`: mobile layout/touch/navigation and animation smokes, provenance, arm64 APK export, package-ID, signature, release: passed.
- Downloaded APK checksum and ZIP integrity: passed; see `.agent/evidence/android-release-v0.1.0-alpha.43.md`.
- No new runtime PNG is claimed. Local headless Godot uses the dummy renderer and returns no screenshot texture; the shared desktop did not provide a usable window for the checkout.
- No physical Android handset validation is claimed.

The previous alpha37 runtime review recorded small navigation/menu copy; that broader phone legibility review remains open. This change covers the arena HUD only and does not close the overall Android or §12 goal.
