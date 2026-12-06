# Release Android — v0.1.0-alpha.36

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.36
- GitHub Actions: https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47666654212
- Commit de código em `main`: `d39f62ac0f0dd05eb102e86ed5de348ee28cb1c3`.
- Export Android job `146136057057` — sucesso. Publicação do pre-release job `146136906673` — sucesso.
- APK debug/teste arm64-v8a: `anima-wilds-android-debug.apk`, 130.860.942 bytes; SHA-256 `5576f3e76ed3517046619243c466fe599da9a932687db0636c43d8e5aa509a8b`.
- Release contém APK, `ANDROID-SHA256SUMS` e `ANDROID-BUILD-MANIFEST.txt`. APK baixado para `build/`, checksum confere e `unzip -t` não encontrou erros.
- A Action passou smokes Android de interface pequena, viewport, toque, pausa, exploração, corrida, animações da arena, natação/voo e pista de obstáculos; proveniência de assets também passou. O smoke focal cobre seleção dos novos quadros de recuperação.
- A pasta local `build/` contém apenas APK, checksum e manifesto; continua ignorada pelo Git. Cache de importação e cache temporário não fazem parte da publicação.
