# Checkpoint 0246 — Idle evoluído por quadros

- Corrigido o fallback de Idle das quatro evoluções: Cindercrest, Bramblefort, Tidecrest e Auricrystal agora usam tiras transparentes próprias de quatro quadros e avanço de 0,22 s. Movimentos de combate têm prioridade e a simulação permanece inalterada.
- Smoke de animação PASS: seleção dos quatro quadros por forma, estados de combate que restauram Idle e hashes determinísticos preservados.
- Importação Godot 4.7.2/editor e captura runtime OpenGL paisagem 640×360 passaram. As quatro capturas foram inspecionadas. Tidecrest tem movimento corporal mais evidente; Cindercrest e Auricrystal têm respiração mais sutil e seguem como candidatos a revisão visual adicional.
- `validate_assets.py`: PASS, 105 tiras/104 integradas. `validate_content.py`: PASS. Evidências em `.agent/evidence/android-evolved-idle-frames-alpha39.md` e quatro capturas adjacentes.
- GitHub Actions run `47677897771` compilou e publicou `v0.1.0-alpha.39` (export `146171855364`, publish `146172689427`). APK arm64-v8a com 139.588.197 bytes; SHA-256 `5f72ad784f37f1345a822d870f9f21ec05c30a8310fd7628a386c47312cac7ae`; checksum e ZIP passaram. Release documentado em `.agent/evidence/android-release-v0.1.0-alpha.39.md`.
