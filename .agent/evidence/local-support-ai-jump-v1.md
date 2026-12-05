# Evidência — salto defensivo de aliados IA em equipes locais

## Escopo da unidade

Os combatentes de apoio da IA podem responder a um golpe primário iminente nas equipes mistas locais 2v2, 3v3 e 4v4. A regra só se ativa em duelos locais com dois lados e aliados de apoio; AI-only e Competitive Trial continuam sem esta nova decisão.

- Cada aliado usa velocidade inicial e gravidade do perfil aéreo da própria espécie.
- O relógio fixo atualiza altura, queda e janela de aterrissagem; golpes consideram altura do alvo, animação/sombra acompanham o arco, e a recuperação impede saltos repetidos imediatos.
- Trajetória e cooldown fazem parte do hash determinístico do estado de equipe.
- `team_arena_smoke` prepara um P1 e P2 golpeando aliados opostos no 2v2 local; verifica salto vermelho/azul, hash, pico, aterrissagem e saída do modo.

## Validação

- `team_arena_smoke`: PASS, incluindo decisão, hash, arco, pouso e isolamento de modos. Log `.agent/logs/local-support-ai-jump.log`; SHA-256 `ca054043e0a8b5f7730a43c66bda75f51bcf840d82c3860adf3096d4317ce90b`.
- `make test`: PASS, suíte completa de integração Godot/Go, modos da arena, rede, progressão, áudio, RPG, minigames e validadores de conteúdo/assets. Inclui `.agent/logs/team-arena-smoke.log`, `.agent/logs/combat-determinism-smoke.log` e os demais logs focais do Makefile.
- `make smoke-linux-debug`: PASS após preparar `xvfb-run`/`Xvfb`/`xauth` extraídos em `/tmp/wild-apt/root` a partir de pacotes autenticados pelo índice assinado do snapshot Debian. Exportação Linux/X11 x86_64, execução empacotada headless de 120 frames e OpenGL/Xvfb de 120 frames terminaram com status 0. Houve apenas avisos não fatais de V-Sync/OpenGL e ObjectDB.
- Executável local: `build/anima-wilds-linux-debug.x86_64`, 101584800 bytes; SHA-256 `0b78790d0125957b5adeee6dff20604624bbc8a9d9e0fad2e424fd7b6c912c2c`.

## Identidade das entradas

- `scripts/arena.gd`: SHA-256 `24e73551e6c0a4b361187778203b33ae77b8d03e8e33a7f40fa423abf098065c`
- `tests/team_arena_smoke.gd`: SHA-256 `6e0c87b67ac95b6a6a602136928f28f897ed542acbfc413ef5b8505a34358723`
- PROJECT_SPEC mantém SHA-256 `a8b8f1972bd850f7b267b602f464a83dbe839c297c5f7f75d656b440d59b0420`.

A tarefa incremental está concluída; `arena.multifighter_modes`, GATE-08, o vertical slice e o Goal 1.0 permanecem abertos.

## Build contínua

O commit compilável `e44a6cf653e946729f649a85b2afcb6a67ccae09` passou no GitHub Actions run `47569425110`; o artefato enviado foi baixado e SHA-256 verificado: `30cfb025b91dd5770928d7289d1ad762b0d9e1c8a1d6e6aeda4728e0ffb3a7e6` (101584800 bytes). Detalhes: `.agent/evidence/github-actions-build-0156.md`.
