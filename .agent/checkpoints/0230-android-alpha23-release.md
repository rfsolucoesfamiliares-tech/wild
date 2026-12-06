# Checkpoint 0230 — Android alpha23 publicada

**Release:** `v0.1.0-alpha.23` está publicada após o build push e a exportação/pré-release pelo GitHub Actions. Registros e verificações do APK em `.agent/evidence/android-release-v0.1.0-alpha.23.md`.

**APK:** arm64 debug, 100.117.699 bytes, SHA-256 `6c0f7e53ffbfafba83ff79cc7720caa2f002ee04ae44b29a27cbdd2493c88837`. O checksum baixado e o teste ZIP passam; a Actions confirmou package ID e assinatura. As duas tiras evoluídas foram incluídas; folhas brutas ausentes do pacote. `build/` retém apenas APK, SHA-256 e manifesto.

**Fatia:** quatro quadros de corrida para Cindercrest e quatro para Bramblefort; smokes/análise de proveniência passaram. A captura runtime Android em escala celular continua sem evidência por falha do desktop compartilhado, então leitura/recorte ainda requerem revisão visual.

**Próximo:** continuar a auditoria explícita de `PROJECT_SPEC.md` §12. Cobrir ações de combate para evoluções, espécies sem arte evoluída, demais estados, modos e texturas; obter revisão runtime Android em 640×360 e teste físico. O Goal permanece ativo e incompleto.
