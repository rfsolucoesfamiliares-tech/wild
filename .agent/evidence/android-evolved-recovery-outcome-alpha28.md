# Android alpha28 — recuperação e resultados das formas evoluídas

## Entrega desta etapa

Cindercrest e Bramblefort receberam quatro quadros específicos de knockdown/recuperação e quatro quadros para resultado de partida. A faixa de resultado distingue derrota/KO nos quadros 0–1 e vitória nos quadros 2–3. As seleções visuais não escrevem no estado de combate.

## Verificação

- `tests/arena_attack_visual_smoke.gd`: PASS. Confirma os hashes diferentes dos quadros, seleção de queda/recuperação e resultados de ambas as formas, restauração da textura e hashes de simulação inalterados.
- `tools/validate_assets.py`: PASS, 77 strips de animação, 76 integradas ao runtime e hashes de origem/proveniência válidos.
- Capturas Mesa/OpenGL em viewport landscape 640×360, revisadas em escala equivalente a celular: `android-cindercrest-knockdown-recovery-640x360.png`, `android-bramblefort-knockdown-recovery-640x360.png`, `android-cindercrest-match-outcome-640x360.png`, `android-bramblefort-match-outcome-640x360.png`.
- Capturas mostram poses anatômicas diferentes e discerníveis. A silhueta/corpos ainda ocupam menos pixels que o HUD em 640×360; legibilidade em aparelho físico e com densidades reais não foi verificada.

## Limites e lacunas

Esta etapa fecha somente knockdown/recuperação e resultados de Cindercrest e Bramblefort. Salto, queda e aterrissagem evoluídos, outras formas, espécies, espécies em outros modos, estados cobertos por texturas procedurais, varredura completa da §12 de `PROJECT_SPEC.md`, desempenho em handset e qualidade de textura nas demais famílias continuam em aberto. A captura foi em viewport desktop 640×360, não em aparelho Android físico. A introdução não foi usada como evidência.

O smoke mantém a hitbox e a simulação sem alterações; a animação permanece apenas visual.
