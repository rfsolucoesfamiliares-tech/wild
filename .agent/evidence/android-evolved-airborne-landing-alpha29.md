# Android alpha29 — salto, queda e aterrissagem evoluídos

## Escopo e resultado

A arena agora seleciona tiras próprias para Cindercrest e Bramblefort nos estados de salto, queda e aterrissagem. O caminho anterior usava apenas os strips da espécie-base. Cada estado usa quatro poses anatômicas distintas; quadros de aterrissagem incluem transferência de peso e contato/poeira coerentes com a forma. As hitboxes, regras e simulação não mudaram.

Capturas runtime em landscape 640×360, revisadas em escala de celular: [Cindercrest no ar](android-cindercrest-airborne-640x360.png), [Cindercrest aterrissando](android-cindercrest-landing-640x360.png), [Bramblefort no ar](android-bramblefort-airborne-640x360.png) e [Bramblefort aterrissando](android-bramblefort-landing-640x360.png). As quatro imagens são grades de quadros capturadas dentro da arena. As silhuetas e poses são identificáveis; no quadro composto os rótulos/HUD ficam pequenos, portanto ele não aprova a legibilidade integral da interface em handset. Capturas são viewport de runtime, não teste em aparelho Android físico.

## Verificação

- `arena_attack_visual_smoke.gd`: estados/tempos selecionam os quadros esperados para ambas as evoluções, hashes de simulação preservados.
- `tools/validate_assets.py`: proveniência e 81 strips válidos, 80 runtime-integrados.
- Importação do editor Godot, captura Android 640×360 e `git diff --check` passaram antes da publicação.

## Lacunas que continuam abertas

`PROJECT_SPEC.md` §12 permanece incompleta. Este incremento só cobre Cindercrest/Bramblefort no salto/queda/aterrissagem. As demais espécies/formas, ações/estados, modos, texturas procedurais e inspeção em aparelho físico seguem pendentes. A arte da introdução não é evidência para gameplay.
