# Checkpoint 0221 — textura da Corrida Aquática

A auditoria das telas em `PROJECT_SPEC.md` §12 encontrou que o fundo da Corrida Aquática era composto por gradientes em faixas, raios poligonais e plantas desenhadas com linhas. O fundo foi substituído por arte original texturizada de caverna aquática, RGB 640×360, 192 cores e 285.433 bytes; a saída bruta usa aproximadamente 0,66 MiB. Fonte, prompt, processador e hashes são validados por `tools/validate_assets.py`.

`aquatic_race_background_visual_smoke`, `aquatic_race_smoke`, importação Godot 4.6.1, geração determinística e validador passaram. Captura OpenGL/Mesa real 800×360 revisada: `.agent/evidence/android-aquatic-race-background-alpha18-800x360.png`. Avaliação detalhada e lacunas: `.agent/evidence/android-aquatic-race-texture-alpha18.md`.

Próximo: commit/push, deixar GitHub Actions compilar e publicar `v0.1.0-alpha.18`, corrigir qualquer falha e validar APK/SHA/ZIP. A pose de nado ainda usa apenas o sprite base com oscilação vertical; quadros de natação específicos por espécie e todas as outras lacunas de animação/textura permanecem dentro do Goal ativo.
