# Android alpha32 — ataques pesados evoluídos Tidecrest/Auricrystal

## Animação e integração

Tidecrest ganhou quatro quadros próprios para ataque pesado: preparação baixa com a cauda erguida, impulso das patas traseiras e torção, impacto aéreo com arco de água e recuperação com a onda descendo. Auricrystal recebeu antecipação com os chifres baixos, avanço articulado das seis patas, impacto de chifres com fragmentos de cristal e retorno flexionando as pernas. As poses redesenhadas têm silhuetas e articulação específicas, e as texturas detalhadas permanecem legíveis em arena landscape. Os dois strips agora são selecionados durante o ataque pesado evoluído; regra/hitbox de combate e hash determinístico não mudam.

Capturas runtime OpenGL, em contato de quatro quadros sobre viewport 640×360: [Tidecrest](android-tidecrest-heavy-attack-640x360.png) e [Auricrystal](android-auricrystal-heavy-attack-640x360.png). Cada imagem total tem 1280×720 (quatro capturas 640×360). Os quadros e a legibilidade dos atores foram revisados. Não é teste em handset físico.

## Verificação local

- `arena_attack_visual_smoke.gd`: quatro fases, transparência, quatro hashes de frame distintos, restauração da forma evoluída e hashes de simulação invariantes — PASS.
- `tools/validate_assets.py`: PASS — 87 strips, 86 integradas; proveniência, fonte e frames distintos conferidos.
- `tools/validate_content.py`: PASS.
- Importação Godot e captura runtime concluídas.

## Escopo restante

Tidecrest/Auricrystal ainda precisam de animação evoluída para especiais, guarda, dano, salto/queda/aterrissagem, recuperação, resultados e demais estados aplicáveis. O gate visual global de `PROJECT_SPEC.md` §12, cobertura dos outros modos/texturas e avaliação em handset permanecem abertos. Publicação alpha32 por Actions pendente.
