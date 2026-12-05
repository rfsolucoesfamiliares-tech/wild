# Unidade 0153 — salto do jogador 2 local

- Tarefa: `arena.local_p2_jump_v1`; parent `arena.multifighter_modes` continua em progresso.
- O jogador 2 inicia o salto pela tecla `O`. A trajetória usa o perfil da espécie e fica nos campos `air_height`, `jump_velocity`, `jump_gravity` e `landing_timer` do combatente vermelho primário, incluídos na assinatura de replay existente.
- As atualizações fixas cobrem subida, queda, aterrissagem e pausa durante hitstop. A apresentação desloca o sprite, reduz a sombra no solo e seleciona os estados de salto, queda e aterrissagem. O hitbox do jogador 1 considera a altura aérea do rival local.
- Reset de partida limpa todos os campos aéreos do P2. A inteligência artificial, o duelo padrão e os benchmarks AI-only não recebem novos comandos de salto.
- Evidência focal: `.agent/evidence/local-p2-jump-v1.md`.
