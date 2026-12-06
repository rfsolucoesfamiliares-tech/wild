# Android alpha41 — evolução com quadros de transformação

A auditoria de `PROJECT_SPEC.md` §12 encontrou que `_toggle_evolution_form()` trocava a arte sem animar a transformação. Agora a forma de origem permanece visível por um breve instante, quatro fases específicas da espécie aparecem em seguida, e a volta percorre as fases em ordem inversa. O efeito é controlado por `AttackAnimationVisuals`, separado da simulação determinística; o input não pode iniciar outra troca enquanto a animação estiver ativa.

Foram produzidas folhas de quatro fases para Cindercrest (juba e brasão flamejante), Bramblefort (manto de folhas e pedra), Tidecrest (crista e nadadeiras) e Auricrystal (casco facetado e chifres). Fontes e proveniência constam em `assets/art/animation-provenance.json`. As tiras runtime usam quatro quadros transparentes de 543×724.

`tests/arena_evolution_transition_smoke.gd` executa a alternância real para cada forma, confere a pose original, quatro quadros distintos, retorno ao repouso evoluído, reversão e hash determinístico sem alteração durante a escolha visual. A captura foi renderizada com OpenGL/Mesa a 640×360; cada quadro ocupa um painel de tamanho de telefone. Imagens: `android-evolution-transition-cindercrest-640x360.png`, `android-evolution-transition-bramblefort-640x360.png`, `android-evolution-transition-tidecrest-640x360.png` e `android-evolution-transition-auricrystal-640x360.png`.

## Revisão visual e lacunas

A forma de origem e a evolução progressiva aparecem no runtime para as quatro espécies. A leitura dos quadros intermediários é mais sutil em Bramblefort. Tidecrest e Auricrystal apresentam variação de escala entre as fases que deve ser refinada para deixar a anatomia mais estável no telefone. Isso é uma lacuna aberta de qualidade, não cobertura concluída por contagem de frames. HUD/menu permanecem pequenos na captura 640×360 e falta validação em aparelho Android físico. A auditoria de todas as espécies, estados e modos da §12 também continua aberta.

## Validação desta unidade

- `arena_evolution_transition_smoke.gd`: PASS para as quatro formas.
- `tools/validate_assets.py`: PASS, 113 tiras/112 runtime-integradas, proveniência íntegra.
- `tools/validate_content.py`: PASS.
- Capturas OpenGL runtime a 640×360: quatro folhas revisadas; cada uma mostra cinco etapas (origem + quatro poses).
- GitHub Actions run 47684715447: export job 146193561774 e release job 146194427330 passaram. APK Android arm64 baixado; SHA-256 e ZIP passaram; quatro strips de transição estão embutidos e folhas brutas foram excluídas. Registro em android-release-v0.1.0-alpha.41.md.
