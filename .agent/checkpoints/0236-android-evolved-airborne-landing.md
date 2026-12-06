# Checkpoint 0236 — Android alpha29, salto/queda/aterrissagem

- Integradas tiras específicas de quatro quadros para Cindercrest e Bramblefort em salto/queda e aterrissagem; `arena_attack_visual_smoke` confirma seleção temporal, quadros certos e hashes de simulação inalterados.
- Capturas runtime OpenGL em landscape 640×360 foram revisadas: `.agent/evidence/android-evolved-airborne-landing-alpha29.md` e quatro PNGs associados. HUD pequeno no contato composto; validação física ainda pendente.
- `tools/validate_assets.py`: 81 strips (80 runtime), proveniência válida.
- Goal Android e auditoria integral `PROJECT_SPEC.md` §12 continuam ativos. Demais espécies, formas, estados/modos, texturas e handset permanecem lacunas.
- Próximo: publicar APK alpha29 por GitHub Actions, verificar download/checksum/ZIP/package/assinatura/strips e manter apenas APK/SHA/manifesto em `build/`; depois continuar a cobertura visual.

## Release alpha29

Actions `47652320386` (export `146090977259`, publicação `146091610300`) passaram e publicaram `v0.1.0-alpha.29`. APK arm64 118.138.242 bytes; SHA-256 `1f906ae55a1cbad17dcd0619181866882dff3f3a574526eac286ecf2fa7df5d9`; download, checksum e ZIP passaram. A CI validou package ID/assinatura e as quatro strips novas estão no APK sem folhas-fonte. Evidência `.agent/evidence/android-release-v0.1.0-alpha.29.md`.
