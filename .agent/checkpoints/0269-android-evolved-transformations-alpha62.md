# Checkpoint 0269 — transformações evoluídas em escala de telefone

## Unidade
Revisar as quatro transições v2 no runtime Android a 800×360 e reconciliar proveniência das versões históricas.

## Evidência e validação
- Actions `47753308911`, export job `146410892197`: captura, smokes Android/mobile, proveniência, export APK e manifesto fixo `landscape` passaram.
- Cinco fases do runtime por evolução, com HUD/rival, estão retidas em `.agent/evidence/android-evolution-transition-v2-*-alpha62-800x360.png`.
- Cindercrest, Bramblefort, Tidecrest e Auricrystal mostram anatomia intermediária legível e específica. Smoke confirma quadros distintos, determinismo e reversão.
- Proveniência v1 agora aponta para as tiras v2 substitutas; entradas v2 citam as capturas desta execução.

## Pendente
Auditar os demais estados e modos previstos em `PROJECT_SPEC.md` §12 e validar em aparelho Android físico.
