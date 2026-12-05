# Checkpoint 0164 — Casual/Free isolados do duelo local

- Os handlers internos rejeitam início e seleção de Casual/Free durante o duelo P1/P2 Exhibition; regressão confirma que a seleção retorna a Exhibition, o aviso Free não é aberto e a saída do ciclo local permanece válida.
- `arena_ruleset_smoke`, `make test` integral e `git diff --check` passaram. Evidência `.agent/evidence/casual-local-duel-transition-v1.md`.
- Próxima ação: compilar e publicar esta versão pela GitHub Actions, baixar e verificar o executável/checksum/manifesto. A tarefa ampla Casual/Free, `arena.multifighter_modes`, GATE-08 e o Goal continuam abertos.
