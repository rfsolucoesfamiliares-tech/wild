# Android alpha17 — corrida do Bosque com quadros e cenário

## Lacunas encontradas

Na corrida do Bosque, os sprites dos corredores eram desenhos estáticos enquanto mudavam de posição. O cenário inteiro era composto por retângulos e linhas planas. Capturas também revelaram que os dois corredores começavam sobrepostos e que o fundo terminava antes de preencher o viewport Android 800×360.

## Alterações

- O jogador selecionado e o rival texugo agora usam strips de repouso e corrida de quatro quadros, com cadência de 0,42 s em repouso e 0,12 s em corrida. O seletor cobre as quatro espécies-base. A apresentação atualiza-se fora de `step_race`; pontuação, faixas, obstáculos, velocidades, recompensas e resultados não mudaram.
- O ponto inicial separa os dois animais na tela. O progresso relativo do rival continua alterando sua posição vertical.
- O fundo de formas foi substituído por uma cena original texturizada de três pistas Mosslight, reduzida para 640×360 RGB, paleta de 128 cores e ~0,66 MiB brutos. Processamento, prompt, hashes e origem estão em `assets/backgrounds/mosslight-ground-race.provenance.json`.

## Verificação e revisão visual

- `ground_race_smoke` em Godot 4.6.1: PASS; valida cenário, leitura dos dois corredores, quatro quadros de corrida e idle restore para cada espécie, além dos fluxos existentes de dificuldade, vitória/derrota, recompensas e replay.
- `tools/validate_assets.py`: PASS; valida proveniência, hashes, resolução RGB e paleta do cenário.
- Capturas runtime OpenGL mostram quatro quadros reais por espécie em tiles de 800×360. O fundo preenche o landscape, a interface permanece legível e os dois animais estão separados. As poses são distinguíveis; o sprite ainda é pequeno em relação à cena, portanto legibilidade extrema e dispositivos reais continuam sem validação.

Capturas: `android-ground-race-ember_fox-run-frames-800x360.png`, `android-ground-race-moss_badger-run-frames-800x360.png`, `android-ground-race-river_otter-run-frames-800x360.png` e `android-ground-race-amber_beetle-run-frames-800x360.png`.

## Lacunas restantes

Esta unidade trata locomoção e cenário da corrida do Bosque para quatro espécies-base. Não adiciona desenhos específicos a pulo, esquiva, dano, recuperação ou resultados da corrida, nem strips a formas evoluídas, outros minigames ou outras famílias. Texturas pobres restantes, a experiência em aparelhos Android físicos e a legibilidade dos sprites nas menores telas continuam abertas. O Goal global permanece em andamento.
