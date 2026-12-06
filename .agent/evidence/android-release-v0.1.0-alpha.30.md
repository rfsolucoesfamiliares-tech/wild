# Release Android `v0.1.0-alpha.30`

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.30
- Commit-fonte: `eb03ac6947afe3795f126973d6ec4758d4bc0a7a`.
- GitHub Actions `47654308233`: export `146097144372` e publicação `146097911675` passaram.
- APK arm64-v8a debug-signed, Godot 4.6.1; package `com.rfsolucoesfamiliares.animawilds`; 120.273.658 bytes.
- SHA-256 conferido após download: `96b09bd397a1c8d4a42d938b5cbb3ea73c6d274913ca9abeb3139c7cc3c85ab4`; `unzip -t` passou. A CI validou package ID via `aapt dump badging` e assinatura com `apksigner verify`.
- APK inclui as texturas Tidecrest/Auricrystal e suas tiras de corrida; folhas de contato `source_sheets` não estão no pacote.
- `build/` contém apenas APK atual, `ANDROID-SHA256SUMS` e `ANDROID-BUILD-MANIFEST.txt`.

É um APK de teste debug. A auditoria global de `PROJECT_SPEC.md` §12 continua aberta; esta release não valida as demais animações de Tidecrest/Auricrystal nem aparelho físico.
