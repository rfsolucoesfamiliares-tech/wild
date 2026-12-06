# Revisão das transições evolutivas — alpha42

## Resultado visual

Foram substituídas as tiras v1 pelas tiras v2 das quatro formas evoluídas. As folhas foram geradas a partir das referências e registradas em `assets/art/animation-provenance.json`; as novas folhas de Bramblefort, Tidecrest e Auricrystal estão preservadas em `assets/art/source_sheets/`. A limpeza remove o fundo conectado quase branco, recorta a criatura e normaliza a altura do núcleo corporal ao longo dos quatro quadros.

As quatro capturas de runtime OpenGL/Mesa usam o viewport landscape 640×360 e organizam a forma inicial e quatro fases da transição em grade 3×2 (células de 640×360):

- `android-evolution-transition-v2-cindercrest-alpha42-640x360.png`
- `android-evolution-transition-v2-bramblefort-alpha42-640x360.png`
- `android-evolution-transition-v2-tidecrest-alpha42-640x360.png`
- `android-evolution-transition-v2-auricrystal-alpha42-640x360.png`

Bramblefort ganhou diferenças mais fortes de postura, patas e manto vegetal entre as etapas. Tidecrest mostra crescimento da crista, nadadeiras e cauda segmentada, com o núcleo corporal em escala estável. Auricrystal progride de carapaça baixa para placas e chifres maiores, com o tronco central estabilizado. Cindercrest conserva os quadros gerados anteriormente e passa pelo novo alinhamento e processamento. As diferenças continuam discerníveis no tamanho de tela de telefone, embora alguns detalhes intermediários de Auricrystal e Cindercrest ainda sejam sutis.

## Limites e pendências

Esta revisão cobre apenas as transições de evolução na arena; não prova cobertura de todos os estados, espécies, formas ou modos de `PROJECT_SPEC.md` §12. Menus, controles e teste em aparelho Android físico seguem pendentes. As capturas foram feitas no ambiente desktop com renderizador Mesa llvmpipe, não em handset; o áudio de captura usou driver dummy. A validação de determinismo e a exportação/release Android ficam a cargo dos gates de CI deste alpha.
