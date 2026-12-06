# Ataques especiais das formas evoluídas Android — alpha26

Data: 2026-12-06  
Viewport: Godot/OpenGL Mesa, landscape 640×360 (proporção 16:9), captura do runtime.

## Alteração

Cindercrest e Bramblefort receberam quatro poses desenhadas para o respectivo ataque especial, integradas às janelas temporais existentes do combate. Cindercrest alterna entre preparação, explosão de fogo, extensão da investida e recuperação; Bramblefort mostra recolhimento, avanço, impacto com raízes e recuperação. Cada quadro provém de arte específica da forma evoluída, não de deslocamento/escala do mesmo sprite.

- Captura Cindercrest: `android-cindercrest-special-attack-640x360.png`.
- Captura Bramblefort: `android-bramblefort-special-attack-640x360.png`.
- Folhas-fonte e processador: `assets/art/source_sheets/*-special-attack-source-v1.png`, `tools/process_evolved_special_art.py`.
- Tiras runtime: `assets/art/animation_sources/*-special-attack-strip-v1.png`.
- Proveniência SHA-256 e parâmetros de geração estão em `assets/art/animation-provenance.json`.

As duas capturas juntam os quatro instantes do ataque numa folha 2×2. A silhueta e o HUD permanecem distintos no frame completo. O ambiente de captura reportou fallback de áudio e limitação de V-Sync, mas o viewport OpenGL real foi renderizado e as imagens foram gravadas.

## Verificações

- `arena_attack_visual_smoke.gd`: quatro imagens de quadro distintas por forma; seleciona as quatro nos tempos de preparação/impacto/recuperação; hash de simulação inalterado.
- `tools/validate_assets.py`: valida dimensões, transparência e proveniência de todas as tiras (69 catalogadas; 68 integradas em runtime, incluindo as duas novas).
- Captura: `capture_android_evolved_special_attack_cycles.gd` concluiu com PASS para ambas em 640×360 landscape.

## Escopo ainda aberto

Esta entrega cobre apenas ataque especial de Cindercrest e Bramblefort. Defesa, reação a dano, queda/aterrissagem de combate, recuperação, nocaute/vitória/derrota das formas evoluídas precisam de revisão específica. Tidecrest/Auricrystal, outras espécies/estados, texturas procedurais de outros modos, revisão de todas as poses em escala real de telefone e teste em Android físico também continuam sem aprovação. A introdução não serve como evidência substituta. Portanto, a auditoria visual `PROJECT_SPEC.md` §12 e o Goal continuam ativos.
