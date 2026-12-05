# Evidência — reset de salto da IA de apoio

## Correção

`_reset_match()` agora zera altura, velocidade, gravidade-base, tempo de aterrissagem e cooldown de salto de cada apoio, além de restaurar sua posição e pose de spawn. Isso impede que um salto que atravessa um rematch deixe o sprite flutuando, preso em recuperação ou com cooldown residual.

## Verificações

- `team_arena_smoke`: PASS. Em 2v2, provoca salto de ambos os apoios a partir dos ataques de P1/P2; rematch preserva slots, limpa trajetória/recuperação/cooldown e restaura posição/pose. Log `.agent/logs/local-support-ai-jump-reset.log`; SHA-256 `ca054043e0a8b5f7730a43c66bda75f51bcf840d82c3860adf3096d4317ce90b`.
- `make test`: PASS (suíte integral Godot/Go, smokes, validadores de conteúdo e assets). Log `.agent/logs/make-test-support-reset-0158.log`; SHA-256 `63f7fc63ddecbb864865ba09ad644053015d526b3120dc965ec883603b31b0cf`.
- `git diff --check`: PASS.

## Entradas

- `scripts/arena.gd`: SHA-256 `12a609f4a49f07d869d40a9d05ae7cbc9d3e1fdbf496f72474f16342a55a4f83`
- `tests/team_arena_smoke.gd`: SHA-256 `4abe01be79a87c686faf3f8b005e6af0a2ff416cd57bfdf71cc357df22bdfef4`
- PROJECT_SPEC: SHA-256 `a8b8f1972bd850f7b267b602f464a83dbe839c297c5f7f75d656b440d59b0420`.

A correção é local à retomada de partidas. `arena.multifighter_modes`, GATE-08 e o Goal 1.0 continuam abertos.

## Build contínua

Commit `48321be0fec55bd6f6e461d84cdc214de2e23ca5` passou pela Actions run `47570439975`; o artefato foi baixado e conferido: SHA-256 `edd1301055dff79ee34d366f8708d2a8f4962049d8d59cbdeba72262aadeb30d`, 101585168 bytes. Evidência `.agent/evidence/github-actions-build-0158.md`.
