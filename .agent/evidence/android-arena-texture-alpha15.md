# Android alpha15 — textura do cenário da arena

## Auditoria e alteração

A revisão do runtime encontrou a camada de cenário da arena construída em `scripts/arena.gd::_draw_arena()` com retângulos, polígonos, círculos e linhas planas. Isso deixava o único cenário repetido do combate com pouco detalhe material. A superfície processual foi substituída por uma arte original Rootstone: colunas emolduradas nas bordas, mata e cordilheira em camadas, luz de entardecer e piso de pedra com placas, veios de musgo e fissuras discretas. A faixa central foi mantida calma para leitura das criaturas; partículas bioluminescentes do runtime continuam animadas. HUD, hitboxes e regras de combate não mudaram.

A imagem-mestre gerada está em `assets/backgrounds/rootstone-arena-source-v1.png`; o processador reproduzível reduz para 640×360 RGB e paleta de 128 cores em `assets/backgrounds/rootstone-arena-background-v1.png`. A textura renderizada usa 691.200 bytes em RGB bruto (0,66 MiB), antes da compressão na distribuição. Proveniência, prompt e SHA-256 estão em `assets/backgrounds/rootstone-arena.provenance.json`.

## Evidência em tela pequena

`.agent/evidence/android-rootstone-arena-background-alpha15-800x360.png` é uma captura real do runtime OpenGL Godot 4.6.1 em exatos 800×360 landscape. Foram revisados contraste entre cenário e criaturas, leitura de barras/controles HUD, espaço jogável e detalhe do piso. Os sprites principais continuam destacados; a arte não cobre hitboxes ou o centro de ação.

A correção alpha14 das capturas de aterrissagem também foi validada durante esta revisão: o capturador agora fixa o viewport, e os 16 arquivos por espécie/quadro medem realmente 800×360. Detalhes em `.agent/evidence/android-landing-animation-alpha14.md`.

## Testes locais

- `tools/process_rootstone_arena_background.py` — PASS; saída determinística de 640×360 e 128 cores.
- `tools/validate_assets.py` — PASS; fonte, gerador, hash, dimensão e paleta Rootstone conferidos.
- `tests/arena_background_visual_smoke.gd` — PASS; textura RGB, resolução/paleta, variação de cor e existência dos lutadores.
- `tests/arena_attack_visual_smoke.gd` — PASS; integração da textura e tiras dos estados; hashes determinísticos preservados.
- Capturas runtime OpenGL — PASS; cena de arena e 16 quadros LAND em exatos 800×360.

Apenas o cenário de arena foi coberto nesta fatia. Outras telas/modos, famílias e texturas procedurais devem continuar em auditoria; também falta validação em aparelho Android físico. O build/release Android alpha15 está pendente do GitHub Actions.
