# Android alpha14 — quadros de aterrissagem por espécie

## Escopo e auditoria visual

A leitura de `PROJECT_SPEC.md` §§7, 9 e 12 mantém animação 2D por spritesheets como critério de qualidade. Posição/escala de um sprite sozinho não substitui poses desenhadas. O review de alpha13 encontrou aterrissagem coberta por um único quadro fixo, apesar de a folha de salto/queda possuir poses próprias.

Esta entrega acrescenta tiras transparentes de quatro poses para aterrissagem de Ember Fox, Moss Badger, River Otter e Amber Beetle. Cada strip tem 4 células de 543×724; as células têm pixels distintos e anatomia/pose próprias. Durante os 120 ms do estado LAND, o adaptador escolhe um quadro a cada 30 ms. O quadro não altera geometria de combate nem dados determinísticos.

O contato consolidado, em `.agent/evidence/android-animation-review-alpha14.png` e `.json`, cobre 13 estados do runtime e 52 combinações espécie/estado. As dezesseis capturas `android-<espécie>-landing-frame-<0..3>-800x360.png` mostram cada pose realmente integrada à arena landscape em escala de celular. A inspeção confirma variação de pose durante impacto, compressão, recuperação e estabilização; isso melhora a legibilidade do pouso sem alegar que todos os estados/famílias já estão cobertos.

## Verificação local

- `python3 tools/validate_assets.py` — PASS (52 strips integrados; validação de proveniência e transparência).
- `python3 tools/build_animation_contact_sheet.py` — PASS (contato com 13 estados).
- Importação headless Godot 4.6.1 — PASS.
- `tests/arena_attack_visual_smoke.gd` — PASS: dimensões, alpha e quatro hashes de frame diferentes por espécie; seleção temporal de todos os quadros e hash de simulação preservado.
- Captura OpenGL runtime — PASS: 16 imagens 800×360, quatro poses x quatro espécies.

## Lacunas que permanecem

- Cobertura atual é arena e roster-base de quatro espécies. Modos de exploração/minigames, outras famílias e arquétipos previstos na §12 precisam de auditoria e sprites próprios.
- Texturas procedurais de gameplay ainda exigem revisão em escala Android e substituição progressiva por arte definida/específica; qualidade da introdução não é evidência suficiente.
- Não houve teste em aparelho Android físico. Memória, fluidez e resposta tátil/haptics ainda precisam ser observadas em dispositivo.
- A versão alpha14 aguarda a compilação e publicação no GitHub Actions.

## Fontes e implementação

Tiras em `assets/art/animation_sources/*-landing-strip-v1.png`; hashes, prompts e validações em `assets/art/animation-provenance.json`. O seletor fica em `scripts/arena_attack_visuals.gd`, e as regressões em `tests/arena_attack_visual_smoke.gd`. Capturas reproduzíveis: `tools/capture_android_landing_visuals.gd`.


## Correção de escala das capturas

A verificação posterior encontrou que a captura original salvava a área padrão de 1180×812, embora os nomes indicassem 800×360. `tools/capture_android_landing_visuals.gd` agora fixa o viewport para 800×360 e valida essas dimensões antes de gravar; as 16 imagens acima foram substituídas e conferidas nessa dimensão real. A arte/integração de gameplay da release alpha14 não mudou com esta correção documental.
