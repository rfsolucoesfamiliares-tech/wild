# Adendo operacional prioritário — Anima Wilds

Este adendo aplica a aceleração autônoma solicitada pelo proprietário ao Goal existente. Não cria um Goal separado, reinicia o trabalho nem altera conceito, arquitetura central ou aceitação. `PROJECT_SPEC.md` permanece canônico; todos os seus requisitos continuam obrigatórios. O esclarecimento anterior do proprietário sobre segurança proporcional continua registrado na seção 41.

O texto integral do primeiro adendo prioritário está preservado em `.agent/OPERATING_ADDENDUM_I.md`.
O texto integral do segundo adendo prioritário está preservado em `.agent/OPERATING_ADDENDUM_II.md`; suas diretivas complementam este resumo.
O terceiro adendo prioritário sobre reutilização, contratos e prevenção de retrabalho está preservado em `.agent/OPERATING_ADDENDUM_III.md`.
O quarto adendo prioritário sobre auto-otimização contextual, medições honestas e redução de overhead está preservado em `.agent/OPERATING_ADDENDUM_IV.md`.

Os quatro textos originais estão preservados. Esta política compacta consolida as instruções sobrepostas: manter o Goal e gates integrais; recuperar só o contexto da unidade; escolher tarefas pela dependência/caminho crítico; reutilizar implementações e evidências válidas por hash; medir ganhos e custo antes de automatizar; validar em camadas proporcionais; e corrigir/reverter otimizações sem benefício líquido. Este índice não substitui `PROJECT_SPEC.md`, contratos de domínio nem os critérios das tarefas.


## PRIORIDADE MÁXIMA DO PROPRIETÁRIO — ANDROID

A partir de 2026-12-06, concentre o trabalho do Goal exclusivamente na experiência Android. Esta diretriz prioriza e detalha o mesmo Goal único Anima Wilds 1.0; não reduz os requisitos integrais de `PROJECT_SPEC.md`. Só execute trabalho não Android quando for uma dependência técnica indispensável para entregar/testar Android. A distribuição Android substitui a prioridade anterior de entrega voltada ao PC durante este ciclo.

Ordem prioritária obrigatória:

1. **Orientação paisagem:** iniciar e manter o jogo em landscape em celulares Android; não oferecer rotação retrato involuntária durante partida ou navegação. Preservar áreas seguras e ajustar o layout às proporções reais de telefone.
2. **Menus legíveis em telas pequenas:** adaptar menu principal, seleção, configurações, pausa e demais rotas ao viewport de celular em landscape; controles, textos e foco/toque devem caber, ter tamanho legível e permanecer acessíveis em telas estreitas/baixas, sem clipping ou dependência de mouse.
3. **Controles virtuais de toque:** incluir controle virtual visível durante a jogabilidade Android. O direcional de movimento fica no canto inferior **direito**; botões de comando ficam no canto inferior **esquerdo**, conforme a orientação explícita do proprietário. Suportar movimento diagonal e toques simultâneos, áreas de toque generosas e integração com as ações existentes do jogo.
4. **Feedback háptico:** dar uma vibração breve e sutil ao iniciar toque/acionar controle em dispositivos Android compatíveis. Não vibrar continuamente enquanto o dedo estiver parado/arrastando; não depender do hardware háptico nem bloquear ação quando vibração não existir ou estiver desabilitada.
5. **Verificação e distribuição:** validar orientação, layouts em viewports pequenos, roteamento de toque/combinações de dedos e APK Android no GitHub Actions; gerar novos releases Android somente depois da build e validação. Manter as versões alpha identificadas como teste; não chamar build debug efêmera de release de produção/Play Store.

Implemente primeiro uma rota de jogo representativa, depois reutilize o componente/contrato Android nos demais modos e menus. Não substitua lógica de simulação por UI, não altere o balanceamento para acomodar toque e não considere o simples preset landscape já existente como prova de experiência móvel completa. Registre evidências, limitações reais de dispositivo/emulador e checkpoints.

## PRIORIDADE VISUAL MÁXIMA — QUADROS DE ANIMAÇÃO E TEXTURAS

