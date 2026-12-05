# Checkpoint 0170 — matriz de entradas Casual/Free

- O smoke cobre em Casual e Free as quatro entradas diretas de torneio/Competitive Trial: handler e starter. As chamadas preservam modo/hash, não ativam partida ou Trial, não selecionam caminho de torneio e não abrem popup.
- `arena_ruleset_smoke` e `make test` integral passaram; logs e evidência `.agent/evidence/casual-free-entrypoint-transition-matrix-v1.md`.
- Próxima ação: compilar/validar o pacote na GitHub Actions; continuar critérios restantes Casual/Free e seção 14, sem fechar `arena.competitive_casual_free_modes`, `arena.multifighter_modes`, GATE-08 ou Goal.
