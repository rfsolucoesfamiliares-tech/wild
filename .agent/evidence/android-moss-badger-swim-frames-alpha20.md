# Refino do nado do texugo — alpha20

## Motivo

A revisão a 800×360 da alpha19 mostrou que o strip inicial de Moss Badger trocava quatro imagens diferentes, mas a flexão das patas ficava sutil no jogo. `PROJECT_SPEC.md` §12 exige variedade substancial de poses por espécie e legibilidade em tela móvel; uma diferença de hash, por si só, não basta.

## Alteração

Produzi uma nova folha transparente 2×2 e a versão `moss-badger-swim-strip-v2.png`, preservando o strip v1 e sua proveniência para histórico. As poses v2 alternam deslizamento com patas recolhidas, remada com as dianteiras estendidas, recuperação comprimida e impulso com pernas separadas. As mudanças são desenhadas nas patas, ombros, linha do ventre/coluna e tufo folhoso. O runtime usa v2 apenas para o texugo; raposa, lontra e besouro continuam em v1.

A nova captura real de jogo 800×360 está em `android-aquatic-race-moss_badger-swim-frames-alpha20-800x360.png`. Ela mostra quatro silhuetas mais fáceis de distinguir: corpo alongado no deslize, patas dianteiras à frente na remada, patas recolhidas na recuperação e pernas separadas no impulso. As demais capturas alpha20 registram que os outros três ciclos não mudaram.

## Verificação e limites

- `aquatic_race_swim_animation_smoke`: valida quadros únicos, uso de v2 pelo jogador texugo, ciclos v1 das demais espécies, fase do rival e isolamento dos valores da simulação.
- `aquatic_race_smoke`: continua cobrindo fluxo, itens, oxigênio, dificuldade, prêmio e replay.
- `tools/validate_assets.py`: valida RGBA, hashes de origem/strip e quatro quadros únicos; 57 strips cadastrados, 56 integrados em runtime (v1 texugo fica arquivado).
- A folha runtime v2 mantém 2172×724 RGBA e quatro células 543×724, sem custo de quadros por tick ou alteração de hitboxes.

Esta versão melhora uma espécie num estado de nado. A matriz global de estados, espécies/famílias, modos e texturas da §12 continua incompleta; o goal permanece ativo. Distribuição alpha20 e tamanho final do APK ainda dependem do GitHub Actions.
