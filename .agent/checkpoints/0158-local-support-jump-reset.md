# Checkpoint 0158 — reset do salto de suporte

- Correção: `_reset_match()` limpava pose e posição dos apoios, mas mantinha altura/velocidade/cooldown do salto. Agora limpa toda a trajetória e recuperação para os apoios dos dois lados.
- O smoke prova ataque de P1 e P2, salto simétrico de ambos os apoios e rematch durante a trajetória; slots e poses são restaurados. `team_arena_smoke`, suíte `make test` e `git diff --check` passaram.
- Hashes: `scripts/arena.gd` `12a609f4a49f07d869d40a9d05ae7cbc9d3e1fdbf496f72474f16342a55a4f83`; `tests/team_arena_smoke.gd` `4abe01be79a87c686faf3f8b005e6af0a2ff416cd57bfdf71cc357df22bdfef4`. Evidência `.agent/evidence/local-support-ai-jump-reset-v1.md`.
- Próxima ação: enviar a correção compilável ao `main`, executar GitHub Actions e conferir o artefato e SHA-256. O Goal e GATE-08 continuam abertos.
