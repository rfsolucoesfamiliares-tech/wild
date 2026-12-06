# Checkpoint 0250 — Android arena phone HUD

- Current unit: `android.animation_texture_audit_v2`, still in progress.
- Enlarged the seven arena top controls to 44 px and 12 px type; separated status copy and enlarged gameplay HUD labels.
- Mobile coverage smoke now guards touch-target height and control label size at 800×360 and 720×320.
- `git diff --check` passes. GitHub Actions `47691116239` passed all Android smokes, provenance, arm64 export, package-ID/signature and release. Downloaded APK checksum/ZIP passed.
- No fresh runtime capture or physical handset result is claimed. Phone-scale menu and full animation/texture audit remain open.
- Next: continue the Android-only phone-scale audit and §12 animation/texture coverage; physical device validation remains open.
