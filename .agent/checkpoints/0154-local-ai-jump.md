# Unidade 0154 — salto defensivo da IA local

- Parent: `arena.multifighter_modes` permanece em progresso; Goal Anima Wilds 1.0 ativo.
- A IA adversária local inicia salto de espécie quando detecta ataque próximo em startup a até 0,14 s do impacto. Altura, velocidade, gravidade, janela de aterrissagem e cooldown determinístico residem no registro do combatente.
- A detecção considera altura aérea na hurtbox; animação, deslocamento de sprite e sombra acompanham a trajetória. Reset limpa o cooldown.
- A nova decisão fica desabilitada em AI-only e Competitive Trial, preservando a política e os benchmarks dessas filas.
- Validação: `team_arena_smoke` e `make test` passaram. Evidência `.agent/evidence/local-ai-jump-v1.md`.
- Escopo não fecha o parent, matriz da seção 14, equilíbrio global ou GATE-08.
