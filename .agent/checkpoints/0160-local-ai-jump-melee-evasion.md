# Checkpoint 0160 — salto defensivo evade melee no chão

- A simulação de Casual confirma que o golpe de P1 erra enquanto a IA local salta: a hurtbox compacta e elevada deixa de intersectar o melee no chão; trajetória, aterrissagem e reset continuam cobertos. AI-only e Competitive Trial mantêm a política existente.
- `team_arena_smoke`, `make test` integral e `git diff --check` passaram. Evidência `.agent/evidence/local-ai-jump-melee-evasion-v1.md`.
- Próxima ação: publicar esta versão no GitHub Actions, baixar e verificar artefato, checksum e manifesto. `arena.multifighter_modes`, GATE-08 e o Goal permanecem ativos/incompletos.
