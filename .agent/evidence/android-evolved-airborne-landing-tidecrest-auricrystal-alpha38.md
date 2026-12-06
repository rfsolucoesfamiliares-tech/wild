# Android alpha38 — salto e aterrissagem das formas evoluídas

Tidecrest e Auricrystal agora usam tiras próprias de quatro quadros para os estados aéreos (salto/queda) e aterrissagem. Os quadros variam a articulação, inclinação, posição das patas e cauda conforme a anatomia de cada espécie; seleção de quadros é só visual e mantém a simulação, hitboxes e hashes determinísticos inalterados.

As oito capturas abaixo foram renderizadas pelo Godot/OpenGL em viewport landscape 640×360; cada PNG é uma folha de contato 2×2 com as quatro poses. Revisão visual: as poses de voo e aterrissagem são distinguíveis em Tidecrest e Auricrystal, sem recorte aparente. O enquadramento de batalha mantém os sprites legíveis; textos do HUD/menu continuam pequenos em escala de telefone e ainda falta teste em aparelho Android físico.

- `.agent/evidence/android-cindercrest-airborne-640x360.png`
- `.agent/evidence/android-cindercrest-landing-640x360.png`
- `.agent/evidence/android-bramblefort-airborne-640x360.png`
- `.agent/evidence/android-bramblefort-landing-640x360.png`
- `.agent/evidence/android-tidecrest-airborne-640x360.png`
- `.agent/evidence/android-tidecrest-landing-640x360.png`
- `.agent/evidence/android-auricrystal-airborne-640x360.png`
- `.agent/evidence/android-auricrystal-landing-640x360.png`

Smoke, importação Godot e validadores são resumidos no checkpoint 0245. Esta entrega fecha a lacuna de voo/aterrissagem apenas para as duas espécies evoluídas: não comprova a matriz completa de `PROJECT_SPEC.md` §13, a riqueza das demais texturas procedurais, nem a experiência num aparelho físico. A auditoria de arte permanece aberta.
