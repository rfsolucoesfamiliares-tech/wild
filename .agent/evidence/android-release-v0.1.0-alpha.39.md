# Android release v0.1.0-alpha.39

- Fonte: commit `0cf644bccbfd6803f2217511c081e9704401e198` na branch `main`.
- GitHub Actions run: [47677897771](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47677897771), concluído com sucesso. Export job `146171855364`; publicação `146172689427`.
- Release: [v0.1.0-alpha.39](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.39).
- APK debug assinado de teste, Android arm64-v8a, Godot 4.6.1: `anima-wilds-android-debug.apk`, 139.588.197 bytes; SHA-256 `5f72ad784f37f1345a822d870f9f21ec05c30a8310fd7628a386c47312cac7ae`.
- O checksum distribuído pelo Release conferiu e `unzip -t` reportou ZIP íntegro. O próprio pipeline validou assinatura, package e export APK.
- O Actions passou smokes de UI pequena, viewport Android, controles táteis, pausa/navegação, animações de exploração, corrida, criaturas, arenas, natação, voo e obstáculos, além de validar proveniência.
- `build/` local contém somente APK, checksum e manifesto. A cache Godot e diretórios temporários de captura são removidos ao concluir este incremento.
- Esta é uma versão alpha de debug. O goal geral permanece ativo: falta cobrir o escopo completo de `PROJECT_SPEC.md`, inclusive auditoria visual, legibilidade real em aparelho e testes Android físicos.
