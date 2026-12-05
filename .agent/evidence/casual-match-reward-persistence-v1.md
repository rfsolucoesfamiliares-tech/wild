# Evidência — persistência de resultado na Arena Casual

- Escopo: política de recompensa PvE de uma vitória engajada em Arena Casual local.
- Smoke: `tests/arena_ruleset_smoke.gd`; executado com Godot 4.6.1 em `.agent/logs/arena-ruleset-casual-reward-v1.log`.
- Caso: registrar o progresso inicial, encerrar uma vitória Casual engajada e conferir `matches +1`, `wins +1` e `xp_total +125`; reiniciar Casual e confirmar que o nível salvo continua 8.
- Resultado: PASS; o smoke Casual/Free completo também confirmou o hash estável para configuração idêntica.
- Regressão: `make test GODOT=/workspace/.local/bin/godot GO=/workspace/.local/toolchains/go/bin/go`, saída 0. Cobriu protocolo, AI, endpoints, servidores Go, arena, rede, menus, RPG, áudio e validadores de conteúdo.
- Logs de execução: `.agent/logs/make-test-casual-match-reward-v1-summary.log` e logs individuais produzidos pela suíte.
- Limite: o smoke injeta o resultado de vitória para isolar persistência/recompensa; não mede equilíbrio global, matchmaking online ou distribuição estatística de vitórias. GATE-08 e Goal seguem abertos.
