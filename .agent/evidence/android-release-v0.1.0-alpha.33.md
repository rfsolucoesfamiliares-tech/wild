# Android alpha33 — Release verificado

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.33
- GitHub Actions run: `47658853650`; export job `146111513838` e publicação `146112293792`, ambos `success`.
- Commit incluído: `0967d4b206b399a0e5164cfdd94a9e37d2e2f511`.
- APK arm64 debug: 125.313.354 bytes; SHA-256 `0eeb2a55d4edae3f03d72825d39dd2ef46469ffa649684d398ce27aede173f06`.
- `ANDROID-SHA256SUMS` confere; `unzip -tq` passa. Actions validou package e assinatura; workflow passou em todos os smokes Android, proveniência, exportação e publicação.
- APK inclui recursos importados dos especiais Tidecrest/Auricrystal, sem folhas `source_sheets`.
- `build/` mantém somente APK, checksum e manifesto.
- Capturas runtime 640×360 revisadas em `.agent/evidence/android-evolved-special-attacks-tidecrest-auricrystal-alpha33.md`. Sem teste em aparelho físico; §12 continua aberta.
