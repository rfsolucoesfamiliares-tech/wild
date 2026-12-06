# Evolved knockout frames — alpha48

Four generated, anatomy-specific transparent sheets provide distinct four-pose collapse sequences for Cindercrest, Bramblefort, Tidecrest and Auricrystal. Source sheets and assembled runtime strips are recorded in `assets/art/animation-provenance.json`; `tools/process_evolved_reaction_art.py` reproduces the strips.

`scripts/arena_attack_visuals.gd` selects frames 0–3 during the first 0.68 seconds of an evolved loss, then switches to authored defeat art. `arena_attack_visual_smoke` passed in local Godot 4.7.2 and Android Actions run 47706866780, checking payload uniqueness, selection timing and unchanged deterministic state.

The capture script produced 2×2 contact sheets with four exact 640×360 runtime viewports per species using Godot 4.7.2 and Mesa llvmpipe. The four species were visually reviewed. The collapse is legible and anatomy-specific; the final Bramblefort, Tidecrest and Auricrystal poses are closer to one another than desired and remain a global §12 quality gap. The review also found the class/element loadout line crossing low poses and defeat art; alpha49 now hides that bottom label in those states while retaining it in the dense top-row HUD.

The graphical desktop used a separate filesystem. Its temporary capture PNGs could not be retained in this repository; the reviewed results and gap are recorded here, but no persistent PNG evidence is claimed. No physical handset validation is claimed. Broader species/state/mode and procedural-texture review remains open.
