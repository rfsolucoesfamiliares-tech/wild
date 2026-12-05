# Checkpoint 0168 — entrada direta Competitive Trial em Casual/Free

- `_start_competitive_trial()` agora rejeita chamadas fora de Exhibition, incluindo os modos Casual e Free. O smoke chama diretamente o starter nos dois modos e confirma regraset, hash de simulação e Trial inalterados.
- `arena_ruleset_smoke` e a suíte integral `make test` passaram após importar recursos do Godot. Evidência `.agent/evidence/casual-free-competitive-entry-guard-v1.md`; logs focal e integral na pasta `.agent/logs`.
- Próxima ação: compilar/publicar na GitHub Actions e verificar o pacote; seguir a aceitação restante de Casual/Free e seção 14. GATE-08 e Goal 1.0 continuam abertos.
