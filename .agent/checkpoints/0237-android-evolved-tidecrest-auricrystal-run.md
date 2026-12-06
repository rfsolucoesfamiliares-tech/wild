# Checkpoint 0237 — Tidecrest/Auricrystal evoluídos, corrida

- Tidecrest e Auricrystal agora possuem texturas de evolução e tiras de corrida de quatro quadros específicos; a transformação antes indisponível para essas duas evoluções agora carrega recurso existente.
- Smoke verifica quatro quadros MOVE/RUN por forma e hash de simulação preservado. `validate_assets.py` confirma 83 tiras/82 runtime; `validate_content.py` passa.
- Capturas runtime 640×360 revisadas: `.agent/evidence/android-evolved-tidecrest-auricrystal-run-alpha30.md` e PNGs associados. Sem validação em handset físico.
- Goal e §12 continuam abertos: outras ações/estados das duas formas, texturas procedurais e cobertura restante por espécie.
- Próximo: publicar APK `v0.1.0-alpha.30` via GitHub Actions; validar checksum, ZIP, package, assinatura e inclusão dos assets; manter `build/` enxuto e remover caches.

## Release alpha30

Actions `47654308233` (export `146097144372`, publish `146097911675`) passaram e publicaram `v0.1.0-alpha.30`. APK arm64 de 120.273.658 bytes; SHA-256 `96b09bd397a1c8d4a42d938b5cbb3ea73c6d274913ca9abeb3139c7cc3c85ab4`; download, checksum e ZIP passaram. CI validou package/assinatura; texturas e tiras novas estão no APK, folhas fonte excluídas. Evidência `.agent/evidence/android-release-v0.1.0-alpha.30.md`.
