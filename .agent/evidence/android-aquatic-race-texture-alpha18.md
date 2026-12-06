# Corrida Aquática — fundo texturizado Android (alpha18)

## Auditoria e mudança

A corrida usava água em gradientes desenhados por faixas horizontais, raios largos, duas bordas de areia e algas compostas por linhas. O resultado tinha pouca variação material e não correspondia à prioridade de textura definida pela auditoria de `PROJECT_SPEC.md` §12.

O fundo foi substituído por uma arte original de caverna de água rasa: superfície com cáusticas, arcos rochosos em profundidade, areia texturizada, pedras, raízes, algas e corais bioluminescentes. As áreas centrais ficam visualmente calmas para preservar a leitura dos nadadores, itens e HUD. O pipeline determinístico entrega RGB 640×360, 192 cores, 285.433 bytes comprimidos e cerca de 0,66 MiB de pixels descomprimidos. A origem, o prompt, o processador e seus hashes estão em `assets/backgrounds/aquatic-race.provenance.json`.

A textura preenche o viewport, mantém filtro nearest e adapta a proporção com crop central para conservar o enquadramento landscape sem esticar a arte. Os marcadores verticais de profundidade permanecem discretos. Recompensas, colisões, oxigênio, progressão, pista determinística e velocidades não mudaram.

## Evidência Android-landscape

`android-aquatic-race-background-alpha18-800x360.png` é uma captura runtime real OpenGL/Mesa a 800×360. Na captura revisada, o fundo detalhado cobre o canvas, os dois corredores seguem distintos e visíveis, o painel HUD permanece legível e o título não cobre os sprites. Isso é revisão em escala equivalente a celular; não é um teste em aparelho físico.

## Verificações

- Godot 4.6.1 asset import: PASS.
- `aquatic_race_background_visual_smoke`: PASS (RGB, 640×360, mais de 100 cores amostradas, filtro pixel e os dois corredores).
- `aquatic_race_smoke`: PASS (pista, dificuldade, lanes, sprint, oxigênio, itens, adversário, vitória/derrota, recorde, recompensas idempotentes e replay).
- `tools/validate_assets.py`: PASS (proveniência e hashes da origem, processador e saída).
- Revisão manual da captura 800×360: PASS.

## Lacunas que permanecem

Este incremento resolve apenas o fundo da Corrida Aquática. A pose de nado ainda usa o sprite base com oscilação de posição, então os quadros de natação por espécie seguem pendentes. Permanecem também outros estados de §12, formas evoluídas e famílias além do elenco-base, fundos planos em outros minigames, legibilidade em aparelhos físicos e auditoria visual abrangente. Não fecha o gate visual global.
