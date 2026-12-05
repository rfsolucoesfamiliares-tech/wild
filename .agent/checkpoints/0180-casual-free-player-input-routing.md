# Checkpoint 0180 — entrada do jogador em Casual/Free

- O smoke agora percorre os caminhos normais de entrada dos dois regrasets: `move_right` chega ao snapshot e move o jogador; `light` chega ao handler e inicia ataque real.
- Reset Casual restaura posição e limpa ataque pendente; sequência de regrasets e hash foi ajustada para considerar o tick adicional de teste.
- Smoke focado e `make test` integral passaram.
- Evidência `.agent/evidence/casual-free-player-input-routing-v1.md`.
- Próxima ação: compilar e publicar esta revisão pelo GitHub Actions, depois seguir os critérios Casual/Free e seção 14. Manter tarefas-pai, GATE-08 e Goal abertos.
