# Android release v0.1.0-alpha.18

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.18
- Source commit: `0ee6da6cdf8da4ac41af03820b12140dba7346e7`
- GitHub Actions build and publish run: `47629084784`
- Export job: `146017209025`; release job: `146017644629`
- Artifact: Android arm64-v8a debug APK, 99,707,632 bytes
- SHA-256: `fd62ce69e6eda098eda3b736c3630366e1f0e59cdb091047f99e4cc679f3443d`
- Validation: downloaded release checksum passed; APK ZIP integrity passed; CI export and package/signature validation passed. Android small-screen UI, viewport, touch, pause/navigation, exploration, ground-race, creature-animation, arena-background and aquatic-background smokes passed.
- The Actions runner emitted the existing Node.js 20 deprecation annotation for `android-actions/setup-android@v3`; it did not affect export or publication.
- The goal remains active. Aquatic swimming still uses the base sprite with a positional bob; swim cycles and the remaining §12 species/state/texture coverage are not complete.
