# Checkpoint 0166 — isolamento de torneio/competitivo no duelo local

- Guards nos handlers e starters de torneio e Competitive Trial rejeitam chamadas diretas durante o duelo P1/P2 local, além dos controles desabilitados da interface.
- `arena_ruleset_smoke` confirma que as quatro entradas são inertes, não ativam torneio/Trial e não abrem a seleção competitiva; não é criado registro de torneio.
- Smoke focado e suíte completa `make test` passaram. Logs: `.agent/logs/casual-local-duel-transition-v2.log` e `.agent/logs/make-test-local-duel-modes-v1.log`.
- Próxima ação: publicar esta correção compilável pela GitHub Actions, verificar artefato e checksum, então continuar a seção 14. Não concluir `arena.multifighter_modes`, GATE-08 ou o Goal.
