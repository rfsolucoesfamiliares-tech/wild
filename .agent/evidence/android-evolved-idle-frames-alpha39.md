# Idle evoluído — quatro formas, alpha39

Foram adicionadas tiras transparentes de quatro poses de respiração ociosa para Cindercrest, Bramblefort, Tidecrest e Auricrystal, corrigindo o fallback que exibia apenas o sprite estático de evolução em repouso. Cada tira é alimentada por uma folha-fonte gerada e processada com baseline comum para sprites de 543×724. O estado Idle seleciona o ciclo por evolução e avança a cada 0,22 s; ações de combate mantêm prioridade e o retorno ao repouso restaura a tira evoluída.

A revisão usou capturas OpenGL 640×360 em orientação paisagem, quatro quadros por imagem, uma composição por forma. Os quatro quadros foram selecionados no jogo e suas imagens RGBA possuem hashes distintos. Tidecrest mostra a variação corporal e da cauda com maior amplitude. Bramblefort articula cabeça, patas e manto folhoso. Cindercrest varia cabeça, patas e cauda de chamas com movimento de respiração mais sutil. Auricrystal muda cabeça, articulação das seis patas e placas/reflexos do casco, também com amplitude menor de idle. As imagens comprovam a integração em combate; a legibilidade de menu/HUD ainda tem lacunas próprias.

Capturas revisadas:

- `android-evolved-idle-cindercrest-640x360.png`
- `android-evolved-idle-bramblefort-640x360.png`
- `android-evolved-idle-tidecrest-640x360.png`
- `android-evolved-idle-auricrystal-640x360.png`

`arena_attack_visual_smoke.gd` confirmou quatro quadros distintos, seleção de idle nas quatro formas, restauração após movimento/ataques/guarda/dano/recuperação/resultado e hashes de simulação inalterados. A importação do editor Godot 4.7.2 e `capture_android_evolved_idle.gd` passaram. `validate_assets.py` passou com 105 tiras, 104 runtime-integradas; `validate_content.py` passou. A inspeção é de viewport renderizada em computador em resolução celular simulada, não de aparelho Android físico.

A lacuna do estado Idle evoluído foi reduzida. A matriz visual completa de `PROJECT_SPEC.md` permanece aberta: outras espécies/estados/modos e texturas ainda precisam de auditoria, a variação de idle de Cindercrest/Auricrystal é mais discreta e a revisão em dispositivo físico e a legibilidade de menus pequenos continuam pendentes. Este incremento não satisfaz o gate visual global.
