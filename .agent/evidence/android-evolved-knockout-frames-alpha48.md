# Evolved knockout frames — alpha48

Four generated, anatomy-specific transparent sheets now provide distinct four-pose collapse sequences for Cindercrest, Bramblefort, Tidecrest and Auricrystal. The source sheets and assembled strips are recorded in `assets/art/animation-provenance.json`; `tools/process_evolved_reaction_art.py` reproduces the aligned runtime strips.

`scripts/arena_attack_visuals.gd` selects frames 0–3 during the first 0.68 seconds of an evolved loss, then switches to the authored defeat result. The arena animation smoke checks all four unique frame payloads, selection timing and unchanged deterministic state. The Android Actions run 47703773678 passed this smoke, asset provenance checks and the landscape APK export/release.

The source strips were reviewed at full resolution. A 640×360 graphical runtime capture could not be completed in the desktop clone because its Godot import/render process did not finish; the clone and temporary caches were removed. No runtime screenshot review is claimed. Phone-scale rendering review and the broader `PROJECT_SPEC.md` §12 audit remain open.
