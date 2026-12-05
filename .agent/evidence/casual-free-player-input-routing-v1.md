# Evidência — entrada do jogador em Casual e Free

- Smoke: `tests/arena_ruleset_smoke.gd`, log `.agent/logs/arena-ruleset-input-routing-v1.log`.
- Em Casual e Free, o teste pressiona a ação mapeada `move_right`, captura o snapshot normal do jogo e confirma que a posição do jogador avança no tick de combate.
- Em ambos, injeta evento `light` pelo handler de entrada e confirma que o contador real de ataques azuis aumenta.
- Reinício Casual retorna o jogador à posição inicial e limpa o ataque pendente; a configuração do regraset é restaurada antes das verificações de matchmaking/recompensa.
- Resultado: smoke focado PASS; suíte integral `make test` PASS com Godot 4.6.1 e Go SDK fixados.
- Limite: valida encaminhamento de entrada e não mede latência de dispositivo ou balanceamento de combate. `GATE-08` e o Goal permanecem abertos.
