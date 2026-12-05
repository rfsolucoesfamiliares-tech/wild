# Evidência — salto defensivo esquiva de golpe no chão

## Correção e critério

Em Casual/Free, a IA local agora reconhece ataques com até 0,32 s até o impacto para iniciar o salto a tempo. Durante o voo, sua hurtbox usa uma faixa vertical compacta alinhada à pose aérea, e a resolução de melee considera a altura do alvo IA. Isso fecha a brecha em que o sprite subia, mas o golpe no chão ainda conectava. AI-only e Competitive Trial permanecem fora desta política de salto.

## Verificações

- `team_arena_smoke`: PASS. Simula um ataque real de P1 em Casual, confirma arco/altura da IA no instante do impacto, ataque resolvido sem conexão, HP da IA inalterado e aterrissagem em recuperação. Também preserva a cobertura de modo AI-only, duelo P1/P2, equipes, hash e saltos anteriores. Log `.agent/logs/local-ai-jump-airborne-hitbox.log`; SHA-256 `ca054043e0a8b5f7730a43c66bda75f51bcf840d82c3860adf3096d4317ce90b`.
- `make test`: PASS integral, incluindo smokes de arena/rede/minigames, import Godot e validadores de assets, áudio e conteúdo. Log `.agent/logs/make-test-ai-jump-evasion-0160.log`; SHA-256 `b005e31947a6390da4a16dfe06eb1e374eef64e06780e774a493740ef1955b28`.
- `git diff --check`: PASS.

## Entradas

- `scripts/arena.gd`: SHA-256 `2d1919fa60bf6f53d247c0032ebc8d8a7696ca345fbb5f78633cc245ce6874e8`.
- `tests/team_arena_smoke.gd`: SHA-256 `76cab9f34ba2f35e13ab6bd0026de17b8eefe0f3386150a6291b81b9c0fd9123`.
- `PROJECT_SPEC.md`: SHA-256 `a8b8f1972bd850f7b267b602f464a83dbe839c297c5f7f75d656b440d59b0420`.

A correção não completa a matriz da seção 14, GATE-08 ou o Goal 1.0; permanecem em aberto.
