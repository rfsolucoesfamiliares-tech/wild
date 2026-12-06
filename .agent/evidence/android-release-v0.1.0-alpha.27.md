# Release Android v0.1.0-alpha.27

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.27
- Commit de origem: `2841ef9534e23e77f1d4ea67964018afb9ea6536`.
- GitHub Actions workflow_dispatch: `47648515364` (sucesso); export job `146078984265`, publish job `146079491211`.
- A execução automática de push `47648504716` foi cancelada pelo grupo de concorrência quando o workflow explicitamente acionado assumiu a compilação/publicação. A execução de release compilou, validou e publicou o mesmo commit.
- Android arm64-v8a, APK debug assinado para teste, Godot 4.6.1.
- APK: `anima-wilds-android-debug.apk`, 110.541.670 bytes.
- SHA-256: `39cd3b8e35acda75fb615ab9291df6cc56e07b5740fe6d685f53dc22aa0f33aa`.

## Verificação

Smokes de UI pequena, viewport, controles táteis, pausa/navegação e todos os smokes de animação/cenário passaram. `tools/validate_assets.py` aprovou 73 tiras de criatura, sendo 72 integradas em runtime, e os hashes de proveniência. CI verificou o package ID `com.rfsolucoesfamiliares.animawilds` e a assinatura do APK.

O APK foi baixado do Release: checksum SHA-256 e `unzip -t` passaram. O `assets.sparsepck` inclui as strips evoluídas de guarda e reação a dano para Cindercrest/Bramblefort; as folhas PNG fonte não foram incluídas. `build/` contém apenas o APK, checksum e manifesto alpha27.

A fatia cobre guarda e dano das duas formas evoluídas. A auditoria completa de `PROJECT_SPEC.md` §12 e o Goal permanecem ativos.
