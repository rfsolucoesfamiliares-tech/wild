# Checkpoint 0236 — Android alpha29, salto/queda/aterrissagem

- Integradas tiras específicas de quatro quadros para Cindercrest e Bramblefort em salto/queda e aterrissagem; `arena_attack_visual_smoke` confirma seleção temporal, quadros certos e hashes de simulação inalterados.
- Capturas runtime OpenGL em landscape 640×360 foram revisadas: `.agent/evidence/android-evolved-airborne-landing-alpha29.md` e quatro PNGs associados. HUD pequeno no contato composto; validação física ainda pendente.
- `tools/validate_assets.py`: 81 strips (80 runtime), proveniência válida.
- Goal Android e auditoria integral `PROJECT_SPEC.md` §12 continuam ativos. Demais espécies, formas, estados/modos, texturas e handset permanecem lacunas.
- Próximo: publicar APK alpha29 por GitHub Actions, verificar download/checksum/ZIP/package/assinatura/strips e manter apenas APK/SHA/manifesto em `build/`; depois continuar a cobertura visual.
