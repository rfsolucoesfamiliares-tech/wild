# Checkpoint 0266 — Android alpha62

## Unidade
Forçar a orientação Android em paisagem fixa após o relato de que versões recentes ainda iniciavam em retrato; corrigir uma sobreposição tátil encontrada na revisão de telefone.

## Alterações
- Projeto, preset Android e reassert de runtime usam `SCREEN_LANDSCAPE` / valor `0`.
- Actions valida o manifesto Android compilado e exige `landscape` fixo.
- Botões do topo da Arena foram espaçados após a asserção de hitboxes de UI detectar interseção.

## Verificação local
Godot 4.7.2: smokes de menu pequeno, cobertura móvel (800×360 e 720×320), controles táteis e pausa/retorno passaram.

## Pendente
Godot 4.6.1 CI; APK compilado e manifesto; release alpha62, checksum/ZIP; teste em aparelho; lacunas restantes da auditoria §12.