Durante o jogo, audite explicitamente `PROJECT_SPEC.md` §12 por espécie, forma evoluída, modo e estado. Exija quadros realmente variados, legíveis e específicos da anatomia; alterar apenas posição, rotação, escala ou efeitos não satisfaz animação. Movimento, ataques, salto, queda, aterrissagem, defesa, dano, recuperação e resultados precisam de mais sprites/quadros desenhados ou gerados com variação visual substancial. Texturas procedurais devem ser ricas, definidas, consistentes e específicas por espécie. A introdução não é prova da qualidade do restante. Revise capturas em escala de celular Android, registre lacunas com evidências e continue até cobrir o gate visual. Preserve jogabilidade, hitboxes, determinismo e desempenho Android.

## Execução orientada a dependências

- Use `.agent/tasks.json` como inventário incremental; represente dependências verdadeiras, mantenha em paralelo somente tarefas independentes e seguras, e atualize o caminho crítico/ação seguinte sem criar fases de planejamento prolongadas.
- Priorize arena como núcleo central. Não espere fechar uma fase para avançar outra linha independente.
- Linhas de produção subordinadas ao único Goal: combate; arte; progressão/conteúdo; servidor/multiplayer; mundo/exploração; RPG/minigames/ferramentas comunitárias; áudio; qualidade/distribuição.
- Delegue tarefas delimitadas a subagentes quando disponíveis e úteis. Defina arquivos exclusivos, contratos e critérios; não permita edição concorrente dos mesmos arquivos. O agente principal integra e valida cada resultado. Se a delegação não estiver disponível, use lotes de trabalho locais em paralelo quando seguros.

## Dados, arte e automação

- Prefira motores reutilizáveis, dados declarativos e geradores para conteúdo repetitivo, mantendo diferenciação funcional, anatômica e visual.
- Processe recursos em lotes incrementais, reutilize bases aprovadas e regenere somente o escopo alterado e dependências afetadas. Reserve inspeções integrais para gates/final.
- Automatize validação, simulação, benchmarks, inventário, hashes e atualização de evidências quando isso reduzir trabalho repetitivo.
- Reutilize cache apenas quando ferramentas, entradas e dependências tiverem os mesmos hashes; invalide após alterações relevantes.

## Testes, recursos e integração

- Nível 1: teste focado da unidade. Nível 2: integração dos módulos e contratos afetados. Nível 3: regressão ampla em checkpoints. Nível 4: suíte integral, benchmarks, jornadas e gates antes da entrega.
- Rode tarefas de teste independentes em paralelo quando não disputarem arquivos, processos ou recursos. Não omita testes obrigatórios e não use uma verificação estreita para aprovar critério amplo.
- Detecte processos existentes antes de iniciar trabalhos concorrentes. Preserve processos e arquivos preexistentes; evite saturação de memória, duplicação e compilações conflitantes.
- Antes de baixar/instalar ferramenta de desenvolvimento, confira primeiro os caminhos locais já documentados e suas versões; use caminho absoluto se só faltar no `PATH` (Go 1.27.4 já estava disponível localmente nesta retomada).
- Registre somente ganhos medidos. Mantenha builds internos jogáveis, preparando exportação e distribuição com antecedência; não publique nem faça push sem autorização.

## Persistência e comunicação

