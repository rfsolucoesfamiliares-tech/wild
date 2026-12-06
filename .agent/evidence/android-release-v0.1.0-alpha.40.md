# Release Android alpha40 — esquiva evoluída

- Commit-fonte: `6e73ba20dc66562eb6e0d934cbc1f46692c7ebf3`.
- GitHub Actions run: [47680741874](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47680741874); export job `146180946563` e publicação job `146181698366` passaram.
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.40
- APK Android arm64-v8a, debug assinado: 142.653.214 bytes; SHA-256 `650eda39cfcb92ee3f890cb7293aac03b2c8a88bdfbccff050c065e1521bb3d0`.
- `ANDROID-SHA256SUMS` verificado com `sha256sum -c`; `unzip -t` confirmou ausência de erros.
- Artefatos locais: `build/anima-wilds-android-debug.apk`, `build/ANDROID-SHA256SUMS`, `build/ANDROID-BUILD-MANIFEST.txt`.
- Todos os smokes do workflow passaram: small screen, viewport, touch controls, pause/navigation, exploração, corrida, criaturas, arena, corrida aquática, natação, voo e percurso de obstáculos; importação, proveniência e exportação Android também passaram.

O warning de depreciação do Node 20 emitido por `android-actions/setup-android@v3` não impediu a conclusão do workflow. O gate visual de §12 segue ativo; build não representa conclusão do escopo inteiro.
