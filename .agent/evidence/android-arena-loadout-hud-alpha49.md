# Arena loadout label clearance — alpha49

The alpha48 Android-landscape runtime review showed the class/element loadout label (for example, “Guerreiro · Fogo”) overlapping the player sprite during knockdown, recovery and defeat. `scripts/arena.gd` now hides this bottom-row label during those low poses/results. In dense team layouts it remains in the upper row, away from the fighters. It reappears in ordinary gameplay and victory states.

`tests/arena_attack_visual_smoke.gd` asserts visibility in normal play and victory, hiding during low poses and defeat, and persistence in the dense upper-row layout. Local Godot 4.7.2 smoke passed. Android Actions 47706528431 and release run 47706866780 both passed the Android animation suite, compact landscape menu/viewport/touch/pause checks, generated asset provenance and exported APK landscape manifest gate.

The alpha49 fix is structurally validated by the smoke and Android export. A post-fix runtime screenshot and physical handset review were not performed; those remain separate evidence gaps.