- Use buscas direcionadas, diffs e índices; não releia nem reescreva arquivos inalterados sem necessidade. Logs extensos ficam em evidências, com resumo curto nos documentos operacionais.
- Em cada unidade, atualize critérios/dependências, implementação, progresso, retomada, estado, checkpoint e evidências reproduzíveis.
- Não aprove gates sem evidência. Não use placeholders para satisfazer conteúdo e não reduza quantidades, qualidade, funcionalidades ou escopo para acelerar.
- Continue autonomamente até que a auditoria integral prove todos os requisitos e executáveis finais estejam disponíveis; mantenha o Goal ativo antes disso.
- Use execução determinística/por lotes onde houver benefício líquido, cache por identidade real de entradas, validação automática com autocorreção segura e simulação sem render quando use o mesmo núcleo de regras. Meça ganhos; 50–70% é meta, nunca resultado presumido.
- Classifique tarefas incrementalmente como determinísticas, parametrizáveis, paralelizáveis, criativas ou críticas. Priorize arena, motor de combate, progressão, criaturas, fusões, integração gráfica, multiplayer, persistência e empacotamento; geração não deve bloquear sistemas utilizáveis.
- Prefira testes focados, integração e regressão ampla em checkpoints, guardando a validação integral obrigatória para a entrega. Use geração visual especializada só quando adequada, inspecione amostras por família e nunca conte recolorações/variantes superficiais como arquétipos completos.
- Antes de construir componente novo, procure implementação local, API nativa, biblioteca/dependência já fixada e contratos/testes existentes; faça isso proporcionalmente à complexidade. Reuse/adapte quando reduzir o custo total sem degradar qualidade, licença, integridade do multiplayer ou arquitetura. Não faça refatoração estética de componente estável.
- Defina interfaces mínimas antes de dividir trabalho concorrente. Faça uma unidade representativa completa antes de escalar geradores, verifique consumidores e dependências antes de alterar schemas/contratos e preserve bases aprovadas com hashes, manifestos e checkpoints.
- No checkpoint, ajuste estratégia somente para gargalos observados no caminho crítico. Compare custos/benefícios com dados existentes; declare ganhos como medidos, estimados ou desconhecidos, nunca presuma os 50–70% de meta anteriores nem some ganhos teóricos. Reuse `.agent/dependencies.json`, decisões, reports e logs existentes; não crie dashboards/sistemas paralelos. Realoque agentes e processos conforme benefício/concorrência, valide integração e registre falhas corrigidas uma vez.
- Observação operacional deste checkpoint: runner v4 executa lotes Godot seriais (~um núcleo), enquanto processos Godot longos já existentes elevam contenção e podem causar timeout em smokes E2E. Manter o benchmark íntegro; executar testes focados e concorrentes apenas quando recursos/arquivos forem independentes. Uma colisão de kind entre AW v1 e v3 foi diagnosticada por E2E, corrigida com validação por versão e comprovada no rerun; não se atribuiu a falha à contenção.


## PRIORIDADE DE QUALIDADE ARTÍSTICA — QUADROS DE ANIMAÇÃO

O proprietário observou que animações visíveis parecem depender sobretudo de reposicionamento e variação de escala, sem quadros ilustrados suficientemente distintos, e que texturas procedurais atuais parecem pobres. A tela de entrada é a única referência que considera bem definida. Trate isso como lacuna prioritária de critérios já existentes em `PROJECT_SPEC.md` (direção artística premium, processo de avaliação visual e sistema híbrido de animação 2D nas seções 7, 9 e 12), sem restringir o trabalho à tela inicial.

Após a pausa e navegação Android atualmente em execução, a próxima unidade Android prioritária deverá auditar as criaturas e estados de animação realmente visíveis em telefone landscape e entregar uma vertical slice visual representativa: sprites com quadros desenhados distintos e silhuetas/poses de ação próprias, animação quadro a quadro com textura legível no viewport Android, mantendo a anatomia e a identidade por espécie. Variação de posição, escala, squash-and-stretch e efeitos permanecem complementos e não contam como substitutos de quadros visuais diferentes. Comparar idle/locomoção/ataque em contact sheets e captura renderizada; verificar alinhamento/recorte e regressões de hitbox, leitura e desempenho; registrar o escopo ainda pendente antes de expandir para demais espécies e estados. Não afirmar melhoria artística com base só em contagem de arquivos, geração procedural ou screenshots da entrada.

### Critério visual contínuo do Goal

Audite explicitamente as espécies e estados de animação previstos na seção 12 de `PROJECT_SPEC.md`. Cada ação durante gameplay deve usar quadros realmente variados, específicos da anatomia e legíveis em escala de celular: movimento, ataques, salto, queda, aterrissagem, defesa, esquiva, dano, recuperação e resultados. Não aceite apenas reposicionamento, rotação, escala ou squash-and-stretch como animação; produza mais sprites/quadros com diferença visual substancial. Texturas procedurais pobres também precisam ser elevadas com material definido, consistente e específico por criatura, região ou modo. A introdução não demonstra qualidade do restante do jogo. Examine capturas de runtime em 800×360 e dimensões menores, registre limites de leitura, recorte e áreas não preenchidas, e mantenha a matriz de lacunas aberta até todos os estados/famílias previstos receberem cobertura. Preserve hitboxes, determinismo e memória/desempenho Android.

