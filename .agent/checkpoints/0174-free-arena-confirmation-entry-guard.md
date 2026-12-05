# Checkpoint 0174 — confirmação obrigatória para Free

- `_start_arena_ruleset("free")` exige uma concessão de confirmação de uso único. Só o evento confirmado de um aviso pendente concede a entrada; cancelamento limpa a autorização.
- O smoke confirma que chamada direta ao start com aviso visível e chamada direta ao handler sem prompt não entram em Free; confirmar o diálogo entra e nova chamada direta é recusada. Hash de Casual preservado antes da confirmação.
- `arena_ruleset_smoke` e suíte integral `make test` passaram. Evidência `.agent/evidence/free-arena-confirmation-entry-guard-v1.md`.
- Próxima ação: compilar e verificar artefato com GitHub Actions; continuar aceitação Casual/Free e seção 14. Goal, GATE-08 e tarefas-pai seguem abertos.
