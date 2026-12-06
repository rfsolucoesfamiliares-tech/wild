# Checkpoint 0235 — Android alpha28, queda/recuperação/resultados evoluídos

- Integradas quatro poses distintas de knockdown/recuperação e quatro poses de derrota/vitória para Cindercrest e Bramblefort; nenhuma modifica regras, hitboxes ou estado determinístico.
- `arena_attack_visual_smoke.gd` passou após reimportação Godot; `tools/validate_assets.py` passou com 77 strips (76 runtime).
- Quatro capturas OpenGL landscape 640×360 foram revistas e estão em `.agent/evidence/android-{cindercrest,bramblefort}-{knockdown-recovery,match-outcome}-640x360.png`.
- Evidência detalhada: `.agent/evidence/android-evolved-recovery-outcome-alpha28.md`.
- Permanecem abertas a auditoria global `PROJECT_SPEC.md` §12, outras espécies/formas/modos, salto/queda/aterrissagem evoluídos, texturas procedurais e validação em dispositivo físico.
- Próximo: publicar `v0.1.0-alpha.28` via GitHub Actions, baixar/verificar APK e continuar a matriz visual. Goal permanece ativo.

## Release alpha28

Actions `47650335373` (export `146084693130`, publish `146085336851`) passou. APK arm64 113.963.163 bytes, SHA-256 `58624d9292a9bbe74c78478884dfb3f6fbc9f7d2a91f6a354ebd1d0b0e1d7135`; checksum/ZIP e package/assinatura passaram. Inclui as quatro tiras evoluídas e exclui source sheets. Evidência `.agent/evidence/android-release-v0.1.0-alpha.28.md`.
