# Android alpha32 — Release verificado

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.32
- GitHub Actions run: `47657366317`; export job `146106803626` e publicação `146107460553`, ambos `success`.
- Commit incluído: `5b28b976ea4b667de8ff5ef2fa2ae6a6289878d3`.
- APK arm64 debug: 123.236.138 bytes; SHA-256 `3a2e4c329aff41cc1b7448bb02af2ad4e9e290f397a345eca77f476c78842bc4`.
- `ANDROID-SHA256SUMS` confere; `unzip -tq` passa. Actions validou package e assinatura; workflow passou em todos os smokes Android, proveniência, exportação e publicação.
- Bundle contém os recursos importados dos ataques pesados evoluídos Tidecrest/Auricrystal; folhas `source_sheets` não estão no APK.
- `build/` contém somente APK, SHA-256 e manifesto.
- Capturas runtime 640×360 revisadas em `.agent/evidence/android-evolved-heavy-attacks-tidecrest-auricrystal-alpha32.md`. Sem teste em aparelho físico; `PROJECT_SPEC.md` §12 permanece aberto.
