# Evidência — isolamento de Casual/Free no duelo local

## Correção

Os handlers de seleção e início de ruleset agora rejeitam Casual/Free enquanto o modo local P1/P2 está ativo. Isso reforça a regra da interface desativada e mantém os modos offline em um único conjunto consistente de regras.

## Verificação

- Smoke `arena_ruleset_smoke`: PASS. Inicia duelo local Exhibition, tenta start direto de Casual e Free, tenta seleção direta de ambos, confirma que Exhibition continua ativa, seleção restaura índice 0 e o aviso Free não aparece. Depois percorre o ciclo local até sair em Exhibition.
- `make test`: PASS integral, incluindo smokes Godot, rede, minigames e validadores de assets/áudio/conteúdo.
- `git diff --check`: PASS.
- Smoke focado: `.agent/logs/casual-local-duel-transition-v1.log`; SHA-256 `6f5618582df776c7ad18f3e9426cccc78d9904e2d80de4327516556012554863`.
- Suíte: `.agent/logs/make-test-casual-local-duel-transition-v1.log`; SHA-256 `23ea3d70da1b34cd28720c787a8704c9f9a36d7ee7e664ca8e4b29b4fd9b07e9`.
- `scripts/arena.gd`: SHA-256 `658fd299df438da25a801899c70ad0d5b7152219e2261326d8ca9a9ee560b75a`.
- `tests/arena_ruleset_smoke.gd`: SHA-256 `fbd67b20aa6368bd9b558029afd8a00d4f148227332c1ab517deb3a85abc818c`.
- Snapshot ruleset emitido pela suíte: `.agent/evidence/arena-rulesets-equipment-v1.json`; SHA-256 `3599c40867f60cacfbaaee2cd60fb513822f4c82fb7aff84aa2f30b913fe737a`.

Esta subunidade cobre apenas a transição local Casual/Free. Não prova o equilíbrio global, matchmaking remoto ou a aceitação completa da seção 14; a tarefa ampla e GATE-08 permanecem abertas.
