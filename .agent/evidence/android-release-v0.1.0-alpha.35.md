# Release Android — v0.1.0-alpha.35

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.35
- Workflow Actions: https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47664828820
- Commit de código em `main`: `2d07b0d73c9158d28d35bc62a6098f8e9d25df80`.
- Export Android job: `146130311108` — sucesso. Publicação do pre-release job: `146131002053` — sucesso.
- APK debug/teste para Android arm64-v8a: `anima-wilds-android-debug.apk`, 129.520.990 bytes; SHA-256 `9feb3f4278d8b79b3ed98d438aabec3d06cd6740b46cbbff977267b2b632e3ad`.
- Assets do Release incluem APK, `ANDROID-SHA256SUMS` e `ANDROID-BUILD-MANIFEST.txt`. APK baixado ao workspace local e verificado com SHA-256; conteúdo ZIP validado pela Action.
- Compilação executou os smokes de menus pequenos, cobertura de viewport, controles táteis, pausa, exploração, corrida, arena, natação, voo e pista de obstáculos; validação de proveniência de assets também passou.
- A pasta local `build/` contém apenas APK, checksum e manifesto; não faz parte do commit. Não há cache de build no repositório.
