# Android alpha33 — especiais evoluídos Tidecrest/Auricrystal

## Animação e integração

Tidecrest ganhou quatro poses de conjuração: canaliza com a pata dianteira erguida, gira cauda e coluna para reunir anéis de água, avança com um anel circular de água e pousa enquanto o efeito vira gotas. Auricrystal brilha pelas fendas do casco, reúne um halo de cristal com as seis patas ancoradas, dispara um pulso dourado com os chifres e se recompõe enquanto os fragmentos somem. Os desenhos variam anatomia, articulação e efeitos em cada fase. As formas evoluídas usam os strips próprios em especiais sem alterar regras, hitboxes ou determinismo.

Capturas runtime OpenGL, quatro quadros em viewport landscape 640×360: [Tidecrest](android-tidecrest-special-attack-640x360.png) e [Auricrystal](android-auricrystal-special-attack-640x360.png). Cada imagem composta tem 1280×720 e quatro panes 640×360. Os quadros e sua leitura em jogo foram revisados; não é teste em handset.

## Verificação local

- `arena_attack_visual_smoke.gd`: quadro especial temporal, restauração de textura e hash determinístico inalterado — PASS.
- `tools/validate_assets.py`: PASS — 89 strips, 88 integradas; hashes, proveniência e quatro frames distintos validados.
- `tools/validate_content.py`: PASS.
- Importação Godot e captura runtime para as quatro formas evoluídas concluídas.

## Escopo restante

Tidecrest/Auricrystal ainda precisam de quadros evoluídos para guarda, dano, salto/queda/aterrissagem, recuperação, resultado e demais estados aplicáveis. O gate visual integral de `PROJECT_SPEC.md` §12, cobertura das outras espécies/modos/texturas e verificação em handset permanecem abertos. Publicação alpha33 via Actions pendente.
