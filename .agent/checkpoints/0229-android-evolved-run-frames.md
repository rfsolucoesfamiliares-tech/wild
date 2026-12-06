# Checkpoint 0229 — corrida das formas evoluídas

**Goal:** Android-only Wilds, com gate visual global de `PROJECT_SPEC.md` §12 ainda aberto.

**Lacuna selecionada:** Cindercrest e Bramblefort perdiam a identidade evoluída durante MOVE/RUN porque a arena reaplicava strips da espécie-base; cada evolução também tinha só uma ilustração estática.

**Implementado:** quatro quadros desenhados de corrida por evolução, processador determinístico, proveniência, integração restrita ao jogador, restauração da arte estática ao parar e smoke com hashes de simulação/hitboxes protegidos.

**Verificação:** `arena_attack_visual_smoke` PASS; `tools/validate_assets.py` PASS (63 strips, 62 integrados). A captura OpenGL real em 640×360 falhou neste ambiente por backend headless `dummy`, checkout diferente no desktop compartilhado e erros X11 `BadShmSeg`; evidência e limitação em `.agent/evidence/android-evolved-run-frames-alpha23.md`. Revisar recorte/leitura no runtime Android continua pendente.

**Próximo:** compilar pelo GitHub Actions e publicar APK como `v0.1.0-alpha.23`; verificar Actions, ZIP, checksum, assinatura/package e conteúdo; manter apenas o APK/checksum/manifesto atuais e limpar caches. Continuar §12 após alpha23. A fatia atual não completa o goal.
