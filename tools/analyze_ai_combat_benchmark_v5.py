#!/usr/bin/env python3
"""Validate and summarize the fully stratified v5 AI combat benchmark."""

from __future__ import annotations

import argparse
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEFAULT_MANIFEST = ROOT / ".agent/evidence/ai-combat-benchmark-100k-v5-progress.json"
DEFAULT_REPORT = ROOT / ".agent/reports/ai-combat-benchmark-100k-v5.md"


def sha256(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def pct(value: float) -> str:
    return f"{100 * value:.2f}%"


def wilson(wins: int, n: int) -> tuple[float, float]:
    z = 1.959963984540054
    p = wins / n
    den = 1 + z * z / n
    center = (p + z * z / (2 * n)) / den
    half = z * ((p * (1 - p) + z * z / (4 * n)) / n) ** .5 / den
    return max(0.0, center - half), min(1.0, center + half)


def rows(table: dict) -> list[str]:
    out = []
    for key, item in sorted(table.items(), key=lambda pair: pair[1]["wilson_95"]["rate"]):
        ci = item["wilson_95"]
        out.append(f"| `{key}` | {item['exposures']:,} | {pct(ci['rate'])} | {pct(ci['lower_95'])}–{pct(ci['upper_95'])} |")
    return out


def render(manifest: dict) -> str:
    aggregate = manifest["aggregate"]
    total = aggregate["matches"]
    completed = int(manifest["actual_completed_matches"])
    seeds = manifest["completed_seeds"]
    reports = manifest["batch_reports"]
    if manifest.get("status") != "complete" or completed < int(manifest["target_matches"]):
        raise ValueError("benchmark target is incomplete")
    if not seeds or seeds != list(range(seeds[0], seeds[-1] + 1)) or len(reports) != len(seeds):
        raise ValueError("seed and batch report sequence has gaps")
    if completed != sum(int(batch["completed"]) for batch in reports):
        raise ValueError("aggregate count differs from batch records")
    if int(total["completed"]) != completed or int(total["timeouts"]) != 0:
        raise ValueError("benchmark includes incomplete matches or timeouts")

    coverage = aggregate["sampling_coverage"]
    expected_coverage = {
        "base_class_element_individual_loadouts": {"covered": 144, "expected": 144},
        "base_class_element_unordered_matchup_cells": {"covered": 4356, "expected": 4356},
        "class_fusion_unordered_matchups": {"covered": 2145, "expected": 2145},
        "element_fusion_unordered_matchups": {"covered": 2145, "expected": 2145},
    }
    if coverage != expected_coverage:
        raise ValueError(f"sampling schedule did not cover its full matrix: {coverage}")

    hash_rows = []
    for relative, expected in sorted(manifest["rules_sha256"].items()):
        actual = sha256(ROOT / relative)
        if actual != expected:
            raise ValueError(f"frozen benchmark input changed: {relative}")
        hash_rows.append(f"| `{relative}` | `{expected}` | PASS |")
    elapsed = [float(batch["elapsed_seconds"]) for batch in reports]
    blue = int(total["blue_wins"])
    side_ci, side_upper = wilson(blue, completed)
    anomaly_rows = [f"| `{item['kind']}` | {item.get('id', '—')} | {item.get('exposures', item.get('count', '—'))} |" for item in aggregate.get("anomalies", [])]
    if not anomaly_rows:
        anomaly_rows = ["| — | — | — |"]

    lines = [
        "# Benchmark de combate IA — v5 (100k)", "",
        "## Integridade e cobertura", "",
        f"- Manifesto: `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json` (`{manifest['status']}`).",
        f"- {completed:,}/{int(manifest['target_matches']):,} partidas concluídas; {len(seeds)} lotes de {manifest['batch_size']}; seeds contíguos {seeds[0]}–{seeds[-1]}.",
        f"- {total['timeouts']} timeouts; {aggregate['duels']['completed']:,} duelos e {aggregate['teams']['completed']:,} partidas de equipe.",
        f"- Tempo de simulação acumulado: {sum(elapsed):,.1f}s ({sum(elapsed)/3600:.2f}h); lote {min(elapsed):.1f}–{max(elapsed):.1f}s.",
        f"- Cobertura: {coverage['base_class_element_unordered_matchup_cells']['covered']:,}/4,356 células de confronto por pares classe×elemento; {coverage['class_fusion_unordered_matchups']['covered']:,}/2,145 pares de fusões de classe; {coverage['element_fusion_unordered_matchups']['covered']:,}/2,145 pares de fusões elementais.",
        f"- As 144/144 combinações individuais classe×elemento foram observadas.",
        f"- Vitória Blue: {blue:,}/{completed:,} ({pct(blue/completed)}); IC95% Wilson {pct(side_ci)}–{pct(side_upper)}.",
        "- Verificação dos hashes de entrada congelados:", "",
        "| Arquivo | SHA-256 | Estado |", "|---|---|---|", *hash_rows, "",
        "## Taxas marginais", "",
        "As taxas são self-play de diagnóstico. Os intervalos nominais não ajustam dependência entre partidas pareadas nem múltiplas comparações.", "",
        "### Classes", "", "| Classe | Exposições | Vitória | IC95% |", "|---|---:|---:|---:|", *rows(aggregate["class_win_rates"]), "",
        "### Elementos", "", "| Elemento | Exposições | Vitória | IC95% |", "|---|---:|---:|---:|", *rows(aggregate["element_win_rates"]), "",
        "### Combinações classe×elemento (12 taxas mais baixas e mais altas)", "",
        "| Combinação | Exposições | Vitória | IC95% |", "|---|---:|---:|---:|",
        *rows(dict(sorted(aggregate["class_element_loadout_win_rates"].items(), key=lambda pair: pair[1]["wilson_95"]["rate"])[:12] + sorted(aggregate["class_element_loadout_win_rates"].items(), key=lambda pair: pair[1]["wilson_95"]["rate"])[-12:])), "",
        "### Estilos", "", "| Estilo | Exposições | Vitória | IC95% |", "|---|---:|---:|---:|", *rows(aggregate["style_win_rates"]), "",
        "## Anomalias para análise causal", "", "| Regra | Opção | Exposições |", "|---|---|---:|", *anomaly_rows, "",
        "A cobertura completa reduz o confundimento causado por confrontos repetidos em poucos pares. Ela não prova equilíbrio competitivo contra jogadores humanos. Mudanças de balanceamento exigem hipótese causal e nova coleta com hashes próprios.", "",
        "Este relatório fecha somente a medição automatizada do laboratório para as entradas hashadas. Não conclui GATE-07 nem os critérios globais de Anima Wilds 1.0.", "",
    ]
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", type=Path, default=DEFAULT_MANIFEST)
    parser.add_argument("--output", type=Path, default=DEFAULT_REPORT)
    args = parser.parse_args()
    manifest = json.loads(args.manifest.read_text())
    report = render(manifest)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(report)
    print(f"Wrote {args.output} ({len(manifest['batch_reports'])} batches; {manifest['actual_completed_matches']} completed matches)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
