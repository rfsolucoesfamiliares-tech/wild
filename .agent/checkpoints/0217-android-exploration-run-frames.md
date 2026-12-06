# Checkpoint 0217 — quadros de corrida na exploração Android

- `scripts/exploration.gd` seleciona strips de corrida e repouso para quatro espécies-base; formas evoluídas mantêm arte própria até haver tiras correspondentes.
- `tests/exploration_smoke.gd`: PASS em Godot 4.6.1 para as quatro espécies, quatro quadros reais, idle restore e integração de exploração.
- Capturas OpenGL revisadas em quatro quadros 800×360 por espécie. As poses variam; no frame completo o personagem fica pequeno e a leitura precisa melhorar.
- Evidência e lacunas: `.agent/evidence/android-exploration-run-frames-alpha16.md`. Formas evoluídas, demais estados/modos/famílias, texturas e aparelho Android seguem pendentes.
- Próximo: Actions compilar e publicar alpha16 após commit/push; validar o APK baixado, checksum e ZIP.
