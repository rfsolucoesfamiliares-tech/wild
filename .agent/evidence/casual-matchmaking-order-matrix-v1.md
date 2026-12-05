# Evidência — matriz de ordenação do Casual

## Cobertura

O smoke local controla atributos e níveis para isolar a ordem configurada: primeiro distância da faixa de experiência, depois faixa de equipamento, depois distância de poder dentro/fora do limite e, por fim, ID da criatura. Também confirma a escolha repetida do fallback de menor distância quando todos os candidatos excedem o limite. A cobertura consiste em cinco fixtures; é diagnóstico determinístico do seletor local, não balanço global, rede ou aceitação de GATE-08.

## Verificação

- `arena_ruleset_smoke`: PASS. Seleções: River Otter para prioridades de experiência, equipamento, poder e fallback; Amber Beetle para desempate por ID. Cada resultado repetiu duas vezes.
- `make test`: PASS integral, incluindo Godot, smokes de rede/minigames e validadores de assets, áudio e conteúdo. `git diff --check`: PASS.
- Smoke focado: `.agent/logs/casual-matchmaking-order-matrix-v1.log`; SHA-256 `6f5618582df776c7ad18f3e9426cccc78d9904e2d80de4327516556012554863`.
- Suíte completa: `.agent/logs/make-test-casual-matchmaking-matrix-v1.log`; SHA-256 `64a338d6ab3b541f5e444ca92adf23717cbefdad734f0fa1e181b9be4a6e3acd`.
- Matriz reproduzível: `.agent/evidence/casual-matchmaking-order-matrix-v1.json`; SHA-256 `f7d6348c4e1476651d48dceab5a73e806d49a4e6fc45adaff7f7eee105b90cff`.
- Teste: `tests/arena_ruleset_smoke.gd`; SHA-256 `41a2b238d4776a1db1d631301998bae2fff98f2bf7b76643fc847ac776e5c7e2`.

A subunidade acrescenta cobertura da ordenação do seletor. A tarefa ampla Casual/Free, `arena.multifighter_modes`, GATE-08 e o Goal 1.0 permanecem em progresso.
- O smoke integral também atualiza o snapshot existente `.agent/evidence/arena-rulesets-equipment-v1.json` com os cinco casos: SHA-256 `a45504ecd9803928734451cf65cb7231a70fe912478c31a3e8e52d6c89de5c3c`.
