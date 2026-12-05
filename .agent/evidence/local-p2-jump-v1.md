# Evidência — salto do jogador 2

## Escopo

P2 pode saltar no duelo local e nos modos locais de equipes mistas com a tecla `O`. A trajetória usa o perfil da criatura selecionada no slot vermelho primário. A assinatura determinística já serializa os campos de altura, velocidade, gravidade e aterrissagem do registro de combatente.

## Verificações

- `team_arena_smoke.gd`: PASS. Verifica início do arco, registro do comando no replay, transição da subida para a queda, aterrissagem e janela de recuperação. O smoke também cobre os modos 1v1–4v4, FFA, sobrevivência, chefe e IA-only.
- `make test`: PASS com Godot 4.6.1 e Go 1.27.4. Todos os smokes, testes Go, validadores de conteúdo, áudio e assets concluíram com exit 0.
- `network_lobby_smoke`: três execuções consecutivas PASS depois de o teste aguardar `input_count` executado antes de enviar a próxima ação.

## Limites

Este trabalho adiciona salto ao slot P2 controlado localmente. Não adiciona decisões de salto à IA. A cobertura integral de animação por estado, capturas gráficas de P2 e critérios dos gates de arena continuam pendentes.
