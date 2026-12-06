# Checkpoint 0182 — amostrador balanceado do laboratório de combate

- Causa v4 confirmada: confrontos fixos antipodais limitavam a evidência marginal e confundiam interações.
- v5 amostra por sequência modular os 66 pares não ordenados de classe × 66 pares de elemento, e todos os 2.145 pares não ordenados de cada catálogo de fusões, em 232 seeds.
- O agregador registra a cobertura de células e resultados por combinação individual classe×elemento; o relatório v5 recusa manifestos sem cobertura completa ou hashes coincidentes.
- `python3 tests/ai_combat_benchmark_unit.py` e dois lotes reproduzíveis (864/864, zero timeouts) passaram. Evidência `.agent/evidence/ai-combat-benchmark-v5-sampler-smoke.md`.
- Coleta completa de 100k está em andamento em `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json`. Não declarar balanceamento nem GATE-07 completos.
