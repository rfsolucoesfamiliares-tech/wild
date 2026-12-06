# Checkpoint 0219 — corrida do Bosque com sprites e textura Android

- A corrida agora usa ciclos idle/run quadro a quadro do strip específico para jogador e rival, cobrindo as quatro espécies-base. O estado de animação avança em `_process`, fora da simulação `step_race`.
- O fundo geométrico foi substituído por cenário original de 640×360, RGB, paleta 128 cores; pipeline/proveniência e validator registrados.
- O rival deixou de sobrepor o jogador na largada; o fundo se ajusta à captura landscape de 800×360 sem faixa vazia.
- `ground_race_smoke`, `tools/validate_assets.py`, JSON, `bash -n` e `git diff --check`: PASS. Capturas OpenGL em 800×360 por espécie revisadas.
- Evidência: `.agent/evidence/android-ground-race-visual-alpha17.md`. Formas evoluídas, demais estados/famílias/modos, legibilidade em aparelhos reais e audit ampla de texturas seguem abertos.
- A versão alpha17 ainda precisa passar pelo GitHub Actions, publicar o APK e verificar download, SHA-256 e ZIP.
