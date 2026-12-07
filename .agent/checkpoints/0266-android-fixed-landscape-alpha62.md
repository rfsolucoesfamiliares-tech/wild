# Checkpoint 0266 — Android alpha62

## Unidade
Forçar a orientação Android em paisagem fixa após o relato de que versões recentes ainda iniciavam em retrato; corrigir uma sobreposição tátil encontrada na revisão de telefone.

## Alterações
- Projeto, preset Android e reassert de runtime usam `SCREEN_LANDSCAPE` / valor `0`.
- Actions valida o manifesto Android compilado e exige `landscape` fixo.
- Botões do topo da Arena foram espaçados após a asserção de hitboxes de UI detectar interseção.

## Verificação
- Godot local 4.7.2: smokes de menu pequeno, cobertura móvel (800×360 e 720×320), controles táteis e pausa/retorno passaram.
- Actions validação `47749531252` passou; release Actions `47749879558`, export `146400027344`, publish `146401031812` passaram no Godot 4.6.1. O gate do APK compilado confirmou paisagem fixa.
- APK baixado: 158.028.525 bytes, SHA-256 `910a072ea84c933fff053e682488b48f8791c5cb7db4532c574da254115c7ac7`; checksum publicado e ZIP íntegro. Tag [v0.1.0-alpha.62](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.62).

## Pendente
Teste em aparelho Android; estados e texturas restantes da auditoria global §12.
