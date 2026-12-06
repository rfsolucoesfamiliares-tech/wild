# Android alpha40 — esquiva das quatro formas evoluídas

## Lacuna auditada

A matriz de `PROJECT_SPEC.md` §12 exige quadros desenhados ou gerados que mudem a anatomia, sem depender apenas de transformações. Na auditoria do runtime, Cindercrest, Bramblefort, Tidecrest e Auricrystal usavam, ao esquivar, as tiras das formas base; as formas evoluídas não tinham ciclos próprios de esquiva.

## Implementação

Foram gerados quatro ciclos específicos — quatro poses por espécie —, normalizados em tiras RGBA de quatro quadros 543×724 com fundo transparente e linha de base comum. O adaptador seleciona cada quadro pela fase de dash e volta à forma/Idle evoluída ao fim. A renderização continua sem escrever no estado de combate.

As poses mostram coil, impulso, torção e aterrissagem, com atributos anatômicos preservados: juba e cauda flamejante; manto de folhas, placas e patas; patas palmadas, crista e cauda de nadadeira; seis pernas articuladas, casco facetado e chifres.

## Verificação e revisão móvel

- `arena_attack_visual_smoke.gd`: PASS; para as quatro evoluções verifica textura ativa, formato, transparência, quatro hashes de quadro distintos, correspondência entre fase e quadro e hash de simulação inalterado.
- Captura OpenGL em paisagem a 640×360 (viewport de telefone Android): PASS para as quatro formas. Revisão visual confirmou formas e poses legíveis no campo de combate, sem sobrepor a HUD.
- `validate_assets.py`: PASS, 109 tiras de animação, 108 integradas em runtime; `validate_content.py`: PASS; `git diff --check`: PASS.
- Capturas: `android-evolved-dodge-cindercrest-640x360.png`, `android-evolved-dodge-bramblefort-640x360.png`, `android-evolved-dodge-tidecrest-640x360.png`, `android-evolved-dodge-auricrystal-640x360.png`.

## Escopo ainda aberto

Este incremento fecha somente a lacuna de esquiva das formas evoluídas. A auditoria global de estados, espécies, modos e texturas procedurais da seção 12 permanece ativa; revisão em aparelho Android físico, menus em telas pequenas e critérios de jogabilidade restantes também continuam pendentes. A compilação/publicação do APK desta versão será feita pelo GitHub Actions em release alpha40.
