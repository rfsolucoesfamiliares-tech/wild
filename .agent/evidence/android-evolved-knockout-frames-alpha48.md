# Evolved knockout frames — alpha48

The evolved forms previously reused match-result art while a losing player was in the initial knockout interval. Four generated, anatomy-specific transparent sheets now provide a distinct four-pose collapse sequence for Cindercrest, Bramblefort, Tidecrest and Auricrystal. The source sheets and assembled strips are recorded in `assets/art/animation-provenance.json`; `tools/process_evolved_reaction_art.py` reproduces the aligned runtime strips.

`scripts/arena_attack_visuals.gd` selects frames 0–3 during the first 0.68 seconds of an evolved loss, then switches to the authored defeat result. Victory behavior, base forms, hitboxes and simulation state are unchanged. The arena animation smoke checks the four distinct frame payloads, selection times and deterministic state for all evolved forms; Actions validation is pending.

The source strips were reviewed at full resolution. A requested 640×360 graphical runtime capture could not be completed in the desktop clone: its Godot import/render process did not finish. The clone and temporary caches were removed. No runtime screenshot review is claimed here; phone-scale rendering and the broader `PROJECT_SPEC.md` §12 audit remain open.
