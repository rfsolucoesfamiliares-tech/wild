# Checkpoint 0246 — Idle evoluído por quadros

- Corrigido o fallback de Idle das quatro evoluções: Cindercrest, Bramblefort, Tidecrest e Auricrystal agora usam tiras transparentes próprias de quatro quadros e avanço de 0,22 s. Movimentos de combate têm prioridade e a simulação permanece inalterada.
- Smoke de animação PASS: seleção dos quatro quadros por forma, estados de combate que restauram Idle e hashes determinísticos preservados.
- Importação Godot 4.7.2/editor e captura runtime OpenGL paisagem 640×360 passaram. As quatro capturas foram inspecionadas. Tidecrest tem movimento corporal mais evidente; Cindercrest e Auricrystal têm respiração mais sutil e seguem como candidatos a revisão visual adicional.
- `validate_assets.py`: PASS, 105 tiras/104 integradas. `validate_content.py`: PASS. Evidências em `.agent/evidence/android-evolved-idle-frames-alpha39.md` e quatro capturas adjacentes.
- Próximo: compilar/publicar `v0.1.0-alpha.39` pelo GitHub Actions e verificar APK. A auditoria de `PROJECT_SPEC.md` §12 permanece em progresso; menus pequenos, teste físico e cobertura visual global não estão concluídos.
