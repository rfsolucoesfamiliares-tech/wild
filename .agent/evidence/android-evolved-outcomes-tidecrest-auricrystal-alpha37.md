# Revisão visual Android alpha37 — resultados e poses baixas

Capturas feitas no runtime OpenGL em paisagem, viewport 640×360, com quatro tempos por estado e por espécie. Arquivos PNG adjacentes registram knockdown/recovery e match outcome de Cindercrest, Bramblefort, Tidecrest e Auricrystal evoluídos.

## Resultado revisado

- Tidecrest tem silhuetas diferentes de queda, pose lateral abatida, recuperação erguida e vitória; cauda d'água e patas mudam entre quadros.
- Auricrystal diferencia queda lateral, pose baixa, recuperação e vitória; chifre, seis patas e placas da carapaça mudam de modo legível.
- Cindercrest e Bramblefort também exibem quadros diferentes no ciclo de resultado.
- Nos quadros de queda e recuperação, o HUD inferior deixa de atravessar os sprites. O estado ativo restaura os controles/rótulos.
- A 640×360, o menu de modos e os textos de navegação continuam pequenos. A revisão é de viewport Android simulado, sem aparelho físico; portanto, legibilidade tátil em telas reais permanece sem validação.

## Arquivos

- `android-cindercrest-knockdown-recovery-640x360.png`
- `android-cindercrest-match-outcome-640x360.png`
- `android-bramblefort-knockdown-recovery-640x360.png`
- `android-bramblefort-match-outcome-640x360.png`
- `android-tidecrest-knockdown-recovery-640x360.png`
- `android-tidecrest-match-outcome-640x360.png`
- `android-auricrystal-knockdown-recovery-640x360.png`
- `android-auricrystal-match-outcome-640x360.png`

Este registro cobre apenas os quadros observados nesta captura, não toda a matriz de espécies e animações de `PROJECT_SPEC.md` §12. Texturas procedurais e o restante dos estados continuam sob auditoria prioritária.
