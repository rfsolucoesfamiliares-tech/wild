# Checkpoint 0243 — recuperação de quedas evoluída

- Data: 2026-12-06.
- Tidecrest e Auricrystal agora têm quatro quadros próprios para derrubada/recuperação, alinhados à anatomia: Tidecrest usa cauda enrolada, elevação do peito e apoio das patas; Auricrystal alterna as seis patas, a carapaça e o chifre ao se levantar.
- O renderer escolhe as poses dentro dos estados existentes. Smoke verificou quatro hashes distintos, seleção dos quatro quadros de acordo com o estado/tempo, restauração da ilustração evoluída e hash de simulação inalterado. Importação, `validate_assets.py` (95 strips/94 integradas), `validate_content.py`, Actions Android export e publicação passaram.
- Capturas reais OpenGL em viewport 640×360: `.agent/evidence/android-tidecrest-knockdown-recovery-640x360.png` e `.agent/evidence/android-auricrystal-knockdown-recovery-640x360.png`. As quatro poses são distinguíveis sem cortar as criaturas. Na posição baixa, o texto de energia cruza parte dos sprites; HUD/menu também fica pequeno, portanto a legibilidade em celular segue como lacuna.
- Release de teste `v0.1.0-alpha.36` publicada por Actions. O APK arm64 foi baixado e passou em SHA-256 e validação ZIP; `.agent/evidence/android-release-v0.1.0-alpha.36.md`.
- O goal permanece ativo. Continuar a cobertura §12 com resultado (vitória/derrota/nocaute) próprio de Tidecrest/Auricrystal evoluídos, revisar o HUD sobre poses baixas, testar em aparelho físico e seguir as demais espécies, estados, modos e texturas procedurais.
