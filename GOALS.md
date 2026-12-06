# Goals

Existe um único Goal persistente ativo: concluir Anima Wilds 1.0 segundo `PROJECT_SPEC.md`. As fases e gates são subdivisões desse Goal, não objetivos separados.

## Prioridade vigente — Android

Por determinação do proprietário, o trabalho a partir de 2026-12-06 é exclusivamente voltado ao Android. Prioridades: landscape; menus legíveis e adaptados a telas pequenas; controles virtuais de toque com direcional no canto inferior direito e botões no esquerdo; vibração tátil breve e sutil em hardware compatível. Critérios completos e ordem estão em `.agent/OPERATING_ADDENDUM.md`, que complementa sem reduzir `PROJECT_SPEC.md`.

## Estado

- Goal nativo Codex: ativo.
- Identificador nativo da thread: `01a23e5c-67fe-7a61-b23f-4db0c543bf17`.
- Foco ativo: adaptação Android da experiência completa. Paisagem, menus responsivos, configurações acessíveis por toque e controles táteis/hápticos passaram nos smokes locais e no Actions; alpha `v0.1.0-alpha.3` publicada. Auditoria de safe-area usa o retângulo fornecido pelo runtime; validação em dispositivo físico segue pendente.
- Próximo marco: criar um fluxo touch-first para pausar/retomar e sair de partidas, depois continuar os requisitos integrais Android de Anima Wilds 1.0.
- Não marcar como concluído enquanto os critérios finais da especificação não estiverem verificados.
- A segurança online de 1.0 deve ser prática e proporcional a um jogo de PC; validação autoritativa e controles básicos permanecem, sem requisito de hardening empresarial ou auditoria independente (adendo do proprietário em `PROJECT_SPEC.md`, seção 41).
