# Android alpha30 — corrida de Tidecrest e Auricrystal

## Lacuna e implementação

A auditoria de `PROJECT_SPEC.md` §12 revelou que as evoluções River Otter e Amber Beetle não tinham sprite nem textura de evolução, então a transformação não podia renderizá-las. Agora Tidecrest e Auricrystal têm ilustrações evoluídas em RGBA próprias, além de strips de corrida com quatro poses redesenhadas e anatomia específica. Tidecrest conserva o corpo longo, patas palmadas, crista de pérola e cauda de água; Auricrystal conserva seis pernas articuladas, casco facetado, chifre cristalino dividido e asas de placas solares. A seleção MOVE/RUN alterna quadros e restaura a textura evoluída ao parar. Regras de simulação, colisões e recompensas não foram alteradas.

Capturas runtime landscape 640×360 (quatro painéis por imagem): [Tidecrest](android-tidecrest-run-frames-640x360.png), [Auricrystal](android-auricrystal-run-frames-640x360.png). As poses mantêm silhuetas identificáveis na arena, com diferenças de membros e postura visíveis. HUD aparece no contexto, mas o foco destas folhas de contato é conferir animação. Renderização OpenGL Mesa em desktop, não aparelho Android físico.

## Verificação local

- `arena_attack_visual_smoke.gd`: os quatro quadros de MOVE e RUN são selecionados nas quatro formas evoluídas, preservam a textura ao correr/restauram o estado parado e não mudam o hash determinístico da simulação.
- `tools/validate_assets.py`: PASS — 83 tiras, 82 runtime-integradas; arte, frames e proveniência válidos.
- `tools/validate_content.py`: PASS — catálogos e referências de evolução válidos.
- Importação Godot e captura runtime OpenGL 640×360 passaram.

## Lacunas

Para Tidecrest e Auricrystal, apenas sprite evoluído estático de base e corrida foram acrescentados; outros estados de animação ainda não têm arte evoluída própria. A auditoria por espécie/forma/estado, texturas procedurais e testes em aparelho permanecem abertos. A arte da introdução continua sem contar como evidência.
