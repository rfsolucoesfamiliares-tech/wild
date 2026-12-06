# Release Android `v0.1.0-alpha.29`

- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.29
- Fonte: commit `93a03ee1201a67a008937a1b6ebbc0859be39b75`.
- GitHub Actions run `47652320386` passou; export `146090977259` e publicação `146091610300` passaram. Push run `47652310629` foi cancelado pela concorrência ao iniciar a execução de publicação solicitada.
- APK Android arm64-v8a debug-signed, Godot 4.6.1; `com.rfsolucoesfamiliares.animawilds`; 118.138.242 bytes.
- SHA-256 conferido após download: `1f906ae55a1cbad17dcd0619181866882dff3f3a574526eac286ecf2fa7df5d9`. `unzip -t` passou.
- A etapa de validação da Actions passou por `aapt dump badging`/package ID e `apksigner verify`. O bundle inclui strips airborne/landing de Cindercrest e Bramblefort e não inclui `source_sheets`.
- `build/` guarda somente APK, `ANDROID-SHA256SUMS` e `ANDROID-BUILD-MANIFEST.txt`. Download de validação temporário será removido.

A release é um build de teste debug, não distribuição de produção. A auditoria Android e o Goal continuam ativos; `PROJECT_SPEC.md` §12 não está integralmente atendida.
