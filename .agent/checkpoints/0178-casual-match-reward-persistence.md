# Checkpoint 0178 — recompensa e histórico Casual

- A Arena Casual já persistia progresso de partida pelo fluxo comum; agora o smoke fixa explicitamente a política: vitória engajada soma uma partida, uma vitória e 125 XP, sem alterar o nível quando o XP ainda não cruza o limiar.
- Reentrar em Casual preserva a configuração/nível esperado. Smoke focal e `make test` integral passaram.
- Evidência: `.agent/evidence/casual-match-reward-persistence-v1.md`.
- Limite: valida persistência e recompensa local, não balanceamento global nem matchmaking online.
- Próxima ação: compilar e publicar esta versão pelo GitHub Actions; seguir a matriz Casual/Free e os critérios restantes da seção 14. `arena.competitive_casual_free_modes`, `arena.multifighter_modes`, GATE-08 e o Goal permanecem abertos.
