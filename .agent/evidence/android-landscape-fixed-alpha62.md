# Android alpha62 — orientação paisagem fixa

- O usuário observou que os APKs recentes ainda iniciavam em retrato. A comparação da configuração encontrou a regressão: alpha61 trocou `SCREEN_LANDSCAPE` pelo enum `SCREEN_SENSOR_LANDSCAPE`, que Godot 4.6.1 exporta como Android `userLandscape` (`0xb`).
- `project.godot`, `export_presets.cfg` e `GameState` agora forçam `SCREEN_LANDSCAPE`. O gate Android Actions confere o manifesto do APK e falha se a orientação compilada não for exatamente `landscape` fixo.
- O smoke pequeno também encontrou colisão entre `ArenaRulesetOption` e `CompetitiveTrialButton`; a fileira foi espaçada para garantir alvos de toque separados.
- Validação local, Godot 4.7.2: `android_mobile_screen_coverage_smoke.gd` passou em 800×360 e 720×320; `android_small_screen_ui_smoke.gd`, `android_touch_controls_smoke.gd` e `android_pause_navigation_smoke.gd` passaram.
- Validação oficial no Godot 4.6.1 via GitHub Actions, exportação e publicação alpha62 ainda pendentes. Não há handset Android conectado; o manifesto compilado comprovará o preset, mas não o comportamento físico no aparelho.
- Após compilar e publicar, registrar IDs de Actions, job de exportação, tamanho e SHA-256 do APK baixado, integridade ZIP e manifesto verificado.
- A auditoria visual ampla de `PROJECT_SPEC.md` §12 e a validação em aparelho continuam abertas; este patch não encerra o goal.
