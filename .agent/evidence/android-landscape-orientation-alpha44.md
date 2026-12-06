# Correção da orientação Android — alpha44 candidata

## Causa

`project.godot` tinha `window/handheld/orientation=1`. No Godot 4, `1` é `DisplayServer.SCREEN_PORTRAIT`; `0` é `SCREEN_LANDSCAPE`. Os smokes antigos só definiam viewports landscape durante o teste. A nota de implementação alpha2 também descrevia incorretamente `1` como landscape.

## Correção e gates

- Defini `window/handheld/orientation=0`.
- O smoke `android_mobile_screen_coverage_smoke.gd` agora verifica o setting `display/window/handheld/orientation` contra `DisplayServer.SCREEN_LANDSCAPE`.
- O workflow Android lê o manifesto compilado com `aapt dump xmltree` e exige orientação explícita landscape antes de assinar/publicar.
- `git diff --check` passou. GitHub Actions/export/release alpha44 pendentes.

## Limites

A configuração antiga indica que os APKs gerados antes desta correção podiam iniciar em retrato; a orientação do manifesto de alpha43 ainda não foi inspecionada diretamente neste ambiente. A nova validação de APK deverá comprovar a configuração do alpha44. Nenhum teste em aparelho físico é alegado.
