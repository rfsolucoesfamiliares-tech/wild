# Android alpha16 — corrida quadro a quadro na exploração

## Implementação

`scripts/exploration.gd` agora escolhe quatro quadros de corrida por espécie-base durante o movimento e volta a percorrer o strip de repouso quando o jogador para. O ciclo é visual; não modifica velocidade, seleção, hitboxes ou estado determinístico do mundo. Formas evoluídas continuam usando sua própria imagem estática, pois ainda não há strip evoluído compatível.

## Verificação e revisão

- Godot 4.6.1 `tests/exploration_smoke.gd`: PASS; verifica quatro espécies, seleção dos quatro quadros de corrida e restauração do idle.
- Captura com renderer OpenGL/Mesa em quatro imagens de 800×360 por espécie, reunidas em arquivos 1600×720. Os quadros são provenientes dos strips reais e foram revisados visualmente: há variação de extensão/apoio das patas e postura por espécie.
- A captura de tela inteira revela que o sprite ocupa poucos pixels no enquadramento; a diferença entre poses fica menos evidente que no strip isolado. Melhorar a leitura/escala em celular continua pendente.

Imagens: `android-ember_fox-exploration-run-frames-800x360.png`, `android-moss_badger-exploration-run-frames-800x360.png`, `android-river_otter-exploration-run-frames-800x360.png` e `android-amber_beetle-exploration-run-frames-800x360.png`.

## Lacunas mantidas abertas

Este incremento cobre apenas repouso/corrida das quatro espécies-base na exploração. Faltam strips compatíveis com formas evoluídas, integrar/revisar quadros específicos nas ações previstas ainda descobertas da seção 12 de `PROJECT_SPEC.md`, cobertura de outras famílias e modos, inspeção das demais texturas/cenários procedurais e teste em aparelho Android. Os fundos e animações de introdução não contam como prova para essas áreas. O Goal e a tarefa ampla de animação permanecem em andamento.
