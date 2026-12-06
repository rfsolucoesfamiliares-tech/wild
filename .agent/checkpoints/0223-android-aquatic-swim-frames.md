# Checkpoint 0223 — Quadros de nado por espécie

**Estado:** implementação local e capturas revisadas; publicação alpha19 pendente.

Quatro strips transparentes com poses de nado específicas para Ember Fox, Moss Badger, River Otter e Amber Beetle substituem a apresentação estática da corrida aquática. Jogador e rival usam ciclos em fase oposta; a apresentação não afeta distância, oxigênio, pontuação ou colisões. Aumentei a escala dos sprites para melhor leitura em 800×360. Os testes e o validador de assets passaram; capturas completas por espécie estão em `.agent/evidence/android-aquatic-swim-animation-alpha19.md`.

A leitura das patas do texugo ainda fica sutil em tela pequena. Este incremento não satisfaz a matriz global de animação/texturas da `PROJECT_SPEC.md`. Próximos passos imediatos: commit/push, executar e corrigir Actions, publicar `v0.1.0-alpha.19`, baixar e verificar APK/SHA/ZIP/conteúdo, manter somente o artefato Android atual local e registrar o release.
