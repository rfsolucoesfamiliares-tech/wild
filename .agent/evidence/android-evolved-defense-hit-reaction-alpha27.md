# Defesa e dano das formas evoluídas Android — alpha27 em preparação

Data: 2026-12-06
Viewport: captura do jogo em runtime, Godot 4.7.2/Mesa OpenGL, landscape 640×360 (proporção 16:9). Isso é evidência de viewport em escala de celular; aparelho físico ainda não foi usado.

## Alteração

Cindercrest e Bramblefort passaram a usar tiras próprias para os estados de defesa e recebimento de dano. Cada tira tem quatro desenhos. Na defesa, as posições variam entre base baixa, proteção dos membros/armadura e recuperação da guarda. Na reação, os quadros mostram impacto, recuo, desequilíbrio e recuperação específica à anatomia. Os quadros mantêm materiais e identidade das formas: chamas e cauda para Cindercrest; folhas, rocha e patas curtas para Bramblefort.

Capturas runtime, cada uma com os quatro estados temporais dispostos em grade 2×2:

- `.agent/evidence/android-cindercrest-guard-640x360.png`
- `.agent/evidence/android-cindercrest-hit-reaction-640x360.png`
- `.agent/evidence/android-bramblefort-guard-640x360.png`
- `.agent/evidence/android-bramblefort-hit-reaction-640x360.png`

Folhas transparentes, strips runtime, processador e hashes de origem estão em `assets/art/source_sheets/`, `assets/art/animation_sources/`, `tools/process_evolved_reaction_art.py` e `assets/art/animation-provenance.json`.

## Verificações

- `arena_attack_visual_smoke.gd` verifica os quatro quadros por forma/estado e preserva o hash determinístico do combate.
- `tools/validate_assets.py` passou: 73 tiras de criatura, 72 integradas em runtime, com proveniência/hash, alfa e quadros distintos.
- `capture_android_evolved_defense_reaction_cycles.gd` concluiu com PASS em viewport landscape 640×360. As capturas mostram a alteração durante o jogo; HUD, adversários e silhuetas permanecem discerníveis.

## Lacunas

Apenas defesa e reação a dano de Cindercrest/Bramblefort foram adicionadas. Aterrissagem/queda, knockdown/recuperação, nocaute e resultados próprios das evoluções, esquiva evoluída, Tidecrest/Auricrystal, outras espécies/estados/modos e texturas ainda precisam de auditoria. Revisão em aparelho Android físico não ocorreu. `PROJECT_SPEC.md` §12 e o Goal seguem abertos.
