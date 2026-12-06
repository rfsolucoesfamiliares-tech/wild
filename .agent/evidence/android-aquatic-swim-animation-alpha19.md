# Ciclos de nado Android — alpha19

## Escopo e critério

`PROJECT_SPEC.md` §12.2 e os critérios verificáveis de quadros (linhas 609–663) exigem animação híbrida com quadros visualmente distintos, específicos à anatomia, e revisão em escala de tela Android. Esta fatia substitui o sprite estático com bob vertical da Corrida Aquática por um strip de quatro poses desenhadas para cada espécie-base: Ember Fox, Moss Badger, River Otter e Amber Beetle. O rival usa poses de River Otter com fase visual oposta e faixa de profundidade separada.

Os quatro strips de 2172×724 RGBA foram processados deterministicamente a partir de folhas 2×2 de origem, alinhadas em células de 543×724. `assets/art/animation-provenance.json` registra fontes e hashes. O APK não inclui as folhas brutas: `export_presets.cfg` exclui `assets/art/source_sheets/*.png` e fundos `*source*.png`. As texturas de runtime usam filtro nearest; a escala dos sprites subiu para melhorar a leitura em viewport landscape 800×360. Os quadros avançam a cada 0,16 s.

## Resultado visual revisado

Capturas OpenGL runtime, quatro estados consecutivos por espécie, em `android-aquatic-race-{species}-swim-frames-alpha19-800x360.png`. A raposa, a lontra e o besouro apresentam alternância de membros e cauda legível no viewport. O texugo troca a posição das patas, mas o movimento é mais contido e menos perceptível a 800×360; ampliar a diferença entre essas poses permanece uma lacuna artística. A captura é do viewport completo, sem recorte ou upscale do personagem, e não conta como prova de cobertura global.

## Integridade do jogo

O novo smoke garante RGBA transparente, quatro hashes diferentes por strip, seleção dos quadros do jogador e rival, separação mínima entre faixas e imutabilidade da distância, oxigênio, pontuação e colisões ao alternar os quadros. O sistema não muda hitboxes nem passos determinísticos.

Validações locais Godot 4.6.1 e asset validator:

- `aquatic_race_swim_animation_smoke`: PASS.
- `aquatic_race_smoke`: PASS; inclui curso, vantagens anatômicas, faixas, sprint, oxigênio, pickups, rival, vitória/derrota, recorde, recompensa idempotente e replay.
- `aquatic_race_background_visual_smoke`: PASS.
- `tools/validate_assets.py`: PASS, 56 strips integrados e proveniência consistente.
- Capturas reais OpenGL 800×360 para as quatro espécies: revisadas.

Esta entrega cobre somente nado nos quatro animais-base da Corrida Aquática. Os demais estados de arena, formas evoluídas, famílias, modos e texturas previstos pela §12 ainda precisam ser auditados e produzidos; o goal visual permanece aberto. A Action Android e o release alpha19 são necessários para concluir esta unidade.
