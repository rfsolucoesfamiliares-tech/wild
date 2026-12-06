# Release Android v0.1.0-alpha.38

- GitHub Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.38
- Source commit: `e0595be5d666910d308616c7c17a68ba1d2cbc16`
- Actions run: `47674439738` — sucesso
  - Export e validação APK: job `146160844872`
  - Publicação da pre-release: job `146161634191`
- APK Android arm64-v8a debug: 135.855.542 bytes.
- SHA-256: `32a043ba0f7954990ab1586d0a089fa5789c731a050ef81880cf94733882d5a9` — igual a `ANDROID-SHA256SUMS` da release.
- APK baixada para `build/`, checksum conferido e `unzip -t` concluiu sem erros. `build/` contém só APK, checksum e manifesto.
- Actions executou importação Godot, smoke de UI pequena/viewport/touch/pausa, animações de exploração/corrida/criaturas/aquática/aérea/obstáculos e validação de proveniência antes da exportação. Todos passaram.
- O APK permanece um build debug para teste. A cobertura total de qualidade visual de `PROJECT_SPEC.md`, os menus pequenos em aparelho físico e o restante da matriz de espécies/estados ainda estão em andamento.
