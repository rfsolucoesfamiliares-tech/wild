#!/usr/bin/env python3
"""Fast invariants for the resumable combat benchmark aggregator."""

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import run_ai_combat_benchmark as benchmark


def result(winner: str, final_hash: str) -> dict:
    return {
        "winner": winner,
        "ticks": 600,
        "final_hash": final_hash,
        "metrics": {"blue_damage": 12.0, "red_damage": 8.0, "blue_hits": 2, "red_hits": 1},
    }


def main() -> None:
    # The 232 seeded batches contain exactly 16,704 independent loadout slots.
    # This mirrors the modular schedule in run_ai_style_matrix.gd and guards its
    # full unordered-pair coverage and near-equal marginal exposure counts.
    slots = 232 * 72
    base_cells = {(slot * 67) % (66 * 66) for slot in range(slots)}
    class_fusion_pairs = {slot % 2145 for slot in range(slots)}
    element_fusion_pairs = {(slot * 17) % 2145 for slot in range(slots)}
    class_pair_counts = [0] * 66
    element_pair_counts = [0] * 66
    base_pairs = [(a, b) for a in range(12) for b in range(a + 1, 12)]
    class_element_counts = {}
    for slot in range(slots):
        cell = (slot * 67) % (66 * 66)
        class_pair_counts[cell % 66] += 1
        element_pair_counts[cell // 66] += 1
        class_pair = base_pairs[cell % 66]
        element_pair = base_pairs[cell // 66]
        orientation = slot // (66 * 66)
        if orientation % 2:
            class_pair = class_pair[::-1]
        if (orientation // 2) % 2:
            element_pair = element_pair[::-1]
        for class_id, element_id in zip(class_pair, element_pair):
            key = (class_id, element_id)
            class_element_counts[key] = class_element_counts.get(key, 0) + 1
    assert len(base_cells) == 4356
    assert len(class_fusion_pairs) == len(element_fusion_pairs) == 2145
    assert len(class_element_counts) == 144
    assert max(class_element_counts.values()) - min(class_element_counts.values()) <= 70
    assert max(class_pair_counts) - min(class_pair_counts) == 1
    assert max(element_pair_counts) - min(element_pair_counts) == 1

    interval = benchmark.wilson(50, 100)
    assert interval is not None and interval["lower_95"] < 0.5 < interval["upper_95"]
    assert benchmark.wilson(100, 100)["lower_95"] > 0.95

    duel = {
        "style_id": "aggressive",
        "loadout_kind": "base",
        "creature_a": "ember_fox",
        "creature_b": "moss_badger",
        "class_a": "warrior",
        "class_b": "guardian",
        "element_a": "fire",
        "element_b": "water",
        "equipment_id": "",
        "progression_stratum": "sprout",
        "a_blue": result("blue", "hash-a"),
        "b_blue": result("blue", "hash-b"),
    }
    team = dict(duel)
    report = {"records": [duel], "team_records": [team]}
    aggregate = benchmark.fresh_aggregate()
    benchmark.aggregate_report(aggregate, report)
    digest = benchmark.batch_digest(aggregate)
    assert digest["matches"]["matches"] == 4, "two orientations per duel and team group must count once"
    assert digest["duels"]["matches"] == 2 and digest["teams"]["matches"] == 2
    assert digest["matches"]["completed"] == 4 and digest["matches"]["timeouts"] == 0
    assert digest["by_class"]["warrior"]["exposures"] == 2
    assert digest["by_class"]["guardian"]["exposures"] == 2
    assert digest["by_class_element_loadout"]["warrior|fire"]["exposures"] == 2
    assert digest["final_state_hash_observations"] == 4
    assert digest["unique_final_hashes_within_batch_sum"] == 2
    assert digest["by_style"]["aggressive"]["mean_duration_seconds"] == 10.0
    assert digest["sampling_coverage"]["base_class_element_unordered_matchup_cells"] == {"covered": 1, "expected": 4356}
    assert digest["sampling_coverage"]["base_class_element_individual_loadouts"] == {"covered": 2, "expected": 144}
    assert digest["sampling_coverage"]["class_fusion_unordered_matchups"] == {"covered": 0, "expected": 2145}

    restored = benchmark.restore_aggregate(benchmark.jsonable(aggregate))
    benchmark.aggregate_report(restored, report)
    assert benchmark.batch_digest(restored)["matches"]["matches"] == 8, "serialized aggregate must resume without recounting prior samples"
    print("ai_combat_benchmark_unit: PASS coverage schedule, Wilson intervals, orientations, metrics and resumable aggregation")


if __name__ == "__main__":
    main()
