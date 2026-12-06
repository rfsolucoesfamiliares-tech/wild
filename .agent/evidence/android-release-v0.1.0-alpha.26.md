# Release Android v0.1.0-alpha.26

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.26
- Commit de origem: `2d61b2da0f15a0beb9b1db100024170807eb1981`.
- GitHub Actions workflow_dispatch: `47646347892` (sucesso); export job `146072085166`, publish job `146072608783`.
- Plataforma: Android arm64-v8a, debug assinado para teste; Godot 4.6.1.
- APK: `anima-wilds-android-debug.apk`, 106.313.321 bytes.
- SHA-256: `85799d23382126850b7553a4a19080f2d51ea33c98e7fe70c675314298c09a65`.

## Verificação

O Actions passou os smokes de UI pequena, viewport, controles táteis, navegação/pausa, exploração, corrida terrestre, animações de criaturas, fundos, natação, voo e obstáculos. O validador de assets/proveniência passou. A CI validou o package ID `com.rfsolucoesfamiliares.animawilds`, assinatura APK e ZIP.

O APK foi baixado do GitHub Release. `sha256sum -c ANDROID-SHA256SUMS`, `unzip -t` e inspeção do manifesto passaram. O `assets.sparsepck` contém as strips runtime `cindercrest-special-attack-strip-v1` e `bramblefort-special-attack-strip-v1`; os PNGs brutos fonte não estão no bundle. `build/` contém somente APK, checksum e manifesto atuais.

A entrega alpha26 cobre especiais animados para duas formas evoluídas. A auditoria `PROJECT_SPEC.md` §12 e o Goal seguem ativos.
