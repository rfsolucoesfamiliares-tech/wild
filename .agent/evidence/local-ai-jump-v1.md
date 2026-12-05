# Evidência — salto defensivo da IA local

## Implementação

No duelo padrão e nas arenas locais Casual/Free com um rival, a IA responde ao startup de um ataque próximo quando faltam até 0,14 s para o impacto. A trajetória usa `jump_profile` da espécie e é avançada em ticks fixos. Cooldown, altura, velocidade e aterrissagem pertencem ao combatente e ao hash determinístico. A hurtbox do rival considera a altura no ar; sprite e sombra usam a mesma altura.

AI-only e Competitive Trial não habilitam a decisão, preservando suas políticas de benchmark. Reset da partida zera o cooldown.

## Verificações

- `team_arena_smoke`: PASS; início da esquiva, cooldown, hash, altura de pico, trajetória e janela de aterrissagem.
- `make test`: PASS; rede local e Go, combate determinístico, AI-only, arena/equipe, progressão/equipamento, RPG, exploração, minigames e validadores de conteúdo/arte/áudio.
- Godot 4.6.1 stable; Go 1.27.4.

## Limites

Esta unidade não adiciona salto a aliados de suporte, chefes ou bots em AI-only/Competitive Trial. Não aprova equilíbrio da IA, a matriz de modos nem GATE-08.
