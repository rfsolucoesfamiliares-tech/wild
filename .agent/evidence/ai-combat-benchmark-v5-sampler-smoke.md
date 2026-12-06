# AI Combat Benchmark v5 sampler smoke

Date: 2026-12-05. Godot 4.6.1; two contiguous seeds; isolated cache and user-data directories under `/tmp`.

- `tools/run_ai_style_matrix.gd` completed seed 2026 with 432/432 matches and zero unresolved outcomes. Batch SHA-256: `c579461b9584ce5a4be70c6cd6b420c533728f091e84a0918da115af6c5df276`.
- The resumable runner completed seeds 2026–2027, 864/864 matches, zero timeouts. Batch hashes: seed 2026 `c579461b9584ce5a4be70c6cd6b420c533728f091e84a0918da115af6c5df276`; seed 2027 `8f3c0463398e93211a694d9f0136fc13478b580583fb247c401f7401f141ce85`.
- The saved smoke manifest resumed and aggregated successfully; it saw 144 distinct unordered base class-pair × element-pair cells, 144 class-fusion matchups, 144 element-fusion matchups, and 44 of 144 individual class×element loadouts in two seeds. Full-plan coverage is checked separately across 232 seeds.
- `python3 -m py_compile tools/run_ai_combat_benchmark.py tools/analyze_ai_combat_benchmark_v5.py tests/ai_combat_benchmark_unit.py` passed.
- `python3 tests/ai_combat_benchmark_unit.py` passed modular-schedule coverage, marginal exposure bounds, Wilson intervals, side orientation, metric aggregation and serialized resume checks.

The full plan uses 16,704 matchup slots. Its 67-step modular schedule covers every one of the 4,356 unordered base class-pair × element-pair cells, every one of the 2,145 unordered class-fusion pairs and every one of the 2,145 unordered element-fusion pairs. Base class-pair and element-pair exposure counts differ by at most one (253–254). All 144 individual class×element combinations occur in the plan. Since four complete orientation cycles require 17,424 slots, the 16,704-slot plan has unequal individual class×element counts (177–242); keep those interaction estimates separate and disclose their unequal exposure when interpreting them.

The 100,000-match v5 collection is running in `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json`. This smoke is evidence for the sampler and resumable collector only; it does not close the combat-lab parent or GATE-07.