### Evoluções incluídas no critério visual

As formas evoluídas fazem parte da auditoria de espécie/anatomia da §12. Uma forma evoluída não deve cair para o desenho da espécie-base durante movimento ou ação quando sua arte estiver habilitada. As quatro formas evoluídas têm tiras próprias de MOVE/RUN/idle integradas à arena; exploração passou a reutilizar as tiras de idle/run das quatro formas. Isso não cobre ainda ataques/defesa/dano/recuperação/resultado de todas as formas nem substitui a captura visual runtime em tela Android. Manter todas essas lacunas explícitas e abertas.

## Atualização de auditoria visual — checkpoint 0231

A prioridade visual máxima inclui inspeção explícita das espécies, formas e estados de animação da §12 de `PROJECT_SPEC.md`: quadros realmente desenhados ou gerados com substancial variação anatômica, além de texturas ricas e específicas. A entrada do jogo nunca serve como evidência de qualidade para gameplay. Em 2026-12-06, as capturas de ataques básicos evoluídos foram confirmadas em runtime Android landscape 640×360 para Cindercrest e Bramblefort; evidência `.agent/evidence/android-evolved-basic-attacks-alpha24.md`. Essa entrega cobre somente dois ataques básicos. Todas as lacunas descritas na evidência e a auditoria do restante da §12 permanecem obrigatórias e abertas.

## Atualização de auditoria visual — checkpoint 0232

Cindercrest e Bramblefort também passaram a ter quatro quadros realmente distintos para ataques pesados, verificados em captura runtime landscape 640×360 e smoke sem mutação de determinismo. Registro `.agent/evidence/android-evolved-heavy-attacks-alpha25.md`. Especial, defesa, dano, recuperação/resultado das formas evoluídas e cobertura global de `PROJECT_SPEC.md` §12 continuam sem aprovação.

## Atualização de auditoria visual — checkpoint 0233

Cindercrest e Bramblefort agora têm quatro quadros desenhados e específicos para ataque especial, capturados e revisados em runtime 640×360; o smoke confirma quadros distintos e determinismo intacto. Evidência `.agent/evidence/android-evolved-special-attacks-alpha26.md`. Isso atende somente o estado especial dessas duas formas. Defesa, dano, queda/aterrissagem, recuperação e resultados, demais espécies/formas/modos, texturas e handset seguem abertos conforme `PROJECT_SPEC.md` §12.

Release alpha26 validada: workflow `47646347892` exportou e publicou o APK arm64 de 106.313.321 bytes; SHA/ZIP, package e assinatura passaram, com strips especiais presentes e folhas brutas fora do APK. Registro `.agent/evidence/android-release-v0.1.0-alpha.26.md`. O gate global continua ativo.

## Atualização de auditoria visual — checkpoint 0234

Cindercrest e Bramblefort agora usam quatro poses desenhadas específicas para defesa e reação a dano. Smoke e provenance confirmam frames diferentes e simulação preservada; quatro capturas em runtime landscape 640×360 foram revisadas. Evidência `.agent/evidence/android-evolved-defense-hit-reaction-alpha27.md`. Esta não é validação em aparelho físico. Demais ações, formas, espécies/modos, textura e §12 permanecem abertos.

Release alpha27 validada: Actions `47648515364` exportou e publicou APK arm64 de 110.541.670 bytes; SHA/ZIP e package/assinatura foram conferidos, e as quatro tiras novas estão no pacote sem fontes brutas. Evidência `.agent/evidence/android-release-v0.1.0-alpha.27.md`. Auditoria ampla continua aberta.

### Atualização visual — checkpoint 0235

A auditoria visual também inclui knockdown/recuperação e resultado de partida das formas evoluídas. Cindercrest e Bramblefort agora têm quatro poses desenhadas por ciclo; smoke confirma seleção distinta e estado determinístico preservado. Capturas 640×360 revisadas e limites restantes: `.agent/evidence/android-evolved-recovery-outcome-alpha28.md`. Isto não substitui o gate §12 completo nem validação em aparelho Android físico.
