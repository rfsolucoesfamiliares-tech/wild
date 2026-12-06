# Correção da orientação Android — alpha44

## Causa

`project.godot` tinha `window/handheld/orientation=1`. No Godot 4, `1` é `DisplayServer.SCREEN_PORTRAIT`; `0` é `SCREEN_LANDSCAPE`. Os smokes anteriores só definiam viewports horizontais. A anotação da alpha2 que dizia que `1` era landscape também estava errada.

## Correção e validação compilada

- Defini `window/handheld/orientation=0`.
- `android_mobile_screen_coverage_smoke.gd` confere o setting do projeto contra `DisplayServer.SCREEN_LANDSCAPE`; a smoke passou em Actions em 800×360 e 720×320.
- O workflow usou `aapt dump xmltree` no APK e passou a validação `PASS: exported APK manifest forces Android landscape orientation`.
- Actions `47692224568` passou em todos os smokes Android, proveniência, export arm64, package ID e assinatura. Export job `146217081585`; release job `146218091258`.
- `v0.1.0-alpha.44` publicada: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.44. APK de 149,172,628 bytes. SHA-256 `f29740ef67066b12c0b22d9ac1349ad73f130b5cec5d24ab1b18070e23029815`; APK baixado do release passou checksum e integridade ZIP.
- `build/` mantém somente APK, checksum e manifesto. Caches locais removidos.

Não foi feito teste em aparelho Android físico. O goal continua aberto para validar a experiência em handset e cobrir o restante de `PROJECT_SPEC.md`.
