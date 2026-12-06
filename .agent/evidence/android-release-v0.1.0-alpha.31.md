# Android alpha31 — Release verificado

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.31
- GitHub Actions run: `47655599077`; export job `146101323039` e publicação `146102073683`, ambos `success`.
- Commit incluído: `d71539c1f1baef188809dbf39e082e0266063620`.
- APK arm64 debug: 121.687.314 bytes; SHA-256 `ae2740df5371c6f1942974c935a9766950cc87da904f9169cc298d89608049be`.
- `ANDROID-SHA256SUMS` confere; `unzip -tq` passa. O pacote inclui texturas importadas e recursos Tidecrest/Auricrystal evoluídos, corrida e ataques básicos; folhas `source_sheets` não estão no APK.
- A exportação Actions passou validações de UI pequena, viewport, controles táteis, pausa/navegação, animações, proveniência de arte, pacote e assinatura Android.
- `build/` contém somente APK, SHA-256 e manifesto do build.
- Não houve teste em aparelho físico. A cobertura visual completa de `PROJECT_SPEC.md` §12 continua aberta.
