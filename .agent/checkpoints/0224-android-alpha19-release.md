# Checkpoint 0224 — Android alpha19

GitHub Actions compiled and published `v0.1.0-alpha.19` from `9e0d9a82d975fcab9a59eb140fa627b3ac9cd32b`. Push run `47631534227` and export/release run `47631712614` passed; the latter's export job is `146025543837` and publish job is `146025973789`.

The downloaded arm64 APK is 93,232,292 bytes with SHA-256 `b8a482479d89c0e5335cd02233dbf3adea8adc72414433f3cfb14651395bd7d0`. Release checksum and ZIP integrity passed. The four compiled swim strips are packaged; raw source sheets and background sources are excluded. Only this latest APK/checksum/manifest remain in local `build/`.

The swim-frame implementation is complete as an increment. The Android-only goal remains active: §12 coverage across all species/states/modes and procedural textures is not done, texugo swim-pose contrast needs another art pass, and physical-device behavior remains unverified. See `.agent/evidence/android-aquatic-swim-animation-alpha19.md`.
