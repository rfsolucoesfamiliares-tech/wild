# Progresso

## 2026-12-04 — Cenário artístico Mosslight

- Cenário do bosque recebeu placa artística 2D original, reproduzível e integrada à exploração; o portal foi alinhado pela captura OpenGL. Importação, smoke focal e validador de hashes passaram. Evidência `.agent/evidence/exploration-mosslight-1280x720.png`; checkpoint `0052-mosslight-backdrop.md`. A licença de redistribuição continua pendente da definição da licença open source do projeto, sem aprovação de gate global.

## 2026-12-04 — Inventário animal, base persistente v1

- Adicionada uma bolsa local separada do perfil XP, com seis charms animais, compra, venda, recompensa de moeda e equipamento por criatura; a chave de origem torna os prêmios repetidos idempotentes e cópias extras viram moeda. Smoke e validação de catálogos passaram. Evidência `.agent/evidence/equipment-inventory-v1.md`; checkpoint `0053-equipment-inventory-store.md`. A unidade maior de economia PvE permanece em progresso porque falta ligar recompensas, loja/UI e runtime.

## 2026-12-04 — Comerciante Moss Badger, fluxo local v1

- Conectei a bolsa ao texugo comerciante na exploração: presente de amizade único, compra de seis charms, escolha de criatura e equipamento individual persistente. Os smokes de loja, bosque, fluxo entre cenas e inventário passaram; validadores e captura OpenGL 1280×720 também passaram/revisada. Evidência `.agent/evidence/equipment-exploration-shop-v1.md`; checkpoint `0054-equipment-exploration-shop.md`. Os atributos ainda não entram no combate PvE e outras fontes de tokens/UI permanecem pendentes.

## 2026-12-04 — Regras locais de Casual e Free

- Added arenas locais Casual/Free em estado de implementação parcial: seleção determinística por experiência/poder usando nível persistido; crescimento de combate por nível; Free com aviso de confirmação e recompensas locais normais; retorno a Exhibition restaura roster-base.
- Smoke direcionado repetido passou; os hashes Exhibition/Casual/Free permanecem distintos (`8c26224d…`, `0043d95a…`, `81ad0297…`). Um `make test` integral havia passado em checkpoint anterior; a suíte integral ainda não foi repetida após o inventário/loja. Evidência atualizada: `.agent/evidence/arena-rulesets-local-v1.{md,json}`.
- A unidade permanece aberta: inventário e loja persistentes já existem, mas o matcher ainda não consome os equipamentos por criatura e os charms ainda não alteram combate PvE. Sem aprovação de gate; coeficientes de crescimento provisórios. Próxima ação: conectar loadout/equipamento ao runtime, usar estratos reais no matchmaking e expandir o laboratório de balanceamento.

## 2026-12-03

- Goal único nativo criado e ativo.
- Especificação integral copiada para `PROJECT_SPEC.md` (80.307 bytes; SHA-256 `9735540430b82d34cca8588da594d162914739f03b1c25d7393812a7bfa331b6`).
- Confirmado diretório sem código preexistente e sem repositório Git.
- Fase 0 concluída localmente: Git iniciado, documentação persistente, Godot 4.6.1 confirmado e bootstrap 2D importado.
- Primeiro slice funcional de arena implementado; quatro criaturas-base produzidas/derivadas, todas selecionáveis no combate.
- Teste automatizado da arena passou para configuração, seleção das quatro criaturas (Q), aproximação da IA, esquiva, golpe, habilidade especial, resultado e revanche. Um erro de sintaxe durante a implementação foi corrigido antes do último teste aprovado.
- Hit/hurt boxes determinísticas agora verificam direção, alcance e profundidade; a IA usa a mesma regra. A esquiva concede invulnerabilidade breve e acertos mostram flash. `make test` passou cobrindo os casos.
- Máquina de estados visuais adicionada e coberta pelo teste: idle, movimento, ataque, esquiva, hit e nocaute, incluindo retorno a estado ativo na revanche. Os estados atuais transformam um único sprite, ainda sem spritesheets de animação.
- Capturas reais renderizadas em 960×540, 1280×720 e 1920×1080 e inspecionadas; evidências em `.agent/evidence/`.
- O Goal geral continua ativo. GATE-01 ainda exige pipeline de build realmente reproduzível; GATE-02 e os demais permanecem em progresso.
- Catálogos de combate em JSON agora contêm 12 classes, 12 elementos, quatro perfis jogáveis e todas as 66 combinações não ordenadas para cada sistema de fusão; gerador determinístico e validador verificam as matrizes e seus hashes.
- A arena lê os perfis declarativamente. F/G ativam fusões; atributos modificam dano, movimento e recarga, e o golpe elemental executa estados. Teste cobre Magma (queimadura e desequilíbrio) e Névoa (lentidão e empurrão). `make test` passou com importação, arena, ativos e conteúdo.
- Nova captura renderizada do HUD foi inspecionada em `.agent/evidence/arena-content-1280x720.png` (1280×720). A cena atual ainda não cumpre toda a prova de qualidade visual da especificação.
- `arena.combat_content_catalog`, arte de evolução, XP local e a cena-grove estão registrados como subitens concluídos. `arena.vertical_slice` continua em progresso: faltam evolução ramificada, comportamentos distintos e balanceados em toda a matriz, animações por frames e polimento de iluminação/áudio.
- Produzi e integrei as evoluções Cindercrest (raposa) e Bramblefort (texugo), com alpha, fontes/prompt/hashes e normalização determinística 512×512. As formas ficam selecionáveis com V a partir do nível 10; o smoke test valida sprite, nome e bloqueio até atingir nível. Capturas OpenGL inspecionadas: `.agent/evidence/arena-cindercrest-1280x720.png` e `arena-bramblefort-1280x720.png`.
- Teste novamente passou após a integração: import Godot, smoke de arena, validação dos seis sprites de criaturas, dois áudios e pipelines, e validação dos catálogos. Evoluções ramificadas e mudanças de capacidades continuam pendentes.
- A primeira fatia de progressão individual está integrada: partidas ativas concedem XP, vitórias acrescentam bônus, nível sobe até 100, perfil local preserva XP/nível/partidas/vitórias, e a evolução da raposa/texugo fica selecionável a partir do nível 10. Smoke test verifica bloqueio pré-requisito, desbloqueio, salvamento e recarga usando arquivo isolado removido ao final.
- Ajustei a captura para exibir a linha de nível no céu livre, sem cobrir os personagens. Capturas foram refeitas e revisadas depois da mudança.
- `scenes/exploration.tscn` oferece o bosque Mosslight: tiles determinísticos em coordenadas mundiais, câmera seguindo a criatura, troca de elenco compartilhada entre cenas, portal de arena e texugo errante. T alterna entre bosque e arena rápida; Enter abre o portal próximo.
- `exploration_smoke` passou verificando tile repetível, movimento, seleção preservada, proximidade do portal e movimento autônomo do NPC. A captura OpenGL `.agent/evidence/exploration-mosslight-1280x720.png` foi inspecionada; o cenário ainda é protótipo, sem biomas, streaming ou persistência ambiental.
- O último `make test` passou com os três smoke tests (`arena`, `exploration`, `scene_flow`), importação Godot, validação de arte/proveniência e matrizes 66+66 de fusão. O fluxo arena → bosque → arena preserva a criatura selecionada.
- As 12 classes receberam mecânicas especiais únicas, consumidas pelo combate e herdadas em pares pela fusão: proteção, marca, cura, controle, alcance, esquiva, impulso e demais assinaturas do catálogo. `class_mechanics_smoke` confere os efeitos e a interação de alcance Elementalista+Atirador. O `make test` completo passou após a integração. Os valores ainda não estão balanceados e as matrizes completas de fusão continuam pendentes.
- Criei e integrei a primeira animação desenhada por quadros: tira RGBA de respiração ociosa da raposa, com quatro quadros e procedência/prompt/hash registrados. A arena usa o ciclo em idle, volta ao primeiro quadro durante ataque/esquiva/dano e mantém a forma evoluída sem recorte da tira. `arena_smoke` percorre os quatro quadros e verifica o loop. `make test` passou integralmente; captura real OpenGL 1280×720 inspecionada em `.agent/evidence/arena-fox-idle-1280x720.png` (SHA-256 `5ec78232245a51904f96e675262fcbeec8b350c784c6fd8d856b0fd73e985f13`).
- Estendi a animação Idle ao texugo Brambleback com arte própria e escala de enquadramento maior para sua silhueta larga; a raposa continua no primeiro plano. `arena_smoke` agora verifica a folha do texugo, seleção do terceiro frame ocioso e fallback single-frame de lontra e besouro. `make test` passou integralmente. A captura OpenGL de ambas as espécies foi inspecionada em `.agent/evidence/arena-dual-species-animation-1280x720.png` (SHA-256 `72cb1b6ff4f6eadd5b234363bf9c725305fdde8f49d1851235b5508eb7dcb0da`).
- Completei o loop Idle para lontra e besouro, com formas distintas e escala própria por espécie; todo o elenco-base agora usa quatro quadros durante repouso. Smoke, hash/alpha/dimensões/proveniência e `make test` passaram. Executei Godot/OpenGL e capturei cada criatura em 1280×720; revisei as quatro imagens para verificar proporção, legibilidade e aderência à silhueta-base. Evidências e hashes estão em `.agent/evidence/arena-smoke-test.md`.
- Acrescentei perfil procedural Move individual para as quatro espécies (ritmo, balanço, compressão e inclinação). O smoke test comprova quatro resultados diferentes; rodei OpenGL e inspecionei capturas MOVE individuais em 1280×720. Raposa, texugo, lontra e besouro preservam formas distintas e legíveis; a animação continua limitada a transforms, sem ciclos desenhados por frames. `make test` passou.
- Golpes básicos e esquiva ganharam fases temporizadas e perfis por espécie: antecipação → impacto → recuperação; carga → burst → assentamento. A IA também só causa dano no impacto. Recuo de hit é amortecido. `make test` passou (arena, classes, exploração, fluxo de cenas, validadores de arte e conteúdo). Seis capturas OpenGL 1280×720 foram revisadas; antecipação/impacto/recuperação, carga/burst e hit estão em `.agent/evidence/arena-fox-*-1280x720.png`. São transforms procedurais, e especiais ainda não usam essa sequência.
- A arena agora tem ataque pesado e guarda direcional. `arena_smoke` passou para dano/alcance maiores após a antecipação pesada e bloqueio parcial apenas no lado protegido. Capturas OpenGL 1280×720 de impacto pesado e guarda foram inspecionadas. `make test` passou integralmente.
- Adicionei golpes direcionais de pista com W/↑+Espaço e S/↓+Espaço; funcionam também com o golpe pesado. Hitboxes 2D independentes acertam a pista escolhida e os arcos/poses mostram a direção. Smoke e captura OpenGL para cima/baixo passaram/revisados; `make test` passou.
- Element Burst ganhou canalização, quadro ativo e recuperação temporizados; dano e efeitos de fusão agora aguardam impacto e um acerto recebido pode interromper o cast. `make test` passou; capturas OpenGL 1280×720 de charge/impact/recovery foram inspecionadas.
- Combos limitados adicionados com perfis por espécie: máximo de três impactos, dano reduzido a cada acerto, janela só após hit conectado e hitstun com controle restrito. Whiff e quarto golpe não cancelam; impacto interrompe o ataque pendente do rival. HUD e capturas mostram o contador; `make test` passou. O próximo checkpoint prioriza tick fixo de 60 Hz e reprodutibilidade.
- A arena agora avança sua lógica de combate em ticks físicos fixos de 60 Hz. A entrada é capturada como snapshot por tick, ações discretas entram numa fila, e animação/HUD/partículas continuam no ciclo de renderização. Cada tick registra entrada, comandos consumidos e SHA-256 do estado. `combat_determinism_smoke` repetiu 90 ticks com os mesmos eventos de teclado e movimento, variando renderização de 60 para 144 Hz: os registros e hashes finais coincidiram. `make test` passou integralmente. Checkpoint de implementação: `f484777`.
- Controles remapeáveis concluídos: 15 ações com padrões de teclado/gamepad, painel rolável, captura por tecla/botão/eixo, persistência `user://`, bloqueio de conflitos e restauração dos padrões. O remapeamento preserva os bindings do outro dispositivo e pausa o combate. Smoke verifica vetor digital, rebind independente/persistido, conflito, pausa e comando chegando ao tick; `make test` passou integralmente. Captura OpenGL do painel inspecionada em `.agent/evidence/arena-controls-panel-1280x720.png`. Commit `8b8fdf4`; Goal permanece ativo.
- A arena ganhou corrida e salto com altura virtual, ambos incluídos no tick determinístico e remapeáveis. Perfis individuais das quatro espécies controlam velocidade de corrida e arco de salto; golpes aéreos alcançam o plano terrestre com ajuste de hitbox e golpes no chão passam abaixo do jogador em altura suficiente. Guarda recém-pressionada abre janela de contra-ataque frontal de 0,14 s, interrompendo e punindo o rival; fora dela permanece a guarda parcial. Smoke e validador cobrem os casos; `make test` passou. Capturas OpenGL de corrida/salto/queda/contra foram inspecionadas. Checkpoint `e7878c7`.
- Hitstop configurável, stagger, derrubada e recuperação concluídos. Impactos aplicam 2–6 ticks conforme tipo e congelam timers/poses; comandos ficam na fila e são registrados até a execução. Stagger acumulado derruba ao threshold configurado; a criatura fica protegida no chão, pode levantar naturalmente ou encurtar a espera com light/jump, e recebe invulnerabilidade temporária de recuperação. `impact_state_smoke` e replay determinístico passaram; `make test` integral passou. Capturas de derrubada/recuperação inspecionadas. Checkpoint `8e47a43`.
- Primeiro subitem de equipes concluído: arena local 2v2 com quatro criaturas, companheiros autônomos, alvos e hitboxes independentes, dano por combatente, nocaute de equipe e revanche. Hash do replay agora inclui estado dos quatro atores. `team_arena_smoke` passou e `make test` integral passou. Captura OpenGL 1280×720 revisada em `.agent/evidence/arena-team-2v2-1280x720.png`; critérios e limites em `.agent/evidence/team-arena-smoke.md`. A tarefa mais ampla `arena.multifighter_modes` segue aberta: referências principais ainda são legadas e a matriz de modos, cooperação e multiplayer não foi implementada.
- Subunidade local concluída: botão de modo oferece 1v1, 2v2, 3v3 e 4v4; HP agregado escala pelo elenco, e aliados são recriados e resetados ao trocar de tamanho. `team_arena_smoke` verifica todos os tamanhos, reset e trocas dinâmicas; `make test` integral passou. Capturas OpenGL 1280×720 de 2v2 e 4v4 revisadas; critérios e limites em `.agent/evidence/local-team-sizes.md`. A tarefa `arena.multifighter_modes` segue aberta: FFA, demais regras de arena, cooperação, bots selecionáveis, online e refatoração completa do núcleo continuam pendentes.
- FFA local para oito participantes implementado no ciclo de modo. Alvos são outros sete combatentes individuais; ataques e especiais escolhem inimigos ativos, bots processam estados, e a luta termina pelo último sobrevivente. `team_arena_smoke`, replay FFA de 90 ticks e `make test` integral passaram. A captura OpenGL `.agent/evidence/arena-free-for-all-1280x720.png` foi inspecionada; detalhes e limites em `.agent/evidence/free-for-all-smoke.md`. A matriz maior de arena e multiplayer permanece aberta.
- Sobrevivência por ondas adicionada ao ciclo de modo: dois inimigos na primeira onda, até quatro depois, HP/dano escalam e o HP do jogador persiste entre ondas; derrota informa ondas vencidas e revanche retorna à onda 1. A criação da próxima onda ocorre depois da iteração do tick. `team_arena_smoke`, replay determinístico de 90 ticks e `make test` integral passaram. Captura OpenGL 1280×720 inspecionada e hash registrado em `.agent/evidence/survival-waves-smoke.md`. Checkpoint `a9694c1`. A unidade está implementada; não aprova o gate de arena nem conclui `arena.multifighter_modes`. Próximos modos da unidade: desafio contra chefe e treinamento livre.
- Primeiro chefe de arena integrado: Crowned Rootback tem sprite animal original transparente, três fases, Root Sweep/Moss Quake telegrafados, ataques escalados, vulnerabilidade explorável, chamadas/impactos sonoros próprios e bônus de 250 XP. `team_arena_smoke`, replays determinísticos de 90 ticks, `make test` e validador de arte/áudio passaram. Captura OpenGL revisada; detalhes e hashes em `.agent/evidence/boss-challenge-smoke.md`. Checkpoint `fdf0811`. É uma amostra executável, não satisfaz os 16 chefes nem a cobertura cooperativa/chefes de exploração exigidos.
- Treinamento livre agora segue o chefe no ciclo de modos. O texugo fica passivo, dano do jogador é bloqueado, o alvo se recupera automaticamente, e o HUD conta dano e melhor combo; Enter reinicia o exercício. Smokes de recuperação/reset e replay determinístico, `make test` e captura OpenGL 1280×720 passaram. Evidência `.agent/evidence/free-training-smoke.md`. O modo implementado é a base; ferramentas avançadas de treino ainda não existem. Checkpoint `307d20e`.

- Primeiro encontro cooperativo local de chefe implementado e verificado: uma criatura humana + aliada de IA versus Crowned Rootback. IA aliada ataca o chefe; Root Sweep/Moss Quake miram o membro ativo mais próximo; KO do aliado não encerra a partida; revanche e bônus de 350 XP funcionam. Smoke, replay determinístico de 90 ticks, `make test` integral e captura OpenGL revisada passaram. Evidência `.agent/evidence/cooperative-rootback-boss.md`; checkpoint `0016-cooperative-rootback-boss.md`. O modo não implementa co-op entre humanos ou rede e não cobre os demais chefes/torneios. `arena.multifighter_modes` permanece em progresso; nenhum gate foi aprovado.

- Publicadas regras de exibição local de torneio versão 1.0.0, explicitamente não ranqueadas e sem normalização, mais motor determinístico de chave eliminatória para quatro participantes. A chave exige seed, registra hash exato do JSON público, bloqueia a final até duas semifinais válidas e permite salvar/revalidar resultado/campeão. Smoke cobre seeding, transições, placares inválidos e tampering; `validate_content.py` e `make test` passaram. Evidência `.agent/evidence/tournament-bracket-v1.md`; checkpoint `0017-tournament-bracket-v1.md`. A UI, partidas reais, séries longas, ranking, online e balanceamento seguem pendentes; `arena.multifighter_modes` continua em progresso e nenhum gate foi aprovado.

- Primeiro modo de combate automático entre IAs implementado: duelo local roster-driven 1v1, IA azul com movimentação, ataque/especial, defesa/contra e recuperação contra IA rival. Entradas humanas de combate são ignoradas; perfis/XP não recebem recompensas. `ai_only_smoke` comprovou dois jogos completos com logs e hashes idênticos e perfil inalterado; `team_arena_smoke` validou entrada/saída; `make test` passou integralmente. Captura OpenGL revisada em `.agent/evidence/arena-ai-only-1280x720.png`; evidência e limites em `.agent/evidence/ai-only-duel.md`; checkpoint `0018-ai-only-duel.md`. O modo é local 1v1, ainda sem AI-only em equipes ou integração da chave de torneio. `arena.multifighter_modes` segue em progresso; gates não aprovados.

- Chave de torneio v1.1 conectada à arena: botão `TOURNAMENT` inicia 1 humano + 3 bots; semifinal e final humanas usam golpes da partida real, semifinal restante roda em combate AI-only, sem simular resultado por sorteio. O jogador avança após cada confronto; recorde JSON por torneio é salvo em `user://tournaments` e verifica regras/hash/seed/placares/campeão. Fusões, evolução e recompensas de perfil ficam desativadas conforme regras da exibição. `tournament_flow_smoke`, `tournament_bracket_smoke`, `make test` com onze smokes e captura OpenGL foram aprovados/revisados. Evidência `.agent/evidence/tournament-flow-v1_1.md`; checkpoint `0019-tournament-playable-local.md`. É protótipo local não ranqueado; não há normalização ou adversários humanos e os bots não são competitivamente simétricos. Parent `arena.multifighter_modes` continua aberto; gates não aprovados.

- Implementada telemetria local JSONL por combate e baseline AI-only com as mesmas regras de movimento, corrida, ataques, dano e mobilidade para os dois lados; habilidades sem contraparte ficaram desativadas para ambos. `ai_only_smoke` verificou repetição exata e troca de lado no par Ember Fox × Moss Badger; Ember venceu nos dois lados, portanto não há viés lateral demonstrado nesse único confronto, mas a vantagem de criatura exige matriz maior. `make test` passou. Evidência `.agent/evidence/ai-side-symmetry-telemetry.md`; checkpoint `0020-ai-side-symmetry-telemetry.md`. A arena competitiva/casual/livre e laboratório com 100.000 combates seguem pendentes; nenhum gate aprovado.

- Matriz headless AI-only cobre 6 pares não ordenados × 2 lados: 12/12 combates completos, zero timeout. Runner `make benchmark-mirror` foi executado duas vezes com JSON byte-idêntico (SHA-256 registrado). Cinco pares preservaram o vencedor ao espelhar o lado; Ember Fox × Amber Beetle foi exceção e aponta problema aberto. Na amostra: Ember 5, Amber 5, River Otter 2, Moss Badger 0. `make test` passou. Evidência `.agent/evidence/ai-mirror-matrix-v1.md` e relatório `.json`; checkpoint `0021-ai-mirror-matrix.md`. Não aprova balanceamento: agentes/fusões/modos ainda faltam e 100.000 simulações continuam exigidas.

- Experimento de simetria: blue e red passaram a decidir sobre o mesmo snapshot do início do tick, e a matriz foi repetida com saída determinística. A exceção Ember/Amber persistiu; isso descarta apenas a assimetria específica de atualização sequencial de posições, não as demais diferenças entre atores. `make test` passou; investigação segue aberta no checkpoint `0022-ai-mirror-tick-snapshots.md`.

- Instrumentação do par Ember/Amber adicionou eventos de ataque por tick e alinhou a fila de intenção dos dois lados. O JSON da matriz permanece idêntico ao reexecutar; 5/6 pares invariantes, Ember/Amber continua exceção. O trace mostra golpes de Amber/Ember interrompidos em ordem diferente após a troca de lados. `make test` passou; nenhuma calibração foi presumida. Checkpoint `0023-ai-attack-event-trace.md`.


- Agentes de combate iniciais agora aceitam cinco políticas determinísticas (`aggressive`, `defensive`, `opportunistic`, `beginner`, `random_controlled`) e as decisões alimentam a arena AI-only real. Sementes estáveis por agente e estado do RNG no hash permitem replay. `ai_only_smoke` cobre repetição e diversidade de decisões. `make benchmark-styles` mede os seis pares do elenco-base em ambos os lados para cada estilo: 60/60 partidas completas, zero timeouts; duas execuções produziram relatório JSON idêntico. 27/30 pares estilo × espécie passaram simetria lateral e três divergiram. É evidência diagnóstica, não balanceamento: cinco de doze estilos, só quatro espécies-base, sem classes/elementos/fusões estratificados, intervalos estatísticos ou as 100.000 simulações exigidas. Evidência `.agent/evidence/ai-style-matrix-v1.md` e `.json`; nenhum gate aprovado.


- As doze categorias de agente da especificação agora têm políticas ligadas à arena AI-only. O `combo_specialist` agenda cadeias conectadas nas janelas reais tanto para o agente azul quanto para o vermelho. Smoke cobre cada política, replay e equivalência do modo rápido. A matriz cobre 12 estilos × seis pares de quatro espécies × dois lados = 144 combates completos, sem timeout; repetida duas vezes, gera JSON idêntico. Foram invariantes 58/72 comparações laterais; vitórias: Amber 66, Ember 47, River 28 e Moss 3. O padrão confirma desequilíbrio nesta amostra, não autoriza calibração nem gate. `combat_benchmark_fast_mode` preserva o resultado/hash final e pula trace por tick, HUD, efeitos, áudio e persistência de telemetria, permitindo escalar o runner. Limites: falta estratificar classes/elementos/fusões/progressão, executar 100.000 partidas, calcular intervalos/anomalias; support ainda não controla companheiros e long_range não tem projétil. Evidência `.agent/evidence/ai-style-matrix-v1.md` e `.json`.


- Unidade `arena.combat_agent_styles_v3` implementada: agente vermelho também executa especiais de classe/elemento, estados e telemetria de cura/interrupção foram integrados, e a matriz stratifica classes e elementos por amostragem cíclica. Evidência: 144/144 partidas completas, 0 timeouts; 12 classes e 12 elementos com n=24, 48 combinações classe-elemento com n=6; espelho 57/72 (15 divergências). Duas execuções byte-idênticas, SHA-256 `6546b63a145ff68d17626e9ae241703ff38c0e7f64b0518efcef3783c91f0508`. `make test` passou. A matriz mede diagnóstico, não balanceamento; faltam fusões, progressão, equipe/suporte funcional, ataque de projétil, relatório completo de anomalias e 100.000 partidas. Goal ativo, gates não aprovados.


- Unidade `arena.combat_fusion_matrix_v1` concluída: simulação simétrica de fusões em ambos os lados, assinatura de estado e telemetria agora identificam o loadout completo; matriz base e fundida com 12 estilos × 6 pares de criaturas × dois lados = 288 partidas completas sem timeout. Cobertura das 66 fusões de classe e 66 elementais (amostras n=4 ou n=6); JSON idêntico em duas execuções, SHA-256 `ab4cf9845741569372f4b2273d01b671ded618e5262a46470df531e079d94257`. `make test` passou. O detector listou 31/144 divergências laterais e 28 intervalos não ajustados fora de 50%; são alertas com amostras pequenas, não conclusões. Faltam progressão, equipes, suporte aliado, projétil de longa distância, 100.000 partidas e todos os demais gates.


- A subunidade `progression.xp_curve_compliance` implementou a curva de XP obrigatória e configurável por JSON: arredondamento de `75 + 25L + 8L²`, níveis 1–100. Valores verificados: L1 108, L5 400, L99 80.958, L100 0; testes cobrem limiar de avanço e save individual. `make test` passou. Fontes/recompensas, anti-abuso, maestrias e progressão horizontal continuam pendentes; gate não aprovado.


- `arena.long_range_projectile_v1` implementada: novo ataque de projétil integrado ao agente longo alcance dos dois lados, com movimentação fixa, colisão lane 2D, dano/efeitos elementais, cooldown, hash e telemetria. Smoke verifica impacto real, replay e fast mode. Matriz atualizada: 288/288 completa, zero timeout; 66+66 fusões cobertas; 115/144 espelhos invariantes; 29 divergentes. Long range teve 419 disparos e 411 acertos em 24 partidas. Duas execuções byte-idênticas, SHA-256 `38d73471bfd00f722dbff63920b2d7d4ec96d3c41bb3630a90ce3f56ea3d4fe1`; `make test` passou. Alta taxa é um sinal para contrajogo/amostragem maior, não prova de balanço. Suporte aliado, equipes, progressão estratificada e 100.000 partidas seguem pendentes; sem gate aprovado.


- `arena.team_support_agent_v1` entrega suporte autônomo real aos companheiros de equipe: o agente identifica o aliado ativo com menor vida (até 78%) ou com queimadura, lentidão, raiz, stagger ou interrupção; aproxima-se, cura até 10 HP, remove queimadura/lentidão e concede 3 s de armadura. Cooldown de 5 s, cura/ações por lado na telemetria e estado/cooldown/estado RNG no hash. O registro de telemetria também passa a iniciar já na primeira luta. `team_arena_smoke` verifica cura e proteção azul/vermelha, cooldown e hash. `make test` passou (importação, onze smokes, validadores de assets/proveniência e conteúdo). Evidência `.agent/evidence/team-support-agent-v1.md`. É uma subunidade funcional, não completa cenários de equipe no laboratório, estratificação de progressão ou as 100.000 lutas; nenhum gate de equilíbrio aprovado.


- `arena.team_support_matrix_v1` integra lutas AI-only 2v2 reais à matriz por 12 políticas × seis pares de criaturas × duas orientações: 144 partidas 2v2, combinadas a 288 duelos, resultando em 432/432 completas, zero timeout. Cobriu as 12 classes e os 12 elementos; suportes registraram 218 ações e 2.620,661884 HP curados. Duas execuções idênticas: SHA-256 `f88a71646b4837993a617ed9317514f562884887ad23aba9e2e1f87d3e55b76c`. `make test` passou. A amostra mostra 102 vitórias azuis/42 vermelhas e apenas 42/72 vencedores mudando de lado nos espelhos de equipe; isso é uma anomalia para investigação, não aprovação nem tuning de equilíbrio. Ainda faltam progressão estratificada e 100.000 lutas. Evidência `.agent/evidence/ai-style-matrix-v1.md/json`.


- `arena.ai_team_nearest_target_v1` atualiza a decisão do agente vermelho para considerar o oponente ativo mais próximo, incluindo companheiros, mantendo snapshots de tick-start quando enfrenta o primário em 1v1. A matriz repetida ficou idêntica: 432/432, zero timeout, SHA-256 `ce891e76f7d6068f98750ae139d74a97e3f24f6fe823db74ccb33203164541c9`; `make test` passou. Em 2v2, o resultado mudou de viés azul (102–42) para viés vermelho (49–95); 43/72 espelhos trocam o vencedor, 29 favorecem o mesmo lado. Isso diagnostica sensibilidade à seleção de alvo, não equilíbrio; causa raiz segue aberta e nenhum gate aprovado. Evidência atualizada `.agent/evidence/ai-style-matrix-v1.md/json`.


- `arena.team_target_trace_v1` cria `make trace-team-target`, um trace determinístico de duas lutas 2v2 espelhadas com posições, HP, estados, alvos, projéteis e eventos de telemetria. O par long-range terminou com vitórias azuis em ambas orientações; os líderes registraram 12/11 disparos/acertos azuis vs 2/2 vermelhos numa orientação e 12/12 vs 7/7 na outra. Em um trace o alvo vermelho ficou a 142,32 (abaixo do mínimo 145) no tick 270. Repetido byte-idêntico, SHA-256 `973dcda956ba3d82d6adaff835141a0c3ecd2a6b705a16e69e4e86b3e2a57333`. É indício para capturar intenção de movimento e ampliar a amostra, não causa raiz ou balanço. Evidência `.agent/evidence/ai-team-nearest-target-trace-v1.md/json`.


- `arena.ai_ranged_disengage_v1` corrige o gate de movimento da IA vermelha: o estilo `long_range` agora pode executar recuo abaixo de 145 unidades mesmo quando a hitbox corpo a corpo já intersecta o alvo. Trace de decisão, desligado por padrão, captura alvo, distância, intenção e ações; em dois espelhos validou 89 e 67 recuos e elevou os disparos vermelhos de 2 para 6 no primeiro confronto. Matriz repetida: 432/432, zero timeout, SHA-256 `bd173e66533b691fa18a07814fb0fec7d4b05b0785c140edcc279aed44928118`. O viés 2v2 global continua 48–96 vermelho, portanto nenhum gate de equilíbrio foi aprovado. `make test` passou. Evidência `.agent/evidence/ai-style-matrix-v1.md` e `.agent/evidence/ai-team-nearest-target-trace-v1.md/json`.

## 2026-12-04

- `progression.pvp_level_isolation_v1`: teste AI-only controlado compara perfis nível 1 e 100 no mesmo loadout-base e seed, além de repetir o nível 1. As três partidas terminaram com telemetria/hash idênticos (`3d7481068fa9cca00c6b199084d913ee58e837bebff2eaede906384bed2d8f60`). Isso prova somente que o perfil de nível não altera esse duelo-base atual; não prova normalização competitiva nem cobre evolução/equipamento/fusões/equipes. `make test` integral passou. O Goal continua ativo e todos os gates finais seguem abertos.

- `arena.class_stat_runtime_v1`: defesa, controle e suporte agora produzem efeitos de combate configuráveis e validados, complementando ataque e mobilidade. Smoke confirma dano mitigado pelo atributo real, status mais longo por controle e cura maior por suporte. Duas matrizes determinísticas: 432/432 completas, zero timeout, SHA-256 `51d0b16e8d81bcda8bfdd97ed6af8f882a7457051d41abb745e586b11f0fcb76`; duelo vermelho 168–120, equipe vermelha 92–52, 112/144 pares laterais invariantes, 32 divergentes. `make test` passou. Valores são provisórios; normalização competitiva, energia, múltiplas dimensões e 100.000 lutas seguem pendentes. Evidências `.agent/evidence/class-stat-runtime-v1.md`, `.agent/evidence/ai-style-matrix-v1.md/json`.

- `arena.class_capacity_normalizer_v1`: o runner AI-only passou a limitar os cinco ratings de classe a 15 pontos totais via projeção determinística bounded water-filling (cada atributo 1–5), incluindo base, fusões e suporte. Regra incluída no hash; smoke e validator cobrem soma/limites. Matriz repetida antes/depois do cache: 432/432, JSON byte-idêntico SHA-256 `9ec17d755b0945055e6e12dbe9ecdcba7a8b1320cd8eb870753dd9f5428b54dc`. Duelo vermelho 168–120, 2v2 vermelho 91–53; sem gate. `make test` passou. Faltam as outras capacidades, energia, integração a modo competitivo de cliente, carga de 100.000 e validação humana.
- `arena.creature_profile_capacity_v1`: adicionado orçamento parcial de 12 pontos para dano base/especial, velocidade e alcance no runner AI-only. Smoke verifica soma, limites e determinismo; validador ancora intervalos no roster. `make test` passou; duas matrizes foram byte-idênticas (432/432, zero timeout, SHA-256 `171aa3640f091bff2e855ce4040da73754b8e635f774c5b9afea7ce59df24cfa`). Duelos 179–109 e equipes 95–49 para vermelho; 41/144 espelhos divergiram. Sem gate de equilíbrio; HP/energia/recuperação/combo/invulnerabilidade/passivos/sinergias e modo competitivo de cliente continuam pendentes.
- `arena.energy_economy_v1`: Element Burst agora usa 100 de máximo, regenera 5/s, custa 30 (escalado em fusão), bloqueia saldo insuficiente e mostra energia na HUD. Gasto bilateral em telemetria/hash; agente vermelho respeita saldo. Smoke, validador e `make test` passaram. Matriz repetida: 432/432, zero timeout, SHA `e379509a7190ced9cf2d77d27b902d5e33ce3c765943e128bf7a23e5b55f5e91`; 179–109 duel e 95–49 equipe para vermelho, 41 espelhos divergentes. Sem aprovação de equilíbrio; energia ainda não faz parte do orçamento total.
- `arena.creature_health_capacity_v1`: vida entrou no perfil de capacidade e no HP real do combate; elenco atual continua em 100 HP. Perfil AI-only soma 15 ratings em `max_hp`, dano base/especial, velocidade e alcance. Suíte completa e matriz duas vezes passaram: SHA `b571fe1ef32f61da12cda1d3899a7aaeefc47fdc1c80a0c69b9c5fb7bfe70994`, 432/432 sem timeout; duel azul 168–120, team vermelho 95–49, 34 espelhos divergentes/26 ICs fora de 50%. Sinais mistos, sem gate de balanceamento; modelo não unificado.
- `arena.creature_recovery_combo_capacity_v1`: orçamento de criatura agora tem 21 pontos em 7 dimensões, aplicando recuperação ao `attack_profile.duration` e potencial de combo aos hits posteriores. `make test` passou; matriz repetida 432/432 sem timeout e hash idêntico `1b83db4c868601083653c4858c5e562f71d663cca08748da2b469549e3597c97`. Duelos 171–117 e equipes 90–54 para vermelho, 39 espelhos divergentes; nenhum gate aprovado. Pool classe/energia ainda separado; demais dimensões e modo competitivo pendentes.
- `arena.creature_dps_invulnerability_capacity_v1`: pool parcial AI-only ampliado a 27 pontos em nove ratings, com força explícita, DPS e invulnerabilidade aplicados ao combate dos dois lados. Validator, smoke e hash verificam soma/limites/efeitos; `make test` passou. `make benchmark-styles` repetido: 432/432 completas, zero pendentes, JSON idêntico SHA-256 `4e024e0d72321f46dee7b220d6df925f8a72c5765fd9c60e7516392ff7f57af0`; duel 167–121 vermelho, equipe 83–61 vermelho, 35/144 divergências laterais, 24 alertas Wilson. Diagnóstico ainda enviesado, nenhum gate aprovado. Pools classe (15) e criatura (27) seguem separados; energia fora do total. Cura/sinergias/passivos, modo competitivo cliente, orçamento único e 100.000 lutas pendentes. Evidência `.agent/evidence/competitive-dps-invulnerability-capacity-v1.md/json`; matriz v15.
- `arena.creature_energy_capacity_v1`: `max_energy` por espécie entrou no pool parcial (30 pontos/10 dimensões), afetando reserva/teto inicial, regeneração e custo de especiais com limites configuráveis; HUD e hash refletem valores efetivos. `make test` passou; matriz repetida 432/432 sem pendências, JSON idêntico SHA-256 `e3a4e30af7ac29f31ffda879f11fa932fbffb51799ce78719104739ebdababf0`. Duelos 168–120 e equipes 85–59 para vermelho, 36/144 divergências laterais, 26 alertas Wilson. Evidência diagnóstica, nenhum gate aprovado. Pool classe (15) e criatura (30) continuam separados; cura/sinergias/passivos, modo competitivo do cliente, orçamento único e 100.000 lutas pendentes. Evidência `.agent/evidence/competitive-energy-capacity-v1.md/json`; matriz v16.
- `arena.unified_capacity_projection_v1`: criado projetor genérico determinístico compartilhado pelos pools parciais de classe e criatura e schema experimental com exatamente as 15 dimensões de §24, source bindings, ranges e efeitos; ponto neutro 3 × 15 = 45. Smoke verifica neutralidade, tradeoff, limites, soma e replay; validador verifica schema; `make test` passou. Matriz repetida 432/432, zero pendências, SHA `e6ac3f28e9e5d25de4a4997fa203fd038cc4a6dbe9fd4649b484b44963bfede3`; duel 168–120 e equipe 85–59 para vermelho; 36 espelhos divergentes e 26 Wilson flags. Schema marcado `runtime_integrated=false`: pools classe 15 e criatura 30 seguem separados. Nenhum gate aprovado; próximos passos são compor fontes por loadout e conectar todos os efeitos no runtime antes de testar modo competitivo. Evidência `.agent/evidence/unified-capacity-projection-v1.md/json`; matriz v17.


## Capacidade unificada ligada ao runtime AI-only (2026-12-04)

Concluída a integração do vetor único por loadout para fontes de criatura, classe, elemento e fusões, com efeitos de runtime nas 15 dimensões e orçamento fixo de 45 pontos por lado. Os pools classe 15/criatura 30 estão desligados no laboratório. `make test`, os smokes específicos e validadores passaram. Duas matrizes deram 432/432 e JSON idêntico (`5dd3fb1656968b124fe8f4733ae6636d1f2b2e2391ea1f1609b0a351bbb2af0e`): 288 duelos e 144 equipes; vermelho venceu 168–120 em duelos e 92–52 em equipe; 32/144 espelhos divergiram. Esses dados não aprovam equilíbrio. Equipamento, progressão, loadouts competitivos do cliente, 100.000 lutas e gates restantes permanecem pendentes. Evidência v18 e checkpoint 0045.


## Draft competitivo local emprestado (2026-12-04)

Implementado um primeiro acesso competitivo local independente do torneio: quatro animais iniciais, 12 classes e 12 elementos emprestados, seleção no cliente e duelo humano contra IA. Ambos os lados usam a projeção unificada de 45 pontos; o perfil e o XP não mudam. Ruleset marcado como protótipo local não ranqueado. `make test`, smoke, validadores e captura visual passaram. A matriz 432/432 repetiu com SHA `787b0d54f74eb3ed7065563b64c54d241ba37b5d2df95b62e5827cfc0a8a4b2e`, porém continua desequilibrada (vermelho 168–120 no duelo e 92–52 em equipe; 32 espelhos divergentes). Fusões, equipamento/progressão, casual/livre/online, 100.000 lutas e gates ainda pendem.


## Draft competitivo com fusões (2026-12-04)

Implementadas opções de fusão emprestadas (66 de classe + 66 elementais), espelhadas nos dois lados da luta local e normalizadas pelas 15 dimensões/45 pontos. Smoke cobre seleção, runtime, limites/soma, combate real e isolamento. `make test` passou. Matriz repetida: 432/432, hash `5cb8156f1412c036413d869c6e1b2997e8b07d2677fdc2074e0706d3e718b29c`, duelos vermelho 168–120, equipe vermelho 92–52, 32/144 divergências laterais. Resultado diagnóstico, sem gate. Próxima tarefa: fontes de equipamento/progressão no vetor; casual/livre/online e 100.000 partidas ainda pendentes. Evidências `.agent/evidence/competitive-borrowed-loadout-fusions-v1.md/json`; checkpoint 0047.


## Equipamento e progressão como fontes competitivas (2026-12-04)

Integrados seis amuletos emprestados e quatro estratos de nível real ao vetor competitivo de 45 pontos, com modificadores antes da projeção e fontes espelhadas entre humano/IA. A arena registra entrada efetiva e hashes. XP/recompensas seguem isolados. Smoke passa no nível 25, confirma efeito, fronteiras de todas as faixas, 15 ratings limitados e soma 45; perfil não muda. `make test` e validadores passaram. A matriz repetida teve 432/432 combates e SHA-256 `6327a081164d3f65778b91d25fb62bbb5e1b9e498f41ff05a4d768e621fe028c`, com 28 combinações de item/faixa; duelos 165–123 e equipes 91–53 para vermelho, 31/144 espelhos divergiram. Amostras por fonte são curtas; nenhum gate de equilíbrio aprovado. Falta inventário/economia PvE; também casual/livre/online, servidor, 100.000 partidas e os demais gates. Checkpoint 0048.

## 2026-12-04 — Repetição da linha de base do laboratório

`make benchmark-styles` executado duas vezes após a alteração de hash: 432/432 combates completos em cada execução, JSON byte-idêntico SHA-256 `fad1b408318c216155f487e1d6788102213225bcfe0ee7dbdaef55ed69b50859`. Cobertura inclui doze estilos, classes e elementos, 66 fusões de cada tipo e fontes emprestadas normalizadas. Persistem 31/144 divergências de lado e vantagem vermelha (duelos 165–123; equipes 91–53). Mesmo seed nas duas execuções: determinismo somente, nenhum incremento de amostra independente. Sem gate aprovado; laboratório de 100.000 combates ainda não existe.


## 2026-12-04 — Smoke do runner de laboratório retomável

- Novo runner sem rede, com seeds variáveis, amostragem cruzada de estilos e rotação de classe/elemento/fusão/fontes; limite 180 s, validação de 432 jogos completos por lote e salvamento atômico para retomada. Os hashes de scripts e dados combatíveis ficam no manifesto para evitar mistura de versões.
- Smoke em dois processos: 864/864 completas, 576 duelos, 288 equipes, nenhum timeout; 132 pares direcionados de estilos; 12 classes e elementos; 66 fusões por catálogo; 28 combinações de equipamento/faixa. O segundo processo retomou o primeiro sem duplicar contagens. Unit test e suíte `make test` passaram.
- Resultado desfavorável: vermelho 492, azul 372; Wilson 95% para vermelho 53,6–60,2%. Grande disparidade entre estilos; fusions n=8–12. Sem gate aprovado. Próxima execução: 100.224 lutas por `make benchmark-combat-100k`, estimativa atual ~2 h; progresso salvo a cada lote.

## 2026-12-04 — Snapshot dos gates

- Reconciliados os 21 gates canônicos com estado, tarefas e evidências: 15 em progresso, 6 não iniciados, nenhum verificado. O relatório nomeia lacunas por gate sem reduzir escopo. Evidência `.agent/evidence/gate-progress-audit-v1.md`; checkpoint `0055-gate-progress-audit.md`.


## 2026-12-04 — Trilha de exploração Mosslight

- Trilha original de 16 s sintetizada localmente, com loop e manifesto verificados. Runtime com janela reproduz a música; backend headless não carrega o recurso para evitar playback órfão.
- Smoke Xvfb confirmou playback iniciado e loop; smokes headless de exploração, loja e fluxo passaram sem vazamento de áudio; validadores de assets e conteúdo passaram; duas regenerações produziram SHA-256 idêntico.
- Não houve revisão auditiva; licença de redistribuição do projeto permanece pendente. Evidência `.agent/evidence/mosslight-audio-v1.md`; checkpoint 0056. Nenhum gate aprovado.


## 2026-12-04 — Minigame 1/12: corrida terrestre

- Corrida animal acessível pelo bosque, com trilhas de três níveis, manejo de fôlego, esquiva, obstáculos, coleta, placar, vitória/derrota, replay, recorde local e recompensas diárias idempotentes de XP/Grove Tokens.
- Sinal original de largada reproduzível; geração duas vezes com hash idêntico. Testes de regras e fluxo, smokes adjacentes, validadores e captura OpenGL passaram.
- `.agent/evidence/ground-race-minigame-v1.md`; checkpoint 0057. GATE-14 mudou conservadoramente para `IN_PROGRESS` (1/12); atualização do snapshot `.agent/evidence/gate-progress-audit-v2.md`. Zero gates aprovados.


## 2026-12-04 — Minigame 2/12: caça ao tesouro

- Implementada caça de sementes com mapa diário determinístico, pistas de proximidade direcionais, escavação, temporizador, três dificuldades, placar, vitória/derrota, recorde/replay, recompensa XP/moeda idempotente e chime original. Acesso N no bosque; Escape retorna.
- Smokes de minigame, fluxo de ambos os jogos, exploração e loja passaram. Captura OpenGL repetiu hash em duas execuções; validadores de assets/conteúdo passaram.
- `.agent/evidence/treasure-hunt-minigame-v1.md`; checkpoint 0058. GATE-14 em andamento, 2/12. Snapshot conservador v3; nenhum gate aprovado.


## 2026-12-04 — Minigame 3/12: Mira de Sementes

- Implementado desafio de precisão com sementes móveis, mouse, três dificuldades, acertos/disparos, timer, vitória/derrota, pontuação por precisão, recorde, replay, recompensa XP/moeda idempotente e ping musical original.
- Fluxo testado junto aos outros dois minigames; smokes adjacentes, validadores e captura OpenGL repetível passaram.
- Evidência `.agent/evidence/precision-trial-minigame-v1.md`; checkpoint 0059. Snapshot v4 atualiza GATE-14 para 3/12, ainda parcial.


## 2026-12-04 — Minigame 4/12: Padrão Elemental

- Puzzle solo com padrões diários determinísticos de Fogo, Água, Terra e Vento; três dificuldades ajustam tamanho das sequências e limites de tempo. Teclas 1–4 e botões, tutorial, pontuação, recorde local, vitória/derrota, replay e recompensas diárias de XP/Grove Tokens idempotentes. Acesso L no bosque, Escape retorna; usa sprite animal, cenário Mosslight e chime.
- Smoke focal cobriu determinismo, dificuldade, sequência de vitória, erro, recorde, recompensa única e replay. Fluxo de cenas com os quatro jogos e captura OpenGL 1280×720 passaram; captura inspecionada.
- `.agent/evidence/elemental-memory-minigame-v1.md`; checkpoint 0060. GATE-14 segue parcial, 4/12; oito jogos e pacote integral pendentes.


## 2026-12-04 — Minigame 5/12: Corrida das Águas

- Corrida 2D subaquática em três faixas de profundidade contra lontra NPC. Curso diário possui pérolas, bolhas de oxigênio, correntes e algas; sprint consome oxigênio, repouso recupera e impulso permite esquiva. Três dificuldades alteram a velocidade rival. River Otter recebe +8% de nado e consome 18% menos oxigênio; outras espécies usam baseline.
- Implementada vitória/derrota, tutorial, placar, recorde por criatura/dificuldade, replay e recompensa diária idempotente. Acesso U no bosque e retorno por Escape. Fundo submarino 2D procedural e dois sons locais sintetizados para largada e pérolas.
- Smokes de regras, cena, import, geração determinística de áudio, captura OpenGL repetível/inspecionada e validadores passaram. `.agent/evidence/aquatic-race-minigame-v1.md`; checkpoint 0061. GATE-14 parcial, 5/12.


## 2026-12-04 — Minigame 6/12: Circuito Aéreo

- Curso aéreo 2D em três altitudes contra rival besouro, com anéis, térmicas, correntes e nuvens. Bater asas consome energia e acelera; planar recupera energia, mas reduz altitude gradualmente; recolher asas esquiva de nuvens. Três dificuldades alteram o rival. Amber Beetle tem vantagem anatômica explícita de voo/eficiência de 8%/16%; outros animais usam baseline.
- Tutorial, score, vitória/derrota, recorde, replay, recompensa diária idempotente, entrada F/retorno Escape. Síntese original de dois sons e fundo de céu 2D.
- Smokes, fluxo dos seis minigames, import, geração determinística, captura OpenGL idêntica/revisada e validadores passaram. Evidência `.agent/evidence/aerial-circuit-minigame-v1.md`; checkpoint 0062. GATE-14 permanece parcial, 6/12.


## 2026-12-04 — Minigame 7/12: Trilha de Obstáculos

- Trilha animal 2D com três faixas, troncos/vãos para saltar, galhos para abaixar, rochas para evitar e frutas para coletar. Sprint gasta fôlego, corrida comum recupera; três dificuldades escalam o texugo rival. River Otter salta mais longe e Moss Badger reduz impacto por romper obstáculos.
- Tutorial, score, vitória/derrota, recorde local, replay e prêmio diário idempotente de XP/moeda; entrada O e retorno Escape. Sons originais sintetizados de largada e frutos.
- Import, smoke de mecânicas, fluxo de sete minigames, geração de áudio reprodutível, captura OpenGL repetida/inspecionada e validadores passaram. Evidência `.agent/evidence/obstacle-course-minigame-v1.md`; checkpoint 0063. GATE-14 parcial, 7/12.


## 2026-12-04 — Minigame 8/12: Captura da Bandeira

- Captura local 2×2 com espécies animais, IA runner/defender, roubo e recuperação de bandeira, dash, placar, recorde, replay e recompensas idempotentes. Entrada `C`; captura OpenGL com áudio original.
- `make test`, smokes, fluxo das oito cenas e validadores passaram. Evidência `.agent/evidence/flag-capture-minigame-v1.md`; checkpoint 0064. GATE-14 parcial 8/12, quatro minigames restantes.

## 2026-12-04 — Execução 100k concluída; equilíbrio pendente

- Foram concluídas 100.224 partidas AI-only (232 seeds, zero timeout). Vermelho venceu 56.611 contra 43.613 do Azul. O relatório auditado registra classes, elementos, estilos, fusões, equipamento e alertas: `.agent/evidence/ai-combat-benchmark-100k-v1.md/json`.
- O viés estatístico e a dispersão por matchup impedem aprovar balanceamento. Investigar orientação/lado e repetir amostras independentes antes da calibração; nenhum gate foi promovido.

## 2026-12-04 — Minigame 9/12: Sobrevivência por Ondas

- O modo agora tem entrada própria no bosque, tutorial pausado, três dificuldades, 10 ondas finitas no runtime real da arena, vitória/derrota, vida transportada entre ondas, recorde, replay, recompensas idempotentes e áudio original.
- `make test`, smoke focal, fluxo de nove cenas, captura OpenGL repetível/inspecionada e validadores passaram. Evidência `.agent/evidence/survival-waves-minigame-v1.md`; checkpoint 0065. GATE-14 9/12, parcial.
- Restam Futebol de Criaturas, Arena Knock-out e Expedição Cooperativa Temporizada.

## 2026-12-04 — Minigame 10/12: Futebol de Criaturas

- Partida 2×2 animal com passe/chute, gols, goleiro e IA de campo, três dificuldades, vantagens anatômicas, vitória/derrota/empate, recorde, replay e recompensa diária idempotente. Entrada `Y`; três sons originais.
- `make test`, smoke focal, fluxo dos dez minigames, captura OpenGL repetível/revisada e validadores passaram. Evidência `.agent/evidence/creature-football-minigame-v1.md`; checkpoint 0066. GATE-14 parcial 10/12.
- Faltam Arena de Expulsão e Expedição Cooperativa Temporizada.

## 2026-12-04 — Minigame 11/12: Arena de Expulsão

- Implementado ring-out 2D com quatro animais, ataques com impulso, dash, três dificuldades, último animal em ring, critério de desempate, recorde e replay. Acesso `K`; Escape retorna ao bosque.
- Smoke verificou tutorial, ataque/dano/impulso, ring-out, vitória, derrota, empate, recorde, recompensa diária idempotente e replay. Captura OpenGL repetida duas vezes, SHA-256 idêntico, revisada visualmente; áudio original regenerado duas vezes com hashes idênticos.
- `make test` passou com exit code 0, incluindo onze minigames no fluxo de cenas e validadores. `.agent/evidence/knockout-arena-minigame-v1.md`; checkpoint 0067.
- GATE-14 parcial 11/12; falta Expedição Cooperativa Temporizada e a aceitação integral. Nenhum gate foi aprovado.

## 2026-12-04 — Minigame 12/12: Expedição Cooperativa Cronometrada

- Rota diária no Bosque Mosslight com três santuários para restaurar em tempo. Jogador pode levar o Moss Badger autônomo ou habilitar coop local de 2 jogadores; presença do parceiro acelera a interação. Três dificuldades, score, recorde, vitória/timeout, replay e recompensas diárias idempotentes.
- Smoke focal cobriu seed diário, modo assistido, P1/P2, vitória, timeout, recorde e não duplicação de bônus. Entrada `J`, retorno Escape; fluxo de cena cobre doze minigames.
- `make test` passou com os smokes dos doze minigames, regressão geral e validadores. Captura OpenGL repetida duas vezes, SHA-256 idêntico e revisada; três sons regenerados duas vezes com hashes idênticos. Evidência `.agent/evidence/cooperative-expedition-minigame-v1.md`; checkpoint 0068.
- GATE-14 agora tem cobertura individual de 12/12, mas segue `IN_PROGRESS` até auditar requisitos transversais de competitividade, qualidade e balanceamento. Nenhum gate foi aprovado.

## 2026-12-04 — GATE-14: minigames verificados

- Relatório formal mapeia critérios da especificação, os doze smokes, fluxo de cenas, arte/áudio, vantagem anatômica e aplicabilidade condicional de normalização competitiva.
- `make test` passou com exit code 0 e log arquivado. Doze capturas OpenGL e relatórios individuais estão referenciados com SHA-256.
- GATE-14 foi marcado `VERIFIED`; evidência `.agent/reports/gate-14-minigames-acceptance-v1.md`, snapshot `.agent/evidence/gate-progress-audit-v14.md`, checkpoint 0069. Restam 15 gates em progresso e 5 não iniciados; Goal continua ativo.

## 2026-12-04 — GATE-15: auditoria de áudio inicial

- Catálogo atual: 27 sons sintetizados e hashados; um tema de exploração, uma cama ambiente de arena e 25 efeitos curtos. Validadores passam.
- Especificação pede ao menos 16 composições estruturadas, cobertura por contexto, efeitos específicos, loops sem emenda audível e controles independentes para música/SFX/ambiente/UI. Apenas 1 faixa composta foi localizada; controles por categoria não existem.
- GATE-15 continua pendente. Lacunas/plano em `.agent/evidence/audio-catalog-audit-v1.md`; checkpoint 0070. Próxima implementação é a biblioteca musical.

## 2026-12-04 — Catálogo musical original v1

- Adicionei 15 composições sintetizadas localmente às 16 faixas do requisito (inclui Mosslight preexistente), em 15 categorias: menu, cinco biomas, duas arenas, chefe/fase de chefe, festival/evento, minigame, comunidade, expedição cooperativa e torneio.
- Cada faixa nova tem oito compassos com progressão harmônica, baixo, motivo melódico sincopado e percussão sintetizada. Metadados incluem BPM, nota-raiz MIDI, modo, instrumentação, duração, estrutura e proveniência sem samples externos.
- Regeração completa duas vezes: hash agregado idêntico `44ad583d7bda75cc13901081c7976e4cd51a53262d75b3202e538ba250146323`. `validate_audio_catalog.py` confirma 16 faixas, WAV mono PCM16/22,05 kHz, duração, hashes, pico <= 0,80 e bordas silenciosas; `validate_assets.py` e `make test` passaram.
- Evidência `.agent/evidence/audio-music-catalog-v1.md`, checkpoint 0071. GATE-15 permanece pendente: bus/controles independentes, áudio de defesa/esquiva/elementos/fusões/evolução/vocalizações e ambiências específicas ainda não foram implementados ou verificados; loop não recebeu revisão auditiva subjetiva.

## 2026-12-04 — Mixagem e preferências de áudio v1

- Criei buses Music, SFX, Ambience e UI no autoload `AudioSettings`, quatro sliders independentes com persistência em `user://audio_settings.cfg` e painel F2 acessível por botão na arena e no bosque.
- Roteei todos os players de arena/exploração/minigames; tema Verdant Ring toca em arena no bus Music, arena ambience fica em Ambience e sinais/impactos passam por SFX.
- `audio_settings_smoke` passou: quatro buses, alteração independente, reload da preferência, painel com quatro sliders, botão e reprodução/roteamento da arena. Suíte `make test` passou após implementação; smoke focal passou novamente após o pequeno ajuste de posição do botão.
- GATE-15 continua pendente. Temas restantes ainda não são selecionados em suas cenas, o bus UI não tem efeitos próprios e ainda faltam categorias de efeito e revisão auditiva. Evidência `.agent/evidence/audio-mixer-controls-v1.md`, checkpoint 0072.

## 2026-12-04 — Música contextual em runtime v1

- Centralizei o player musical em `AudioSettings`, que troca e repete uma única faixa Music ao navegar entre cenas. Em headless mantém a seleção contextual para teste, sem iniciar reprodução.
- Bosque toca Mosslight; arena Verdant Ring; torneio Clash of Clans; Rootback recebe tema próprio e troca para Awakening ao entrar na fase 2. Minigames selecionam temas de água, céu, prado, cooperação, competição, Seedmoon e Hollow conforme a modalidade.
- `scene_flow_smoke` confirma seleção ao percorrer as doze modalidades e retorno; `tournament_flow_smoke` confirma trilha/restauração; `audio_settings_smoke` confirma boss/fase; `make test` passou com exit code 0.
- Evidência `.agent/evidence/audio-context-music-v1.md`, checkpoint 0073. Menu, festival, comunidade e biomas cavernoso/pântano ainda não têm cenas próprias; vários efeitos da seção 42 e audição/mix continuam faltando. GATE-15 permanece pendente.

## 2026-12-04 — Efeitos originais de combate/UI/criaturas v1

- Adicionei 15 cues determinísticos sintetizados localmente: UI confirm/cancel, ataque, defesa, esquiva, poder, elemento, fusão, evolução, vitória/derrota e vocalizações harmônicas individuais para Fox, Badger, Otter e Beetle.
- Integrei-os à abertura/fechamento do painel e aos eventos da arena, incluindo vocalização no resultado. O smoke testa cada caminho, bus/categoria e condição de desbloqueio; benchmark fast suprime playback de cues.
- Regeração integral duas vezes idêntica (`f9e64bd6969242b466e498ceaf3098c28203d25414f54e79f120aed05e5491d8`); validadores passaram; `make test` exit 0.
- Evidência `.agent/evidence/audio-combat-cues-v1.md`, checkpoint 0074. Efeitos de ambiente contínuo e a matriz restante, além de revisão auditiva do mix/loops, seguem pendentes; GATE-15 não promovido.

## 2026-12-04 — Camas ambientais de áudio v1

- Produzi cinco loops originais de 12 s para água, vento, chuva, caverna e festival; manifesto registra eventos, duração, síntese e hashes. Validadores verificam formato, picos e emendas.
- Player global de Ambience troca/encerra loops sem sobreposição. Água é selecionada na corrida aquática; vento no circuito aéreo; retorno ao bosque e entrada de outros minigames limpam a camada contextual. Contextos ausentes ficam registrados como assets prontos sem seleção fictícia.
- Duas gerações integrais produziram hash agregado idêntico `6c06747d79c2cf58daea19773eb05b62ba2710464e3de65c54378da0f27a2116`. `make test` exit 0 e `make verify-audio-runtime` passou nos cinco loops com janela virtual.
- Evidência `.agent/evidence/audio-ambience-loops-v1.md`, checkpoint 0075. GATE-15 segue pendente: chuva/caverna/festival ainda sem cenas, mais variações de efeitos e revisão auditiva continuam necessárias.

## 2026-12-04 — Paleta de cues elementais

- Criados 12 efeitos distintos, um por elemento, com parâmetros e timbres sintetizados próprios; impacto de habilidade especial escolhe o cue do elemento carregado. Manifesto registra variante e hashes.
- Geração integral duas vezes idêntica (`204ed153fe347cfa8075e9a8905e1c5801b379fe2499b133360ceb969dbc1a53`); validador, smoke com 12 roteamentos e `make test` passaram.
- Evidência `.agent/evidence/audio-elemental-cue-palette-v1.md`, checkpoint 0076. GATE-15 segue `IN_PROGRESS`: integração de camas sem cenas, variantes adicionais e avaliação auditiva continuam necessárias.

## 2026-12-04 — Cues separados para fusões

- Fusão de classes e fusão elemental agora acionam efeitos originais distintos. Catálogo: 16 faixas, 29 cues SFX e cinco beds ambientais. Snapshot do Roadmap atualizado.
- Geração repetida com hash idêntico `5f791c884a41bcae5ba3bf8c7ff0327f618ac2a2050d7b7b5738dec16054203e`; smoke focal e `make test` passaram.
- Evidência `.agent/evidence/audio-fusion-cues-v1.md`, checkpoint 0077. GATE-15 continua `IN_PROGRESS`: defesa/esquiva, cenas contextuais e avaliação auditiva ainda pendem.

## 2026-12-04 — Variações de defesa e esquiva

- Contra-ataque temporizado e esquivas para cima/baixo agora têm cues próprios; o dash lateral continua distinto. Catálogo atingiu 32 SFX originais e cinco camadas ambientais.
- Geração integral repetida idêntica (`6eb070958a8a72b76afd92a0386bb472c30dc5daa7d6081958fd16d219d1045f`); validador, smoke focal e `make test` passaram.
- Evidência `.agent/evidence/audio-defense-dodge-variants-v1.md`, checkpoint 0078. GATE-15 permanece `IN_PROGRESS`: contextos ambientais/musicais faltantes e revisão auditiva continuam pendentes.

## 2026-12-04 — Entrada inicial e menu 2D

- O projeto agora abre numa tela de título original em pixel art 2D com quatro criaturas e ações funcionais para exploração, arena rápida, corrida, áudio e saída. O tema musical de menu tem seleção contextual. Escape retorna da exploração ao menu.
- `main_menu_smoke`, captura OpenGL 1280×720 inspecionada e suíte `make test` passaram.
- Evidência `.agent/evidence/main-menu-entry-v1.md`, checkpoint 0079. Menu é uma fatia de entrada; seção 34 e outros gates continuam incompletos.


- Unidade 0080 concluída: hub acessível pelo menu com doze cenas reais, lançamento e retorno validados; capturas inspecionadas e `make test` integral aprovado. Evidência `.agent/evidence/minigames-hub-v1.md`. `phase1.main_menu_full_access` segue em progresso para os destinos e sistemas restantes da seção 34.


- Unidade 0081 concluída: coleção local acessível pelo menu, com registros de progressão/evolução e seleção da criatura ativa entre quatro entradas reais. Smoke, suíte completa, validadores e capturas passaram. Evidência `.agent/evidence/creature-collection-v1.md`; tarefa ampla da seção 34 continua em progresso.


- Unidade 0082 concluída: primeiro núcleo determinístico do RPG 1×1–4×4, com iniciativa, ataque, guarda, cura limitada, alvos válidos e vitória por eliminação. Smokes e `make test` passaram. Evidência `.agent/evidence/rpg-turn-engine-core-v1.md`. GATE-10 permanece em progresso.


- Unidade 0083 concluída: formação 2×2, alcance tático por classe, proteção/interceptação de aliados, troca de posições e rejeição atômica de ações inválidas. Replay 1×1–4×4 e `make test` integral passaram. GATE-10 continua parcial; próxima tarefa: efeitos de estado e sinergias declarativas. Evidência `.agent/evidence/rpg-formation-protection-v1.md`.


- Unidade 0084 concluída: três sinergias por receitas versionadas, custos/cargas, estados burn/dampened com disparos distintos e suporte guardião+místico. Replay idêntico e suíte integral `make test` passaram; aviso não fatal de ObjectDB no teardown do smoke de áudio está documentado. GATE-10 continua parcial. Evidência `.agent/evidence/rpg-status-synergy-v1.md`.

- Unidade 0085 concluída: três ambientes versionados com cura/modificadores elementais; sinergias com dois aliados vivos, custos/cargas de ambos, posições válidas, resolução com guarda/proteção/status e fim terminal. Smoke focal, replay ambiental e `make test` integral passaram. GATE-10 segue em progresso; IA tática, UI, seleção/persistência e balanceamento continuam pendentes. Evidência `.agent/evidence/rpg-environment-joint-actions-v1.md`.

- Unidade 0086 concluída: fluxo RPG local conectado ao menu, setup de equipes/campo/tamanho, UI tática 2D, IA determinística, resultado e retorno; perfil grava W/L/XP sem duplicar ao redesenhar. Smokes, verificação de recarga do perfil, capturas inspecionadas e `make test` integral passaram. GATE-10 segue em progresso; replay/histórico completo, balanceamento e conteúdo ampliado ainda faltam. Evidência `.agent/evidence/rpg-playable-battle-flow-v1.md`.

- 2026-12-05 — Unidade 0087 concluída: ledger RPG versionado com replay determinístico por hash, validação de versão/integridade, recarga, deduplicação de registro e recompensa após migração de perfil. Smokes do ledger e UI, mais `make test` integral, passaram. Corrigida a exposição da versão do catálogo de ambientes no estado do motor. Evidência `.agent/evidence/rpg-battle-ledger-v1.md`; checkpoint `0087-rpg-battle-ledger.md`. GATE-10 continua parcial; balanceamento e aceitação integral seguem pendentes.

- 2026-12-05 — Unidade 0088 concluída: benchmark RPG versionado cobriu todas as formações ordenadas do roster 1×1–4×4 em três campos e orientações de lado (3.936 partidas). Duas execuções deram hash idêntico; zero timeout/empate. Azul venceu 59,48%, inclusive 186/192 espelhos idênticos; o desempate de iniciativa por `team_id` é viés estrutural. Nenhum atributo foi calibrado antes de corrigir esse viés. Smoke e `make test` passaram; evidência `.agent/evidence/rpg-battle-balance-v1.md`, checkpoint `0088-rpg-battle-balance-baseline.md`. GATE-10 parcial.

- 2026-12-05 — Unidade 0089 concluída: iniciativa RPG agora desempata velocidades por prioridade derivada da seed e alternada por rodada (rules 0.5.0). A matriz completa, repetida com digest idêntico, obteve 49,90% de vitórias Azuis e cada tamanho entre 49,07% e 50,58%; 0 timeout/empate. Smokes RPG e `make test` passaram. Evidência `.agent/evidence/rpg-battle-side-fairness-v1.md`, checkpoint `0089-rpg-battle-side-fairness.md`. GATE-10 continua parcial; equilíbrio de espécies permanece sem aprovação.

- 2026-12-05 — Unidade 0090 concluída: perfil RPG versionado separado do roster de arena, validação de cobertura/bounds, state hash e ledger schema 2 com proveniência, relatório estratificado por espécie × tamanho × campo/slot. Valores copiados sem alteração. Matriz de 3.936 partidas repetida com hash idêntico; smokes/validadores e `make test` passaram. Evidência `.agent/evidence/rpg-species-profile-model-v1.md`, checkpoint `0090-rpg-species-profile-model.md`; GATE-10 parcial.

- 2026-12-05 — Unidade 0091 concluída: benchmark compara `balanced_v1`, `burst_v1` e `guardian_v1` em self-play estratificado e pareamentos cruzados espelhados com seed idêntica. 792 partidas, zero timeout/empate; lados entre 48,48% e 51,01% por tamanho; duas execuções com SHA-256 `85a33015a5a82dd759e59a1c03f1d8887b3954214b0227c2a2902d5c608d9b7a`. A espécie/outlier varia com a política e pareamento; atributos não calibrados. Smokes RPG e `make test` passaram. Evidência `.agent/evidence/rpg-ai-policy-balance-v1.md`, checkpoint `.agent/checkpoints/0091-rpg-ai-policy-balance-matrix.md`. GATE-10 continua parcial.

- 2026-12-05 — Unidade 0092 concluída: menu recebeu créditos com informação verificável e formulário de apoio que persiste feedback local sem serviço externo. Smoke abriu/fechou os painéis e verificou o arquivo; `make test` e captura 1280×720 passaram. Evidência `.agent/evidence/menu-credits-support-v1.md`, checkpoint `.agent/checkpoints/0092-menu-credits-support.md`. Os demais destinos da seção 34 continuam pendentes.

- 2026-12-05 — Unidade 0093 concluída: Continuar retoma save schema 1 com seed/posição; Novo mundo confirma substituição, cria seed/generation distintos e preserva perfil. `main_menu_smoke`, `exploration_smoke` e `make test` passaram; captura 1280×720 revisada. Evidência `.agent/evidence/continue-new-world-v1.md`, checkpoint `.agent/checkpoints/0093-menu-continue-new-world.md`. Só o bosque atual e posição são persistidos; mundo aberto integral não concluído.

- 2026-12-05 — Unidade 0094 concluída: “Competitive Arena” do menu entra direto no rascunho competitivo normalizado e inicia trial real; saída restaura regras normais. Smokes de menu/loadout e `make test` passaram; captura 1280×720 revisada. Evidência `.agent/evidence/competitive-arena-menu-entry-v1.md`, checkpoint `.agent/checkpoints/0094-menu-competitive-arena-entry.md`. Multiplayer e servidores comunitários ainda ausentes; seção 34 permanece aberta.

- 2026-12-05 — Unidade 0095 concluída: “Combat Lab” abre treino livre real com dummy, recupera e retorna; smoke verifica perfil sem recompensa. `make test` e captura 1280×720 passaram. Evidência `.agent/evidence/combat-lab-entry-v1.md`, checkpoint `.agent/checkpoints/0095-menu-combat-lab-entry.md`. Isso é somente a rota de treino, não aprovação da seção 25; Multiplayer/Servidores continuam faltando.

- 2026-12-05 — Unidade 0096 concluída: “Multiplayer · Local Co-op” entra na expedição P1/P2 com WASD/E e setas/Enter, tutorial e saída. Smokes de menu/expedição, `make test` e captura 1280×720 passaram. Evidência `.agent/evidence/local-multiplayer-entry-v1.md`, checkpoint `.agent/checkpoints/0096-main-menu-local-multiplayer.md`. Rede online e servidores ainda não entregues.

- 2026-12-05 — Unidade 0097 concluiu o primeiro contrato comum `AW` v1, com parsers e vetor hexadecimal igual em Go/GDScript, limites e rejeições adversariais. Go 1.27.4 oficial passou verificação de checksum e foi instalado localmente fora do jogo. Smokes focais e `make test` final passaram. A primeira suíte teve uma falha transitória no encerramento do smoke de áudio, ausente na repetição. Sem transporte online ou aprovação do GATE-07. Evidência `.agent/evidence/network-protocol-contract-v1.md`; checkpoint `.agent/checkpoints/0097-network-protocol-contract.md`.

- 2026-12-05 — Unidade 0098 concluiu lobby de teste somente local com Hello/Create/Join/Ping binário, cliente Godot, servidor Go e duas conexões de ponta a ponta. Bind público é rejeitado; limites por conexão/sala e limpeza de sessões estão cobertos. `go test -race`, smoke de lobby e `make test` passaram. O smoke de áudio passou após liberar arena/overlay explicitamente. Nenhuma partida é sincronizada, e não há TLS, autenticação ou servidor público; GATE-07 segue parcial. Evidência `.agent/evidence/network-local-lobby-v1.md`; checkpoint `.agent/checkpoints/0098-network-local-lobby.md`.

- 2026-12-05 — Unidade 0099 implementou `AW` v2 e um recorte cooperativo determinístico em servidor Go, com dois clientes Godot reais, tick autoritativo de 60 Hz, quatro sementes, snapshots a 10 Hz, resultado e replay hash reproduzível. Inputs inválidos, repetidos e sem vínculo de sessão são rejeitados; a cena 2D independente renderiza snapshots/resultados. `make test GO=/home/meada/.local/share/anima-wilds/toolchains/go1.27.4/bin/go` e `go test -race -count=1 ./...` passaram. Sem recompensas, menu, launcher ou acesso remoto. GATE-07 e o minijogo integral continuam parciais. Evidência `.agent/evidence/network-authoritative-coop-v1.md`; checkpoint `.agent/checkpoints/0099-authoritative-coop.md`.

- 2026-12-05 — Unidade 0100 integrou o laboratório local ao menu e adicionou ciclo de vida do servidor Go empacotado (Linux/Windows amd64): extração para `user://`, bind loopback, readiness por `/healthz`, log, parada graceful com token randômico e fallback. `make test` completo e `go test -race -count=1 ./...` passaram. Hashes dos artefatos registrados em `.agent/evidence/network-coop-lab-menu-packaging-v1.md`. O PE Windows foi cross-compiled, não executado nativamente. Rede remota/serviços e jornada completa seguem pendentes; GATE-07 parcial. Checkpoint `.agent/checkpoints/0100-coop-lab-menu-packaging.md`.

- 2026-12-05 — Unidade 0101 adicionou proxy WebSocket de teste com atrasos/jitter fixos, tick sem input, desconexão abrupta, aborto autoritativo e recuperação única do resultado terminal por nova conexão com token. O tick 6 convergiu nas duas pontas para hash `7fd1a834afb203a74ca32e1445aa00017d4ca291017f93d7755cb9c697b97463` em 10 repetições; replay de sequência fecha a sessão e token consumido é rejeitado. `go test ./...`, `go test -race ./...`, smoke do protocolo Godot, importação e reconstrução dos binários passaram. A suíte integral `make test` foi validada após a unidade 0102. Não retoma partida ativa nem simula perda IP/RTT real; GATE-07 segue parcial. Evidência `.agent/evidence/network-reconnect-fault-harness-v1.md`; checkpoint `.agent/checkpoints/0101-network-resilience.md`.
- 2026-12-05 — Unidade 0102 adicionou token bucket por conexão (burst 180, 120 mensagens/s), erro tipado e fechamento ao exceder, mantendo idle timeout de 30 s e bind loopback. Burst/refill/isolation e erro/fechamento WebSocket passaram 10×; `go test ./...`, `go test -race ./...`, smoke Godot de dois clientes, reconstrução Linux/Windows e `make test` integral passaram. Windows segue cross-build apenas; autenticação de conta, TLS e quota global não existem; GATE-07 segue parcial. Evidência `.agent/evidence/network-session-rate-limits-v1.md`; checkpoint `.agent/checkpoints/0102-network-session-rate-limits.md`.
- 2026-12-05 — Unidade 0103 atualizou a orientação horizontal do AI-only pelo alvo atual e adicionou smoke bilateral para cruzamento. `ai_only_smoke` e `make test` integral passaram. A matriz atual (12 lutas, duas execuções idênticas, zero timeouts) ainda tem 3/6 pares com Red vencedor nas duas orientações; a matriz antes/depois da mudança permaneceu byte a byte igual. Não é evidência de equilíbrio nem GATE-05. Evidência `.agent/evidence/ai-mirror-matrix-v2.md/json`; checkpoint `.agent/checkpoints/0103-ai-only-target-facing.md`.
- 2026-12-05 — Unidade 0104 corrigiu a ordem de custo/cooldown do especial da IA vermelha em AI-only e adicionou trace canônico por tick para três pares espelhados. `ai_only_smoke`, duas coletas idênticas (SHA-256 `75c58dc858b0990d2c5b166877066f73c96cfa23fbe70527a546415218a7026f`) e `make test` integral passaram. As primeiras divergências surgiram nos ticks 20–25 durante impactos/interrupções de especiais; Red ainda venceu ambas orientações nos três pares. Causa terminal/balanço permanecem abertos. Evidência `.agent/evidence/ai-mirror-divergence-trace-v1.md/json`; checkpoint `0104-ai-mirror-divergence-trace.md`.
- 2026-12-05 — Unidade 0105 corrigiu sinal do status Vento `push`, fronteira de alcance do especial azul e estágio de ativação do especial AI-only vermelho; smokes espelham movimento e alcance. Trace e matriz completa repetidos duas vezes; `make test` passou. Matriz: 12/12, zero unresolved, ainda três de seis pares com Red vencedor nas duas orientações (sem mudança na contagem). Primeiras divergências de Amber deixaram de ser posicionais, mas a causa das vitórias Red permanece não isolada. Sem GATE-05. Evidência `.agent/evidence/ai-special-mirror-parity-v1.md`, `.agent/evidence/ai-mirror-divergence-trace-v2.json` e `.agent/evidence/ai-mirror-matrix-v3.json`; checkpoint `0105-ai-special-mirror-parity.md`.

- 2026-12-05 — Unidade 0106 corrigiu a ordem AI-only em que o primeiro especial do tick podia cancelar o especial adversário que também atingia impacto naquele tick. Os dois relógios agora avançam antes da resolução e ambos os contatos simultâneos são mantidos. `ai_only_smoke`, trace (3 pares) e matriz (12 partidas) passaram; trace/matriz repetidos duas vezes com saídas idênticas. Matriz permanece em 3/6 invariantes, 3/6 Red/Red, 0 unresolved; GATE-05 segue aberto. `make test` integral foi adiado por processos Godot já ativos no mesmo workspace; nenhum gate foi declarado. Evidência `.agent/evidence/ai-mirror-special-interrupt-order-v1.md`; checkpoint `.agent/checkpoints/0106-ai-mirror-special-interrupt-order.md`.

- 2026-12-05 — Unidade 0107 moveu o HP dos primários para os registros de combatente; aliases `player_hp`/`rival_hp` continuam compatíveis como propriedades sincronizadas. `team_arena_smoke`, `ai_only_smoke` e `arena_smoke` passaram via verificador Godot, cobrindo sync bidirecional, reset, 1v1–4v4, FFA e fluxos de eliminação/rematch. A suíte integral não foi executada por processos Godot preexistentes ativos. Refatoração de ataques/energia/estados e matriz completa permanecem pendentes; sem aprovação de GATE-08. Evidência `.agent/evidence/primary-health-team-state-v1.md`; checkpoint `.agent/checkpoints/0107-primary-health-team-state.md`.

- 2026-12-05 — Unidade 0108 moveu energia primária para os registros de equipe e incluiu a reserva na assinatura determinística por combatente. `team_arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram com logs hasheados. A suíte integral continua pendente enquanto processos Godot preexistentes de RPG/rede estão ativos. Ainda faltam ataques/cooldowns/estados por ator e a matriz integral; GATE-08 aberto. Evidência `.agent/evidence/primary-energy-team-state-v1.md`; checkpoint `.agent/checkpoints/0108-primary-energy-team-state.md`.

- 2026-12-05 — Unidade 0109 moveu os cooldowns de ataque primários para os registros de combatente, preservando aliases de compatibilidade. `team_arena_smoke`, `combat_determinism_smoke` (90 ticks × modos locais) e `ai_only_smoke` passaram via verificador Godot 4.6.1. Hash/replay inclui o cooldown. Estados de fase permanecem pendentes; suíte integral não foi executada devido aos processos Godot preexistentes ativos. GATE-08 segue aberto. Evidência `.agent/evidence/primary-attack-cooldown-team-state-v1.md`; checkpoint `.agent/checkpoints/0109-primary-attack-cooldown-team-state.md`.

- 2026-12-05 — Unidade 0110 moveu elapsed/duration de ataques primários e startup/active azul para os registros de combatente; aliases seguem compatíveis, e o hash por equipe contém o estado temporal. `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram, logs hasheados. Ainda faltam flags de ataque e estados defensivos; `make test` integral não foi executado devido aos processos Godot RPG/network ainda ativos. GATE-08 aberto. Evidência `.agent/evidence/primary-attack-timing-team-state-v1.md`; checkpoint 0110.

- 2026-12-05 — Unidade 0111 concluiu o armazenamento das flags, tipo/direção, escala de dano e combo dos ataques primários nos registros de equipe, preservando aliases. `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram em Godot 4.6.1; logs e hashes em `.agent/evidence/primary-attack-flags-*-smoke-v1.txt`. `make test` integral não executado devido a dois processos Godot preexistentes ativos. Defesa/status/hitstun e GATE-08 continuam abertos; checkpoint `.agent/checkpoints/0111-primary-attack-flags-team-state.md`.

- 2026-12-05 — Unidade 0112 migrou guarda, status, stagger, hitstun, knockdown e invulnerabilidade de recuperação dos primários aos registros de equipe, mantendo aliases. `team_arena_smoke`, `impact_state_smoke`, `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram após correção de parse. `make test` integral não executado por processos Godot preexistentes ativos; GATE-08 segue aberto. Evidência `.agent/evidence/primary-defense-status-team-state-v1.md`; checkpoint 0112.

- 2026-12-05 — Unidade 0113 migrou o cooldown e os estados de fase/pendência dos especiais primários para os registros de equipe, incluindo o flash azul e janelas startup/active. `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram após completar o reset de startup/active. `make test` integral não executado por processos Godot preexistentes; GATE-08 continua aberto. Evidência `.agent/evidence/primary-special-team-state-v1.md`; checkpoint 0113.

- 2026-12-05 — Unidade 0114 moveu dash/invulnerabilidade, fase/direção do dash e cooldowns de projétil para os registros primários; estado dinâmico de projéteis permanece global e hashado. `team_arena_smoke`, `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram, incluindo colisões reais de projéteis. `make test` integral não executado por processos Godot preexistentes; GATE-08 aberto. Evidência `.agent/evidence/primary-movement-projectile-team-state-v1.md`; checkpoint 0114.

- 2026-12-05 — Unidade 0115 migrou estado de corrida, arco/gravidade/velocidade de salto, aterrissagem e janela/flash do contra-ataque aos registros primários. Smokes de equipe, arena, replay determinístico e AI-only passaram. `make test` integral continua adiado por processos Godot preexistentes; GATE-08 aberto. Evidência `.agent/evidence/primary-locomotion-team-state-v1.md`; checkpoint 0115.

- 2026-12-05 — Unidade 0116 migrou facing, timers de ataque/hit e estado/tempo visual de animação dos primários. O estado enum e orientação entram na assinatura; o relógio visual fica fora do hash para preservar determinismo entre 60/144 Hz. Smokes de equipe, arena, replay multirrate e AI-only passaram. `make test` integral não executado devido a processos preexistentes; GATE-08 aberto. Evidência `.agent/evidence/primary-orientation-animation-team-state-v1.md`; checkpoint 0116.

- 2026-12-05 — Unidade 0117 moveu os acumuladores de burn para os registros primários e manteve a cadência: 2 HP de dano quando o relógio cruza um segundo. Smokes de equipe/status, arena, classes, replays e AI-only passaram após tipar variáveis do teste focal. `make test` integral não executado por processos preexistentes; GATE-08 aberto. Evidência `.agent/evidence/primary-status-damage-ticks-team-state-v1.md`; checkpoint 0117.

- 2026-12-05 — Unidade 0118 migrou stacks de Berserker dos dois primários para registros de equipe e hash determinístico. Smokes de equipe, classes (ganho em acerto especial), arena, replay e AI-only passaram. `make test` integral não executado por processos preexistentes; GATE-08 aberto. Evidência `.agent/evidence/primary-class-stacks-team-state-v1.md`; checkpoint 0118.

- 2026-12-05 — Unidade 0119 moveu evolução azul e fusões de classe/elemento por lado aos registros primários, com hash e reset. Smokes de equipe, arena, classes, replay e AI-only passaram. `make test` integral não executado devido a processos Godot preexistentes; GATE-08 aberto. Evidência `.agent/evidence/primary-loadout-flags-team-state-v1.md`; checkpoint 0119.

- 2026-12-05 — Unidade 0120 concluída: espécie ativa (`fighter_index`) e participação persistidas no registro do primário, com fallback de setup, hash e reset verificados. Cinco smokes focados passaram; uma falha inicial de parse do teste foi corrigida e repetida. `make test` integral continua adiado por processos preexistentes; GATE-08 permanece aberto. Evidência `.agent/evidence/primary-species-engagement-team-state-v1.md`, checkpoint `.agent/checkpoints/0120-primary-species-engagement-team-state.md`.

- 2026-12-05 — Unidade 0121 concluída: inventário estático separou dados do lutador, entradas, estado global/modos, orquestração e apresentação. Identificada a trava `guard_input_held` como estado de borda de defesa ainda fora do primário/hash; unidade 0122 migrará apenas esse campo e manterá sua atualização durante hitstop. Sem gate aprovado. Evidência `.agent/evidence/primary-runtime-state-inventory-v1.md`, checkpoint `.agent/checkpoints/0121-primary-runtime-state-inventory.md`.

- 2026-12-05 — Unidade 0122 concluída: latch de entrada de defesa movida ao registro do primário e ao hash, mantendo update durante hitstop. Cinco smokes passaram; contra após hold/hitstop/release/repress verificado. Suíte integral adiada por processos preexistentes; GATE-08 continua aberto. Evidência `.agent/evidence/primary-guard-input-latch-team-state-v1.md`, checkpoint `.agent/checkpoints/0122-primary-guard-input-latch-team-state.md`.

- 2026-12-05 — Unidade 0123 concluída: duelo offline P1/P2 na arena, com entrada independente, defesa, ataques, especial, dash, resultado sem XP single-player e replay determinístico. Cinco smokes PASS; captura OpenGL 1280×720 revisada. Teclado físico/gamepad P2 e modalidade online seguem sem validação. `make test` integral adiado por processo preexistente; GATE-08 aberto. Evidência `.agent/evidence/local-two-player-arena-v1.md`, checkpoint `.agent/checkpoints/0123-local-two-player-arena.md`.

- 2026-12-05 — Unidade 0124 concluída: arena local 2v2 com P1/P2 nos primários e um suporte AI por lado, mantendo 1v1 local e saída padrão. Smokes de equipe e replay determinístico passaram; captura OpenGL inspecionada. Sem seleção de slots genérica nem online misto; `make test` integral adiado por PID preexistente. GATE-08 aberto. Evidência `.agent/evidence/local-mixed-player-bot-teams-v1.md`; checkpoint `.agent/checkpoints/0124-local-mixed-player-bot-teams.md`.

- 2026-12-05 — Unidade 0125 concluída: primeira simulação autoritativa de arena 1v1 em Go, com roster servidor, comandos sequenciados, replay determinístico e resultados. `go test ./...`, `go test -race ./...` e `go vet ./...` passaram. Engine ainda não conectada ao transporte/UI; arena online, sistemas completos de combate e GATE-08/GATE-09 seguem pendentes. Evidência `.agent/evidence/network-authoritative-arena-sim-v1.md`; checkpoint `.agent/checkpoints/0125-authoritative-arena-simulation.md`.

- 2026-12-05 — Unidade 0126 concluída: envelope AW v3 para arena com kinds 13–16, schemas estritos em Godot/Go e vetor golden cruzado. Suíte Go, vet, smoke de protocolo e regressão de lobby v2 passaram. Lobby ainda não processa v3; sem arena online ou GATE-09 aprovado. Evidência `.agent/evidence/network-authoritative-arena-protocol-v3-v1.md`; checkpoint `.agent/checkpoints/0126-authoritative-arena-protocol-v3.md`.


## Unidade 0127 — integração da arena autoritativa ao lobby

**Concluída, somente em loopback.** AW v3 passa pelo lobby existente, a simulação Go comanda o combate e snapshots/results chegam aos dois clientes. Adicionado evento de lotação ao host; compatibilidade cooperativa v2 mantida. `network_arena_client_smoke` comprovou start, envio de um input por cliente, snapshot com hash idêntico e resultado `aborted` após desconexão. Go suite, race, vet, protocolo Godot e regressão v2 passaram. PID preexistente 273373 continua ativo; `make test` integral não foi iniciado. GATE-08/GATE-09 permanecem abertos até a cena visual online e os demais critérios completos.

O proprietário também definiu segurança online proporcional ao risco de um jogo de PC: validar autoridade, sessão, permissões e tráfego comum, sem hardening empresarial, auditoria independente ou operação 24/7. A seção 41 de `PROJECT_SPEC.md`, `goal` e `NETWORK_SPEC.md` registra o escopo; as demais exigências do jogo não foram reduzidas.


## Unidade 0128 — cena online 2D; lote paralelo de áudio

**Cena de arena online concluída em loopback.** O menu abre a cena, que usa `NetworkClient`, arte animal do roster, controles, interpolação visual e HUD de resultado. O smoke foi executado contra lobby temporário e novamente com o servidor Linux empacotado; duas cenas confirmaram input ACK/hash igual, rejeição de Start pelo não-host e aborto por desconexão. Servidores Linux e Windows foram recompilados. Captura OpenGL revisada.

**Lote paralelo:** a linha de áudio gerou e integrou uma ambiência Mosslight original determinística (6 loops de catálogo no total); validador, runtime e exploração passaram. A tarefa pai de áudio continua aberta.

PID 273373 segue ativo; `make test` global não foi executado. GATE-08 (matriz de arena), GATE-09 (multiplayer completo e remoto) e GATE-15 (áudio integral) continuam abertos. Próxima prioridade crítica: retomar `arena.multifighter_modes`; trabalhos independentes seguem concorrentes conforme `.agent/dependencies.json`.

## Unidade 0129 — equipes locais mistas 3v3/4v4

O seletor local P1/P2 agora oferece 1v1, 2v2, 3v3 e 4v4; P1/P2 permanecem nos primários e os outros slots usam suporte IA. Rótulos, retorno ao modo padrão, atribuição de suportes e entrada P1/P2 em 4v4 foram cobertos. Smokes de equipe e replay determinístico repetido passaram: `.agent/evidence/local-mixed-player-bot-teams-3v3-4v4-smoke-v2.txt`, `.agent/evidence/local-mixed-player-bot-teams-3v3-4v4-determinism-v3.txt`. Seleção arbitrária de slots, jogador local adicional, online e matriz total ainda pendem. GATE-08 permanece aberto. PID 273373 continua ativo; `make test` integral adiado.

## Unidade 0130 — faixas Casual/Free com charms equipados

O matchmaking Casual considera, nessa ordem, distância de banda de experiência, banda de raridade do charm persistido, diferença de poder com seus modificadores e ID da criatura. Casual e Free aplicam os efeitos equipados sem normalização Competitiva; o rival da IA também lê seu perfil efetivo. HUD e aviso de Free explicitam as bandas/equipamentos e as vantagens não normalizadas. Smoke do ruleset, replay, arena, loadout Competitivo, inventário, validador de conteúdo e `git diff --check` passaram. Evidência: `.agent/evidence/arena-casual-free-equipment-v1.md`. Teste cobre uma configuração de charms; não fecha equilíbrio global, matchmaking remoto, GATE-08 nem a tarefa ampla de equipamento. `make test` integral segue adiado pelo PID preexistente 273373.

- 2026-12-05 — Unidade 0131: matriz Casual/Free com progressão e equipamento, 1.512 jogos, 0 timeouts, 174,84 s; modo curto repetido com mesmo digest. Encontrado sinal de lado: Vermelho 948 (62,7%) vs. Azul 564, consistente com AI lab 100k. Não calibrar stats nem fechar gates; auditar orientação/estado e executar regressão integral quando PID preexistente 273373 terminar. Evidência `.agent/evidence/arena-pve-balance-matrix-v1.md`; checkpoint `.agent/checkpoints/0131-arena-pve-balance-matrix.md`.
- 2026-12-05 — O detalhamento pareado da unidade 0131 encontrou 208/756 pares espelhados com vencedor no mesmo lado; taxas variam de 5,6% a 59,5% conforme o par de estilos. Prioridade: reproduzir pares com trace idêntico e comparar os caminhos de IA azul/vermelha antes de ajustar stats.
- 2026-12-05 — Unidade 0132: trace configurável e correções no início de ataque, movimento durante ataque e ordem de impactos AI-only simultâneos; alcance de follow-up de combo aplicado igualmente. Smokes focados v2 passaram. Trace Casual v5 ainda diverge em hitstun no tick 46.
- 2026-12-05 — Matriz v2: 1.512/1.512, 0 timeouts, 182,32 s; azul 800, vermelho 712 (47,1%). Mesmo lado vencedor em 188/756 pares espelhados (24,9%), ante 208/756 na v1. Sinal melhorou, mas é somente diagnóstico AI-only; sem aprovação de equilíbrio ou GATE-08. Evidências `.agent/evidence/arena-pve-balance-analysis-v2.md`, `.agent/evidence/arena-pve-mirror-trace-casual-v5.json`, checkpoint 0132.
- 2026-12-05 — Unidade 0133 isolou e corrigiu a escala faltante de hitstun do combo vermelho; trace v6 move a primeira diferença para posição no tick 80. Quatro regressivos focados passaram. Matriz v3: 1.512 completas, 0 timeout, 178,90 s; vermelho 46,8%, 156/756 pares com o mesmo lado vencedor (20,6%). Analisador teve leitura direcional corrigida e análises v1-v3 regeneradas. Resultado AI-only não fecha equilíbrio nem GATE-08; checkpoint 0133.
- 2026-12-05 — Unidade 0134: follow-ups de recuperação/reset de IA foram experimentados; `ai_only_smoke` falhou com 0 dano vermelho no confronto inicial. Lote de gameplay revertido; SHA da arena coincide com a coleta v3 e o primeiro confronto de baseline voltou a 10/5 hits, 99,28/48,64 dano. Sem nova matriz redundante; GATE-08 aberto. Evidência `.agent/evidence/arena-ai-mirror-followup-experiment-v1.md`.
- 2026-12-05 — Unidade 0135 iniciada: benchmark AI-only de 100k no baseline atual, pois a evidência v1 hashava código antigo. Manifesto separado v2; seed 2026 completou 432 partidas em 57,3 s, sem alterar evidência v1. Processo ativo, GATE-07 aberto. Checkpoint `.agent/checkpoints/0135-ai-combat-benchmark-v2-in-progress.md`.
- 2026-12-05 — Unidade 0136: os quinze destinos ativos do menu foram rearranjados em duas colunas após inspeção da captura legada, que mostrava apenas sete. Smoke atualizado passou verificando geometria/visibilidade de todos os botões; captura OpenGL 1280×720 inspecionada, sem clipping. `phase1.main_menu_full_access` continua aberta para funcionalidades ausentes; checkpoint `.agent/checkpoints/0136-main-menu-destination-layout.md`.
- 2026-12-05 — Checkpoint de otimização operacional: benchmark atual atingiu 2.592/100.000 jogos em seis lotes, cada um levando 57–59 s, zero timeout. Ritmo observado projeta cerca de 3h39 restantes para a execução (estimativa, não garantia). O runner já grava cada lote e retoma pelo manifesto; paralelizar este caso aumentaria contenção e alteraria o processo reprodutível, sem benefício medido. Mantida execução única; nenhuma infraestrutura de otimização adicional criada. `.agent/reports/production-optimization-checkpoint-0136.md`.
- 2026-12-05 — Varredura parcial do benchmark v2 em 4.752/100.000 jogos: zero timeouts e viés agregado de lado baixo, mas possíveis desequilíbrios por classe/elemento foram marcados para revisão independente ao fim da amostra; nenhuma calibração baseada em dados parciais. `.agent/reports/ai-combat-benchmark-v2-interim-anomaly-scan.md`; hashes de gameplay mantidos.
- 2026-12-05 — Unidade 0137: integrada na arena uma folha de mordida de quatro poses para Ember Fox via adaptador de apresentação isolado. Smoke confirmou fases, retorno ao idle, fallback das outras espécies e assinatura da simulação inalterada; captura OpenGL inspecionada e validador de arte passou. A fatia visual geral continua pendente. Checkpoint `.agent/checkpoints/0137-ember-fox-bite-animation.md`.
- 2026-12-05 — Recuperado o benchmark v2 após importar corretamente o PNG referenciado: seed 2045 repetido no mesmo manifesto completou 432/432 em 60,5 s, zero timeout, total 8.640/100k. Nenhum lote anterior descartado e hashes verificados antes da recuperação. Runner retomado até o alvo.
- 2026-12-05 — Unidade 0138: quatro espécies-base agora usam ataques básicos ilustrados e específicos de anatomia via adaptador de apresentação. Smoke de 16 quadros, restauração idle e hashes de simulação passou; quatro capturas OpenGL foram inspecionadas e o validador de proveniência/alfa passou. Ataques especiais/defesa/dano e arquétipos restantes seguem pendentes. Checkpoint `.agent/checkpoints/0138-roster-attack-animations.md`.

- 2026-12-05 — Checkpoint operacional 0138: benchmark AI v2 em 12,960/100.000 jogos, 30 lotes; média 59.66s/lote e projeção linear ~3.34h restantes. Sem timeout. Mantida execução serial por concorrência Godot preexistente e ausência de A/B; aprendizado de arte/importação em `.agent/reports/production-optimization-checkpoint-0138.md`. Nenhum ganho percentual alegado.

- 2026-12-05 — Unidade 0139: cliente de arena agora aceita `wss://` remoto, mantém `ws://` restrito a loopback e rejeita credenciais na URL. Smokes de política e arena local/empacotada passaram. Nenhum servidor externo foi contatado; GATE-09 permanece aberto. Evidência `.agent/evidence/network-arena-remote-endpoint-v1.md`; checkpoint `.agent/checkpoints/0139-remote-arena-endpoint.md`.

- 2026-12-05 — Benchmark AI v2: após 12.960/100.000 em 30 lotes, seed 2056 excedeu o guarda de 180 s e repetiu o stall com guarda operacional de 600 s. Sem relatório parcial e sem mudança de hashes; 30 lotes preservados. Não repetir sem instrumentação. Evidência `.agent/evidence/ai-combat-benchmark-v2-seed-2056-timeout-v1.md`.

- 2026-12-05 — Causa do aparente stall do seed 2056 identificada: 1/432 duelos fica sem dano após 7.200 ticks (também a 14.400); a asserção de cobertura falha e Godot não encerra, levando ao guarda de 180/600 s. Match defensivo/adaptativo isolado com perfil completo; manter seed fora da amostra válida até correção reproduzível. Evidência `.agent/evidence/ai-combat-benchmark-v2-seed-2056-diagnostic-v1.md`; checkpoint 0140.

- 2026-12-05 — Unidade 0141: novo trace por tick localizou a segunda causa do seed 2056: a IA adaptativa oscilava na borda entre recuo e avanço, repetindo ataques sem novos acertos. A política agora segura posição e pode contra-atacar quando o recuo está bloqueado. `make ai-adaptive-boundary-smoke` passou nos casos antigo e novo; a matriz diagnóstica 2056 concluiu 432/432, zero não resolvidas e cobertura completa dos estratos declarados. Benchmark oficial v4 reiniciado sob hashes atuais: seed 2026, 432/432, 60,48 s; coleta 100k em andamento. v2 preservado em 12.960 e v3 descartado por hash antigo; nenhuma amostra foi combinada. GATE-07 permanece aberto. Evidências `.agent/evidence/arena-ai-timeout-trace-v6.json`, `.agent/evidence/ai-style-matrix-seed2056-fixed-diagnostic.json` e `.agent/evidence/ai-combat-benchmark-100k-v4-progress.json`; checkpoint `.agent/checkpoints/0141-adaptive-retreat-edge-stall.md`.

- 2026-12-05 — Unidade `audio.scene_cue_manifest_coverage_v1`: manifesto de áudio agora vincula os doze contextos de minigame e os eventos de aviso/impacto do Rootback aos arquivos de cue; o validador exige caminho, SHA-256 e formato PCM corretos. Validação geral e smoke focal passaram; conferi que todos os 80 WAVs permaneceram sem alteração. A evidência é estrutural e não aprova audição, mix ou playback; GATE-15 continua aberto. `.agent/checkpoints/audio-scene-cue-manifest-coverage-v1.md` e `.agent/evidence/audio-scene-cue-manifest-coverage-v1.txt`.

- 2026-12-05 — Confirmação oficial da unidade 0141: benchmark v4 concluiu o seed 2056 (432/432, 62,875 s, zero timeout), o mesmo seed que paralisava o v2; coleta total em 13.392/100.000, zero timeout, 31 lotes. Hashes das fontes conferidos, sem divergências. GATE-07 continua aberto até meta e análise final. Progresso `.agent/evidence/ai-combat-benchmark-100k-v4-progress.json`; relatório `.agent/reports/ai-combat-benchmark-100k-v4.md`.

- 2026-12-05 — Unidade `phase1.community_server_directory_manual_v1`: novo destino Community Servers permite guardar/remover até 24 endpoints e abrir a arena com o escolhido preenchido, sem auto-conectar. Política local usa cliente existente e `wss://` para remoto. Smoke do diretório, fluxo completo do menu, fluxo das cenas e `git diff --check` passaram; nenhum endpoint remoto foi acessado. A asserção de `scene_flow_smoke` foi alinhada ao comportamento atual: a exploração restaura a ambiência Mosslight depois da corrida aquática. Descoberta/matchmaking e GATE-09 permanecem pendentes. Evidências `.agent/checkpoints/community-server-directory-manual-v1.md`, `.agent/evidence/community-server-directory-manual-v1.txt`.

- 2026-12-05 — Unidade `network.public_room_discovery_v1`: AW v1 mantém criação privada como padrão e adiciona visibilidade pública opcional, listagem determinística de até 16 salas públicas abertas no servidor conectado e seleção/entrada pela cena da arena. Testes Go de isolamento privado/capacidade, protocolo Godot e dois clientes passaram; `make network-arena-smoke` também passou na cena e no servidor Linux empacotado. Servidor continua loopback-only; não aprova GATE-09 nem cobre descoberta entre servidores ou matchmaking. Evidência `.agent/checkpoints/network-public-room-discovery-v1.md` e `.agent/evidence/network-public-room-discovery-v1.txt`.
- Checkpoint operacional: benchmark v4 avançou para 28.944/100.000, 67 lotes, zero timeouts; runner segue ativo. O teste amplo inicial de `server/internal/lobby` teve um timeout em teste autoritativo preexistente sob contenção; a suíte do lobby passou no rerun executado por `make network-arena-smoke`. Hashes de combate/content do v4 foram conferidos e permanecem válidos.

- 2026-12-05 — Unidade `network.active_arena_reconnect_v1`: arena ativa agora pausa até 30 s em desconexão e retoma o mesmo slot/snapshot via token rotativo; peer recebe aviso e estado sincronizado; expiração aborta. Testes Go cobriram rebind de sessão, preservação do hash/slot/sequência, uso único do token e expiração; smokes Godot cobriram cliente, cena e servidor Linux empacotado. GATE-09 segue aberto; co-op ativo, hosting remoto e persistência não foram incluídos. Evidência `.agent/checkpoints/network-active-match-reconnect-v1.md` e `.agent/evidence/network-active-match-reconnect-v1.txt`.
- Checkpoint do benchmark: v4 chegou a 28.944/100.000, 67 lotes, zero timeouts; runner continua ativo e fontes hashadas conferem.

- 2026-12-05 — Unidade `network.active_coop_reconnect_v1`: co-op AW v2 pausa a simulação por até 30 s ao perder uma sessão ativa; kind 13 retoma o mesmo slot/estado/sequência por token de uso único rotativo e kind 14 devolve o snapshot. Expiração aborta; kind 12 continua recuperando o resultado terminal. Go focado, protocolo Godot e smoke real de dois clientes passaram; a partida concluiu com hash compartilhado. GATE-09 aberto. Evidência `.agent/checkpoints/network-coop-active-reconnect-v1.md`, `.agent/evidence/network-coop-active-reconnect-v1.txt`.
- Benchmark AI v4 permanece em execução no PID 411820: 34.992/100.000, 81 lotes, zero timeout; último lote de 432 em 65,011 s. Média 63,246 s/lote; ETA linear restante ~2h39, sem garantia. Conferir manifesto antes de nova sincronização e manter fontes hashadas congeladas.
- 2026-12-05 — Unidade `network.basic_fifo_matchmaking_v1`: lobby AW v1 combina os dois primeiros jogadores da fila FIFO numa sala privada de arena, informa host/guest, permite cancelar antes do pareamento e remove sessões desconectadas. Quick Match foi integrado à cena de arena; o host inicia o duelo autoritativo AW v3. Go (cancelamento/desconexão/pareamento, 10 repetições), Godot de duas cenas, protocolo e pacote Linux passaram; binário Windows recompilado sem runtime Windows. Não há bots/rating/cross-server; GATE-09 permanece aberto. Evidência `.agent/checkpoints/network-basic-fifo-matchmaking-v1.md` e `.agent/evidence/network-basic-fifo-matchmaking-v1.txt`.

- Checkpoint de continuidade: benchmark v4 em 38,880/100.000, 90 lotes, zero timeout; runner PID 411820 continua ativo. Hashes de matriz/regras conferidos no manifesto; manter congelados.

- 2026-12-05 — Unidade `network.arena_matchmaking_bot_fill_v1`: se a cabeça da fila FIFO aguarda 15 s sem par, lobby inicia arena privada 1v1 AW v3 contra bot `moss_badger`; o bot usa inputs autoritativos. Teste Go cobre slot, input ID e tick; matchmaking smoke repetido, duas cenas Godot, pacote Linux/Windows e ciclo de vida Linux passaram. IA heurística sem balanceamento; Windows apenas cross-compiled. Times, espectadores, replay online e hosting remoto continuam pendentes; GATE-09 segue em andamento. Evidência `.agent/checkpoints/network-arena-bot-fill-v1.md` e `.agent/evidence/network-arena-bot-fill-v1.txt`.

- 2026-12-05 — Unidade `network.live_arena_spectators_v1`: AW v1 kind 13/14 permite entrar por room ID em arena ativa; até seis espectadores recebem snapshot, pausa/reconexão e resultado sem ocupar slot ou enviar comandos. A UI Watch mostra ambos os animais. Teste Go repetido 10× cobre sync, rejeição de input, saída sem abortar e resultado terminal; E2E Godot de três cenas confirma tick/hash comum. Protocolo, builds locais, arena cliente/cena e servidor Linux passaram. Windows só cross-compile. Replays, times e hosting remoto continuam pendentes; GATE-09 segue em andamento. Evidências `.agent/checkpoints/network-live-arena-spectators-v1.md` e `.agent/evidence/network-live-arena-spectators-v1.txt`.

- 2026-12-05 — Incremento em `network.online_arena_replay_v1` (ainda `IN_PROGRESS`): replay AW v3 terminal é reexecutado e verificado no servidor; frames 10 Hz e comandos aceitos são baixados por páginas ≤1 KiB; cliente Godot tem playback, seek, velocidades e export JSON. Go wire E2E, contrato e playback passaram. A regressão ampla compilou pacotes Linux/Windows e passou Go/Godot; o primeiro reconnect E2E revelou colisão de kind AW v1/v3, corrigida e confirmada no rerun. Download de replay ponta a ponta pelo cliente Godot ainda precisa smoke. Sala/replay são voláteis; GATE-09 aberto. Ver `.agent/checkpoints/network-online-arena-replay-v1.md` e `.agent/evidence/network-online-arena-replay-v1.txt`.
- Benchmark AI v4 consultado durante o checkpoint: 54.432/100.000, 126 lotes, seed 2151 no primeiro sync. Execução preservada; fonte/regra hashadas mantidas. Gargalo observado: processamento serial de um lote Godot (~um núcleo). Não foi medido ganho de produtividade nem alterado o benchmark.

- 2026-12-05 — `network.online_arena_replay_v1` concluída: o alvo `make network-replay-smoke` passou Go, schema/paginações, playback e E2E real de dois clientes `NetworkClient` Godot sobre WebSocket: partida AW v3, download paginado de frames/comandos, hashes/streams iguais e export JSON. A unidade cobre somente replay 1v1 volátil; GATE-09 segue parcial.
- 2026-12-05 — `network.community_hosting_guide_v1` concluiu `NETWORK_HOSTING.md` com binário empacotado, loopback atrás de proxy TLS/WSS, health check e limites operacionais. `local-lobby-server-smoke` passou no Linux. Nenhum host remoto/DNS/TLS/NAT foi executado; GATE-09 permanece `IN_PROGRESS`.
- 2026-12-05 — `network.team_arena_sim_v1` adicionou simulação autoritativa aditiva de quatro sessões/slots e resolução 2v2 determinística. Go focused PASS para ownership, sequência, knockout simultâneo e replay/hash. Ainda falta protocolo/lobby/cliente de quatro participantes; a tarefa integral de 2v2 está aberta e GATE-09 não foi aprovado. Evidências `.agent/checkpoints/network-team-arena-sim-v1.md`, `.agent/evidence/network-team-arena-sim-v1.txt`.
- 2026-12-05 — `network.team_arena_protocol_envelope_v1` reservou envelope AW v4 e kinds 20–26; testes Go preservam v1/v2/v3 e rejeitam colisões. Schemas v4, lobby e Godot ainda pendentes. Evidência `.agent/checkpoints/network-team-arena-protocol-v1.md`; GATE-09 aberto.
- 2026-12-05 — `network.team_arena_godot_contract_v1`: Godot reconhece AW v4 e valida schemas estritos de slot/equipe/4 fighters; `NetworkClient` tem APIs tipadas de start/input/reconnect. `make network-protocol-smoke` PASS com v1–v3 preservados. Lobby/E2E real 2v2 ainda ausentes; GATE-09 aberto.

- 2026-12-05 — `network.online_team_arena_v1` concluída como fatia integrada: lobby Go AW v4 recebe quatro clientes, atribui slots 0–3 por ordem de entrada e executa 2v2 autoritativo; reconexão retoma o slot, espectadores AW v1 recebem snapshots v4 e o servidor verifica replay/hash terminal. Smoke agregado com quatro `NetworkClient`, quatro cenas Godot e cena espectadora passou; `go test ./...`, regressão AW v3/servidor Linux empacotado, lifecycle local e importação Godot passaram. Windows só cross-compiled; replay de equipe não é baixável; GATE-09 segue aberto. Evidências `.agent/checkpoints/network-online-team-arena-v1.md`, `.agent/evidence/network-online-team-arena-v1.txt`.
- Checkpoint operacional Adendo IV: benchmark AI v4 continua ativo (PID Python 411820); manifesto registra 174 lotes/75.168 partidas completas, 11.044,896 s acumulados nos lotes e seed mais recente 2199 (62,205 s). Os hashes de matriz/regras seguem congelados; processamento serial é gargalo observado. Sem A/B comparável, nenhum ganho de produtividade alegado.

- 2026-12-05 — `arena.authored_special_attack_animation_roster_v1`: gerei e integrei quatro especiais 2D animais 4×1 para as espécies-base; carga, lançamento, impacto e recuperação selecionam frames sem alterar hash da simulação, para jogador/rival, com retorno à idle. Smoke especial e regressão de ataques básicos passaram sem warnings de teardown; quatro capturas OpenGL revisadas; `validate_assets.py` PASS (12 tiras RGBA/proveniência íntegra). Benchmark v4 permaneceu intacto: os 11 hashes de entrada conferiram. Evoluções, demais estados/espécies e gate integral seguem pendentes. Checkpoint `.agent/checkpoints/0142-authored-special-attack-roster.md`; evidência `.agent/evidence/arena-authored-special-attack-roster-v1.txt`.

- 2026-12-05 — `arena.authored_hit_reactions_roster_v1`: quatro strips de impacto 2D não gráfico adicionados às espécies-base, com quatro quadros cronometrados e seleção player/rival acima de ataque/especial. Smokes focal de hit/especial/ataque passaram; quatro capturas OpenGL foram inspecionadas; validador reporta 16/16 animações runtime-integradas. `scripts/arena.gd` e regras não mudaram. GATE-02/03/08 permanecem abertos. Checkpoint `.agent/checkpoints/0143-authored-hit-reactions-roster.md`; evidência `.agent/evidence/arena-authored-hit-reactions-roster-v1.txt`.
- Benchmark v4: 80.352/100.000 válidas (186 lotes, zero timeouts). Seed 2212 executou 432 partidas, mas o wrapper falhou ao carregar PNGs ainda não importados no headless e não agregou esse lote. Importação concluída será seguida de retomada do mesmo manifesto; as 11 entradas congeladas serão re-hashadas.
- Recuperação verificada do benchmark v4: após `make import`, 11 hashes congelados conferem e seed 2212 completou na retomada (432/432, SHA-256 `cd1e8c0f37149ccf003c74e5f266179b5100a86bdb9b7236563670e7ae5ad023`). Seed 2213 também passou. Última leitura: 81.216/100.000, 188 lotes, zero timeouts; runner contínuo segue ativo.
- Monitoramento do benchmark: lote seed 2214 concluído (432 partidas, 66,586 s, report SHA-256 `0738368f1e977641250f029d0b501a9f1cedbeb4f5cbca9d7fa1bc9539718b22`); manifesto agora marca 81.648/100.000, 189 lotes, zero timeouts. Runner continua ativo no PID 468512; hash das entradas congeladas permanece verificado.

- 2026-12-05 — `phase1.main_menu_sound_controls_settings_v1`: menu agora expõe Settings com hub para o mixer de som e todos os 17 bindings teclado/gamepad. Captura, cancelamento de remapeamento e navegação foram cobertos por `main_menu_smoke`; três capturas OpenGL 1280×720 revisadas. Não alterei configurações persistidas do proprietário. Ainda faltam acessibilidade global e demais interfaces da seção 34; tarefa parent/menu completo e GATE-13 ficam abertos. Checkpoint `.agent/checkpoints/0144-main-menu-settings-controls.md`.
- Benchmark v4 foi interrompido por SIGTERM após o lote 2217; manifesto permaneceu válido em 82.944/100.000, sem timeout nem lote parcial. Após verificar novamente os 11 hashes, o mesmo manifesto foi retomado; nova execução ativa desde seed 2218.

- 2026-12-05 — `quality.animation_roster_contact_sheet_v1`: contact sheet 4×4 organiza 16 strips integrados (quatro espécies-base × idle/ataque/especial/hit), lê a proveniência canônica e registra hash por fonte/saída. Gerador repetido com SHA idêntico `b970aa2be305a96ff78e801f3bb29c92790d2cc1f7f241b2594b3f161215b70f`; revisão visual feita. Não cobre evoluções ou estados restantes; sem aprovação GATE-02/03/08. `.agent/checkpoints/0145-animation-roster-contact-sheet.md`.
- Monitoramento atual do benchmark v4: seed 2219 e 2220 concluídos; contagem válida 84.240/100.000 (195 lotes, zero timeouts). A sessão foi encerrada por SIGTERM depois do seed 2220; 11 hashes conferidos e todas as amostras registradas. Continuidade usa o mesmo manifesto em invocações curtas com um lote cada para tornar checkpoints frequentes.
- Lotes curtos v4: seeds 2221, 2222 e 2223 concluídos (1.296 partidas, zero timeouts), manifest 85.536/100.000; hashes individuais persistidos. SHA-256 do seed 2223: `4d51d1fe5e44f55e780504434d4579953ecde0fdfee4749bd40559938cd6d3b2`. Próxima rodada de três lotes iniciada no mesmo manifesto.
- Rodada curta v4 concluída com seeds 2224–2226: 1.296 combates adicionais, 3/3 lotes íntegros, zero timeouts; total 86.832/100.000. Runner novo está ativo para seeds 2227–2229 no mesmo manifesto.
- Lotes 2227–2229 concluídos na rodada curta: 1.296 partidas adicionais, 3/3 completos, zero timeout; total 88.128/100.000. Seed 2229 report SHA-256 `4bfc4980a13a55b6cbcbadcc2656dfe587f963c5585b2cb357101e9117db106a`. Nova rodada começa em 2230.
- Lotes 2230–2232 concluídos: +1.296 partidas, 3/3 lotes íntegros, zero timeout; manifesto v4 em 89.424/100.000 (207 lotes). Nova rodada curta ativa, próximo seed 2233.
- Continuidade benchmark: seed 2233 completou 432 partidas (63,847 s, zero timeout), manifesto em 89.856/100.000 (208 lotes). Próximo seed 2234 iniciado no runner bounded.
- Lotes 2233–2235 concluídos em rodada limitada: 1.296 partidas (3/3), zero timeouts; estado 90.720/100.000, 210 lotes. Nova rodada de até três lotes ativa, começando pelo seed 2236.
- Lotes curtos 2236–2238 concluídos (1.296 partidas, zero timeout); v4 em 92.016/100.000 e 213 lotes. Rodada seguinte ativa a partir do seed 2239.
- Lotes 2239–2241 concluídos (1.296 combates, zero timeout), total v4 93.312/100.000 em 216 lotes. Nova rodada curta ativa a partir do seed 2242.
- Lotes 2242–2244 concluídos (1.296 partidas, zero timeout); estado v4 94.608/100.000, 219 lotes. Nova rodada de três lotes ativa a partir de 2245.
- Lotes 2245–2247 concluídos (1.296 combates, zero timeout); benchmark v4 em 95.904/100.000, 222 lotes. Faltam dez lotes para completar a meta arredondada do runner; nova rodada ativa em 2248.
- Lotes 2248–2250 completos: 1.296 combates, zero timeout; benchmark em 97.200/100.000, 225 lotes. Sete lotes adicionais são necessários para superar o mínimo de 100k. Runner atual começou no seed 2251.
- Lotes 2251–2253 completos: +1.296 partidas, zero timeout; v4 em 98.496/100.000 (228 lotes). Quatro lotes arredondam o total para 100.224; execução atual começa no seed 2254.
- Lotes 2254–2256 concluídos; total 99.792/100.000, 231 lotes, zero timeout. Último lote é 208 partidas abaixo do limiar; lote final seed 2257 está ativo e deve elevar total para 100.224.


## 2026-12-05 — Benchmark AI-only v4, análise concluída

- Coleta oficial: 100.224/100.000 partidas completas, 232 seeds contíguas (2026–2257), 66.816 duelos, 33.408 partidas de equipe e zero timeouts. Os 11 SHA-256 congelados conferem com o manifesto.
- Repeti o seed 2257: 432/432 e SHA-256 idêntico ao batch oficial (`3d3263fad4428a42c0de667f7a4c3d96fd83496e09ea2b2170f9d92b7e3f0d9a`). `make analyze-combat-100k-v4` gera o relatório a partir do manifesto e falha em caso de coleta incompleta ou hash divergente.
- Observabilidade: 14,755.625 s de execução Godot acumulada nos batches (média 63.602 s/batch; não inclui intervalos entre processos). Execução serial recuperável foi mantida; não há comparação A/B para alegar benefício de paralelização. O relatório agora automatiza a agregação; economia não mensurada.
- Global Blue 50,12% (IC95% Wilson 49,81–50,43); modo equipe Blue 16.053 × Red 17.355. Há 2 classes, 6 elementos, 14 fusões de classe e 14 fusões elementais fora da faixa inicial pela regra nominal; estilos têm amplitude forte. Ver `.agent/reports/ai-combat-benchmark-100k-v4.md`.
- `failed_seed=2212` e `failure_tail` preservam erro transitório de loader PNG, mas o seed 2212 aparece completo e a coleta terminou; isso é histórico, não partida contabilizada como falha final.
- Fechada apenas a unidade de coleta/relatório. Revisão causal/calibração, testes contra jogadores humanos e GATE-07 permanecem abertos; nenhuma aprovação global. Próxima unidade: decompor anomalias da arena e continuar o vertical slice. Checkpoint `.agent/checkpoints/0146-ai-combat-benchmark-v4-analysis.md`.


## 2026-12-05 — Perfis animais de guarda e esquiva

- A camada visual da arena agora distingue guarda/esquiva de Ember Fox, Moss Badger, River Otter e Amber Beetle por compressão, apoio, alongamento e inclinação, sem alterar combate ou hitboxes.
- `make arena-guard-dodge-visual-smoke` passou em ambos os lados e comprovou pose distinta por espécie com hash de simulação invariável. `make capture-guard-dodge-visuals` gerou oito capturas OpenGL 1280×720, inspecionadas visualmente.
- A seção 12 permanece incompleta em muitos estados; GATE-02/03/08 e a arena vertical slice continuam abertos. Evidência `.agent/checkpoints/0147-species-guard-dodge-poses.md`.


## 2026-12-05 — Ataque pesado visual por espécie

- A arena agora apresenta antecipação, avanço no impacto e recuperação específicos por espécie para ataques pesados das quatro criaturas-base; diferencia visualmente ataques leves e pesados nos dois lados. Reutiliza as tiras de ataque básico autorais com transformações paramétricas, ainda sem strips próprios de ataque pesado.
- Smoke focado confirmou quatro espécies, ambos os lados e hash de simulação invariável. Quatro capturas OpenGL 1280×720 foram revisadas. `.agent/checkpoints/0148-species-heavy-attack-poses.md`.
- Persistem lacunas na seção 12 e na aceitação completa audiovisual/fluxo da arena; GATE-02/03/08 continuam abertos.


## 2026-12-05 — Estados aéreos paramétricos por espécie

- Salto, queda e aterrissagem agora variam por anatomia nas quatro criaturas-base para o lutador controlado. A altura de teste respeita a trajetória física (pico aproximado 66 px); 12 capturas 1280×720 foram revistas sem cortes.
- Smoke focal e regressão de ataque pesado, guarda/esquiva, ataque básico, especial e hit reactions passaram; todos os estados mantêm o hash de simulação. Evidência `.agent/checkpoints/0149-species-airborne-poses.md`.
- O rival ainda não tem ação de salto, os estados não têm strips dedicados e natação/voo permanecem pendentes. GATE-02/03/08 seguem abertos.


## 2026-12-05 — Build local de PC de depuração

- Adicionado preset Linux/X11 x86_64 e os alvos `make export-linux-debug` / `make smoke-linux-debug`. Build local `build/anima-wilds-linux-debug.x86_64` (101.575.856 bytes; SHA-256 `5951cb5e6d4af8e0cebb634694e62cdb2eafb2f7fa3054dd62542afdcd670160`) abre o menu e roda 120 frames em runtime headless e OpenGL/Xvfb; ambos exit 0.
- Esta é uma versão compilável/testável para o marco solicitado pelo proprietário, não um release nem a versão 1.0. Sem distribuição externa. A especificação integral permanece; o Goal foi pausado após registrar esta evidência. Ver `.agent/checkpoints/0150-local-linux-debug-build.md`.

## 2026-12-05 — Preparação Codex Cloud e build automatizada

- Preparados `.codex/CLOUD_ENVIRONMENT.md` e o instalador `tools/setup_godot_4_6_1.sh` com Godot 4.6.1 stable e template Linux x86_64 fixados. A publicação do ambiente reutilizável ainda requer a interface Cloud da conta.
- Adicionado workflow que exporta e smoke-testa a build debug Linux em push para `main`, pull request ou disparo manual; executável, manifesto e checksum são guardados no artefato da execução por 30 dias.
- Validações locais: YAML, sintaxe Bash, instalador idempotente e whitespace passaram. A execução GitHub Actions `47558923128` passou em todos os passos e anexou o artefato por 30 dias. Falta publicar o ambiente reutilizável pela interface da conta Codex Cloud; nenhuma mudança de gameplay ou avanço do Goal pausado foi feita. Evidência `.agent/evidence/cloud-github-actions-build-v1.txt`.

## 2026-12-05 — Migração do GitHub para a nova conta

- SSH autenticou como `rfsolucoesfamiliares-tech`; o histórico completo de `main` está em `rfsolucoesfamiliares-tech/wild`.
- Actions run `47561856506` passou e anexou o build artifact; o ambiente Cloud está publicado e conectado.

- Subunidade local concluída: IA adversária esquiva de ataques próximos em startup com salto determinístico, perfil por espécie e recuperação com cooldown. O hash cobre a trajetória e o cooldown; a hitbox do P1 considera a altura. AI-only e Competitive Trial não mudam. `team_arena_smoke` e `make test` passaram. A tarefa `arena.multifighter_modes` e GATE-08 permanecem em progresso; evidência `.agent/evidence/local-ai-jump-v1.md`, checkpoint 0154.
- Build de depuração Linux/X11 publicada pela Actions no commit `b3dff5e`; smokes headless e gráficos passaram e o executável baixado conferiu SHA-256 (`2b4aa136…7e1d90a`, 101.580.544 bytes). O Goal 1.0 permanece ativo; evidência `.agent/evidence/github-actions-build-0155.md`.


## 2026-12-05 — Unidade 0156: salto defensivo da IA de apoio local

- Implementado em equipes mistas locais 2v2–4v4, com decisão por ataque primário iminente, física da espécie, altura física no hurtbox/animação/sombra e recuperação/cooldown incluídos no estado determinístico. AI-only e Competitive Trial preservam a política.
- `team_arena_smoke`, suíte integral `make test` e exportação + smokes headless/OpenGL `make smoke-linux-debug` passaram. Build local: 101584800 bytes, SHA-256 `0b78790d0125957b5adeee6dff20604624bbc8a9d9e0fad2e424fd7b6c912c2c`. Evidência `.agent/evidence/local-support-ai-jump-v1.md`.
- `arena.multifighter_modes`, GATE-08 e Goal 1.0 seguem incompletos. Actions no commit `e44a6cf` passou (run `47569425110`); executável e checksum verificados. Checkpoint `.agent/checkpoints/0156-local-support-ai-jump.md`.


## 2026-12-05 — Build Actions do salto de apoio local

- Commit `e44a6cf653e946729f649a85b2afcb6a67ccae09` compilado e publicado pela Actions, run `47569425110`: export Linux/X11, smoke headless/OpenGL, checksum, manifesto e upload passaram. Executável baixado e verificado (`101584800` bytes; SHA-256 `30cfb025b91dd5770928d7289d1ad762b0d9e1c8a1d6e6aeda4728e0ffb3a7e6`). Artefato retido por 30 dias.
- Esta evidência cobre o build testável da unidade; não aprova a matriz completa, GATE-08 nem o Goal. Checkpoint `.agent/checkpoints/0157-actions-build-local-support-ai.md`.


## 2026-12-05 — Unidade 0158: reset de salto dos apoios

- Corrigido o reset do salto defensivo de aliados locais: rematch limpa arco, altura, aterrissagem e cooldown dos apoios azuis e vermelhos e restaura spawn/pose.
- Saltos bilaterais e rematch passaram em `team_arena_smoke`; suíte `make test` e `git diff --check` também passaram. Evidência `.agent/evidence/local-support-ai-jump-reset-v1.md`.
- Próxima etapa é o build do commit via GitHub Actions; `arena.multifighter_modes`, GATE-08 e Goal permanecem em progresso. Checkpoint `.agent/checkpoints/0158-local-support-jump-reset.md`.


## 2026-12-05 — Build Actions da unidade 0158

- A correção do reset de salto dos apoios foi compilada no commit `48321be0fec55bd6f6e461d84cdc214de2e23ca5`. Actions run `47570439975` passou em export Linux/X11, smokes headless/OpenGL, manifesto, checksum e upload. Artefato verificado: 101585168 bytes, SHA-256 `edd1301055dff79ee34d366f8708d2a8f4962049d8d59cbdeba72262aadeb30d`.
- GATE-08 e o Goal continuam abertos. Checkpoint `.agent/checkpoints/0159-actions-support-reset-build.md`.

## 2026-12-05 — Unidade 0160: salto da IA evita melee no chão

- Corrigido e coberto em simulação Casual real: a IA salta com antecedência suficiente e sua hurtbox compacta elevada evita a hitbox de um ataque terrestre; a IA não perde HP e aterrissa em recuperação. AI-only e Competitive Trial preservam sua política.
- `team_arena_smoke`, `make test` integral e `git diff --check` passaram. Evidência `.agent/evidence/local-ai-jump-melee-evasion-v1.md`; checkpoint `.agent/checkpoints/0160-local-ai-jump-melee-evasion.md`.
- Próximo passo: enviar a versão ao GitHub Actions e verificar o build distribuível para teste. `arena.multifighter_modes`, GATE-08 e o Goal 1.0 permanecem incompletos.

## 2026-12-05 — Build compilável 0161

- Publicado na `main` e compilado pelo GitHub Actions: commit `871f0a1f00264cd163bde194928edd8fb3412e1e`, run `47572085557` concluído com sucesso. Export Linux/X11, smokes empacotados headless/OpenGL, manifesto, checksum e upload passaram.
- Artefato baixado e validado: 101586016 bytes, SHA-256 `0c1d2cf65026a920df89df12df1697744f1d283e391f366dd2f0ccdfd519d077`; executável local `build/anima-wilds-linux-debug.x86_64`. Evidência `.agent/evidence/github-actions-build-0160.md`.
- Próxima unidade: continuar `arena.multifighter_modes`. GATE-08 e o Goal 1.0 seguem incompletos.

## 2026-12-05 — Unidade 0162: ordenação Casual verificável

- Cinco fixtures repetíveis cobrem prioridade das bandas de experiência/equipamento, proximidade de poder, desempate por ID e fallback. O smoke de regras e `make test` integral passaram; validadores e regressões da rede/minigames também passaram.
- Evidência `.agent/evidence/casual-matchmaking-order-matrix-v1.md` e `.agent/evidence/casual-matchmaking-order-matrix-v1.json`; checkpoint `.agent/checkpoints/0162-casual-matchmaking-order-matrix.md`.
- Esta matriz é um diagnóstico de seleção local, não de equilíbrio global. `arena.competitive_casual_free_modes`, `arena.multifighter_modes`, GATE-08 e Goal 1.0 permanecem abertos.

## 2026-12-05 — Build compilável 0163

- A unidade de ordenação Casual foi publicada na `main` e compilada no Actions run `47573504076`; export Linux/X11, smokes headless/OpenGL empacotados, manifesto, checksum e upload passaram.
- Artefato baixado e verificado: 101588512 bytes; SHA-256 `bed9b63db91f42d9ce12dec695aa624baab9d6b95bff1c2d271f958634fb80d1`. Evidência `.agent/evidence/github-actions-build-0162.md`.
- A matriz é somente diagnóstica. `arena.competitive_casual_free_modes`, `arena.multifighter_modes`, GATE-08 e Goal 1.0 permanecem incompletos.

## 2026-12-05 — Unidade 0164: transição local Casual/Free bloqueada

- Corrigidos os guardas dos handlers internos: Casual e Free não podem ser iniciados/selecionados durante o duelo local P1/P2. A regressão confirma retorno a Exhibition sem abrir a confirmação Free e saída válida do ciclo de modos locais.
- `arena_ruleset_smoke`, suíte completa `make test` e `git diff --check` passaram. Evidência `.agent/evidence/casual-local-duel-transition-v1.md`; checkpoint `.agent/checkpoints/0164-casual-local-duel-transition.md`.
- A matriz completa Casual/Free, `arena.multifighter_modes`, GATE-08 e o Goal permanecem abertos.

## 2026-12-05 — Build compilável 0165

- Commit `e01584adaa2d1cebbe41f90c73fff9617cd6148e` compilado pelo Actions run `47574883238`; export, smokes empacotados headless/OpenGL, manifesto, checksum e upload passaram.
- Artefato verificado: 101589424 bytes; SHA-256 `08ec36a74ff74991227f768a2511fec373d90653f106da039179907cdfdd9d39`. Evidência `.agent/evidence/github-actions-build-0164.md`.
- A correção cobre somente a transição de modo. A tarefa completa Casual/Free, matriz da arena, GATE-08 e Goal 1.0 permanecem abertos.

## Retomada — unidade 0166

- As entradas diretas de torneio e Competitive Trial agora são bloqueadas durante duelos locais P1/P2; interface e chamadas internas mantêm Exhibition, sem abrir popup ou persistir chaveamento.
- `arena_ruleset_smoke` e `make test` integral passaram com o SDK Go instalado no ambiente e caches em `/tmp`. Evidências `.agent/evidence/local-duel-competitive-mode-isolation-v1.md` e `.agent/logs/make-test-local-duel-modes-v1.log`.
- Próxima ação: compilar e publicar artefato via GitHub Actions; depois seguir seção 14. A matriz geral, GATE-08 e Goal 1.0 continuam abertos.

## Retomada — build Actions 0167

- Actions run `47576210588` compilou e smoke-testou a guarda local de torneio/Competitive Trial. Artefato Linux/X11 verificado: 101589632 bytes, SHA-256 `98c163be12f64243c23e2c9d822e1876222bdbe065115be8481209714d06302c`; binário canônico em `build/anima-wilds-linux-debug.x86_64`. Evidência `.agent/evidence/github-actions-build-0166.md`.
- A próxima ação volta à seção 14. A matriz de modos, GATE-08 e Goal 1.0 seguem abertos.

## Retomada — unidade 0168

- A entrada interna do Competitive Trial agora só inicia em Exhibition. Chamadas diretas em Casual/Free mantêm modo, hash e estado Trial; a interface continua bloqueada nesses modos.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/casual-free-competitive-entry-guard-v1.md` e logs focado/integral em `.agent/logs`.
- Próxima ação: compilação na Actions e, em seguida, continuar aceitação Casual/Free. Equilíbrio global, GATE-08 e Goal 1.0 seguem abertos.

## Retomada — build Actions 0169

- O guard de Competitive Trial direto em Casual/Free foi compilado no run `47577188672`; exportação e smokes empacotados passaram. Artefato verificado: 101589536 bytes, SHA-256 `40d8a4ac18ce8180788bbe860681757dd5e2989f9f470da24f7c9fdd67cb2da5`; build local canônica em `build/anima-wilds-linux-debug.x86_64`.
- Evidência `.agent/evidence/github-actions-build-0168.md`. Restam critérios de Casual/Free, a matriz completa e GATE-08; Goal continua ativo.

## Retomada — unidade 0170

- Em Casual e Free, o smoke agora testa as chamadas diretas dos handlers e starters de torneio e Competitive Trial. Modo/hash são preservados, nenhum modo paralelo começa, o popup não abre e nenhum caminho de recorde é atribuído.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/casual-free-entrypoint-transition-matrix-v1.md`; checkpoint 0170.
- Próxima ação: compilar via GitHub Actions e depois continuar a aceitação Casual/Free; equilíbrio global e GATE-08 seguem pendentes.

## Retomada — build Actions 0171

- A matriz de entradas Casual/Free está compilada e smoke-testada em Actions run `47577989981`. Artefato verificado: 101589872 bytes, SHA-256 `78fc4d0e3b200c2ce05cb8fee228b920e587f308337f84a36c6542d1bc12f566`; cópia canônica local em `build/anima-wilds-linux-debug.x86_64`.
- Próxima ação: continuar os critérios restantes de Casual/Free e seção 14. Gates e Goal permanecem abertos.

## Retomada — unidade 0172

- Setters internos para equipe, FFA, sobrevivência, chefe, treinamento e AI-only bloqueiam chamadas diretas durante Casual/Free. A matriz testada preserva modo, flags, tamanho e hash.
- Smoke focal e `make test` integral passaram. Evidência `.agent/evidence/casual-free-alternative-mode-starter-guards-v1.md`; checkpoint 0172.
- Próxima ação: Actions e depois continuar os critérios de Casual/Free e seção 14; GATE-08 e Goal seguem ativos.

## Retomada — build Actions 0173

- Guards dos setters alternativos Casual/Free compilados no run `47578799196`; exportação e smokes empacotados passaram. Build verificada: 101590624 bytes, SHA-256 `2ac3fa0d7ee3ab579a3f11ecc3e9b7086f490fe67300279f784fc3c615daa3c3`.
- Próxima ação: avançar a aceitação Casual/Free e seção 14; GATE-08 e Goal continuam ativos.

## Retomada — unidade 0174

- Arena Free exige concessão de uso único do aviso confirmado. Início direto ou handler chamado sem prompt não entra; cancelamento limpa a concessão. Smoke focal e `make test` integral passaram.
- Evidência `.agent/evidence/free-arena-confirmation-entry-guard-v1.md`; checkpoint 0174. Próxima ação: build Actions e continuação da matriz. GATE-08/Goal continuam abertos.

## Retomada — build Actions 0175

- Confirmação Free compilada no run `47579533450`; exportação e smokes empacotados passaram. Build canônica verificada: 101591408 bytes, SHA-256 `16d79863206f5b414075640df03ee33ac68effaafaf569669d8f3f0dc7273dd4`.
- Próxima ação: continuar a aceitação Casual/Free e seção 14; GATE-08 e Goal continuam ativos.

## Retomada — unidade 0176

- O controle visível de regraset fica habilitado em Casual/Free, permitindo saída para Exhibition sem ajuste programático. Smoke e `make test` integral passaram.
- Evidência `.agent/evidence/casual-free-exhibition-ui-exit-v1.md`; checkpoint 0176. Próxima ação: build Actions e continuação da matriz; Goal/GATE-08 seguem abertos.

## Retomada — build Actions 0177

- Saída Exhibition via seletor Casual/Free compilada no run `47580267244`; export e smokes empacotados passaram. Artefato verificado: 101591408 bytes, SHA-256 `2cd8c4847e4fb1f6e96342b80c59ac517a7d9623af04cec349ea955dc74bd891`.
- Próxima ação: continuar aceitação Casual/Free e seção 14; GATE-08 e Goal permanecem ativos.

## 2026-12-05 — Persistência de vitórias Casual

- Resultado Casual engajado agora está explicitamente coberto: histórico e vitória incrementam, o prêmio padrão é 125 XP e a reentrada mantém o nível salvo. Smoke focal e suíte integral passaram.
- Evidência `.agent/evidence/casual-match-reward-persistence-v1.md`; checkpoint 0178. A política online, análise global de balanceamento e GATE-08 continuam pendentes.

## 2026-12-05 — Distribuição da verificação de recompensa Casual

- GitHub Actions run `47581282535` passou para `938b0ea`; artifact Linux/X11 baixado e SHA-256 validado. Executável canônico local: 101592000 bytes, hash `0f4a7b25514a09cbb69111425ed176ba2bfb815bd1b606f2f1d323d0e25f2fa7`.
- Evidência `.agent/evidence/github-actions-build-0178.md`; GATE-08 e Goal continuam abertos.

## 2026-12-05 — Controles de combate em Casual/Free

- Casos de movimento mapeado e ataque leve foram verificados em Casual e Free pelo pipeline normal de entrada/simulação. Smoke focal e suíte integral passaram.
- Evidência `.agent/evidence/casual-free-player-input-routing-v1.md`; build Actions desta revisão pendente. Tarefas-pai e GATE-08 seguem ativos.

## 2026-12-05 — Build da entrada Casual/Free

- O caso de controles Casual/Free está compilado em Actions run `47582456560`; artefato baixado e SHA-256 verificado. Executável local canônico: 101593056 bytes, hash `43393319d6d45ebb9d6ba7ee078c17865dcdc294d280a470b7420b5ba7b54355`.
- Evidência `.agent/evidence/github-actions-build-0180.md`; GATE-08 e tarefas-pai seguem ativos.

## 2026-12-06 — Plano amostral causal v5 em execução

- Corrigido o plano do laboratório: a matriz anterior repetia só seis pares fixos, confundindo as taxas. O novo sampler cobre 4.356 células classe×elemento entre lutadores, 2.145 pares de fusões de classe e 2.145 pares de fusões elementais em 232 seeds.
- Dois lotes smoke passaram: 864/864, zero timeouts; teste unitário valida cobertura modular, orientações, Wilson e retomada do agregado. As 144 combinações individuais classe×elemento são cobertas pelo plano completo; a contagem planejada varia 177–242, indicada como limitação analítica.
- Coleta v5 de pelo menos 100k partidas ativa no manifesto `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json`. Ainda sem relatório final ou ajuste de balanceamento; GATE-07 continua aberto.

## 2026-12-06 — Build Actions do sampler v5

- Run `47585556118` (commit `db5f113c788693e3fad5b3696a7f98942eaf7b8b`) exportou e smoke-testou o binário empacotado; checksum e upload passaram.
- Executável canônico: 101593712 bytes, SHA-256 `eb77741404253fd9748ba23b3cd0b540b5ff314573d08f5b260e66262872c7ae`; `build/` tem apenas binário, checksum e manifesto.
- Evidência `.agent/evidence/github-actions-build-0182.md`, checkpoint 0183. Coleta v5 e GATE-07 seguem abertos.

## 2026-12-06 — Rotas da seção 34 verificadas

- `main_menu_smoke` passou na suíte integral e percorreu Continue/Novo Mundo, arenas, RPG, minigames, coleção, Combat Lab, multiplayer, Community Servers, configurações, créditos, apoio e saída; confirmou criação/substituição protegida por confirmação.
- Build empacotada Actions `47585556118` passou na mesma revisão. Fechada somente a unidade `phase1.main_menu_full_access`; interfaces detalhadas e gates gerais permanecem abertos.

## 2026-12-06 — Android Actions / release em andamento

- Preparada exportação Android arm64 por GitHub Actions, com template fixado em Godot 4.6.1, SDK 35, assinatura debug efêmera e validação de package ID/APK. Artefato temporário do Actions retido por 7 dias.
- Próxima etapa: executar Action, corrigir qualquer falha e criar pre-release `v0.1.0-alpha.1` com o APK validado. A build não representa uma release final 1.0.
- Benchmark v5 de combate segue rodando em paralelo, agora com mais de 30k partidas persistidas, sem timeout.

### Correção Android após primeira tentativa

O run Actions `47589062558` passou na build Linux, mas reprovou a exportação Android: o Godot não encontrou a senha do keystore porque o workflow escrevia `GODOT_ANDROID_KEYSTORE_DEBUG_PASS`. Corrigido para o nome exigido `GODOT_ANDROID_KEYSTORE_DEBUG_PASSWORD`; nova execução pendente. Nenhum APK foi publicado nessa tentativa.

### Android — habilitada textura mobile

A segunda tentativa (`47589258485`) avançou além do keystore, mas o Godot recusou o preset porque o projeto não importava ETC2/ASTC. Confirmado no código de exportação do Godot 4.6.1; ativada a opção de importação de textura Android. Nova execução pendente.

### Android — ícone definido

A terceira tentativa completou exportação e assinatura, mas a validação estrita detectou ícone ausente. Associada a arte original Ember Fox ao ícone de aplicativo; repetir o workflow para completar package/assinatura/checksum.

## 2026-12-06 — Android alpha publicada

- Actions run `47590418923` aprovou build/smoke Linux, export Android arm64 e publicação de `v0.1.0-alpha.1`; release inclui APK, checksum e manifesto. APK baixado do release passou checksum e integridade ZIP; a Action verificou package ID e assinatura.
- É um APK de teste debug com chave efêmera, sem validação em dispositivo/Play Store. Evidência `.agent/evidence/android-release-v0.1.0-alpha.1.md`, checkpoint 0189.
- Unidade Android concluída; coleta de combate v5 prossegue.

## 2026-12-06 — Android passa a ser a prioridade exclusiva

O proprietário direcionou todo o trabalho futuro exclusivamente ao Android e pediu que estes requisitos sejam prioridades explícitas do Goal: landscape, menus adaptados e legíveis em telas pequenas, direcional virtual no canto inferior direito, comandos no esquerdo e vibração tátil breve/sutil compatível com o dispositivo. O Goal nativo e `.agent/OPERATING_ADDENDUM.md` foram atualizados. O projeto já tem setting landscape, mas os demais critérios móveis ainda precisam ser implementados. Evidência de direção: checkpoint 0190.

A coleta de combate não Android foi pausada por orientação do proprietário em 56.160 partidas/130 seeds contíguos; seu manifesto permanece disponível para retomada. Próxima unidade: `android.landscape_small_screen_ui_v1`.

## 2026-12-06 — Android landscape e controles táteis publicados

- Implementados layout landscape responsivo em 800×360, controles virtuais à direita/esquerda, multitouch/diagonal e pulso háptico curto em dispositivos Android compatíveis. Smokes focados e `make test` passaram.
- Actions run `47595248898` publicou `v0.1.0-alpha.2` após validar import, APK arm64, package ID, ZIP e assinatura. Checksum `035e93d2e9e1710d1c82cc1d85ce73fb7c397077bc2b5d9daf7174ba671c08e6`; não houve teste físico em aparelho.
- Foco permanece Android-only; próxima tarefa: ampliar auditoria de menus, configurações, seleção, pausa e navegação tátil em telas pequenas. Benchmark de combate segue pausado em 56.160 partidas.

## 2026-12-06 — Cobertura de telas móveis e alpha3

- Corrigidos o fechamento tátil do painel de som, alvos de remapeamento e posicionamento responsivo do painel de controles da arena. Smoke de menus/modais/seleção/arena e safe areas passou em viewports landscape 800×360 e 720×320; controles Android e vibração continuam passando.
- Actions run `47597984198` publicou `v0.1.0-alpha.3`; APK arm64 57.820.158 bytes, SHA-256 `7299b8c0be0500126db2cc6523090fb917f3c0d43a1bdeea159c09ce8cd63ae5`. Verificação pós-download de checksum/ZIP passou. Sem teste físico de notch/haptics.
- Nenhum menu de pausa existe no app hoje. Próxima unidade Android: pause/retorno touch-first, sem pausar a simulação do overlay.

## 2026-12-06 — Navegação de pausa Android (em validação de distribuição)

- Botão de pausa e painel touch-first agora funcionam no overlay mesmo com árvore pausada; Retomar mantém cena/partida, Som abre o mixer sem despausar e voltar ao menu despausa com segurança. KEY_ESCAPE (mapeamento do Back Android) controla pausar/retomar; multiplayer remoto `Network*` não é congelado por pausa local.
- Smokes locais Godot 4.6.1 passaram em arena, exploração, minigame e alvos safe-area 800×360/720×320; progressão do perfil não muda ao pausar. Actions export e release Android alpha4 aguardam commit.
- Prioridade visual adicional registrada: a especificação já exige arte 2D premium e sistema híbrido com spritesheets; a observação de quadros insuficientemente distintos e texturas pobres exige auditoria/implementação, não foi tratada como concluída pela arte de entrada. Próxima tarefa após alpha4: `.agent/tasks.json` / `android.creature_sprite_frame_art_v1`.

- Actions `47599463778`/`47599611134` validaram e publicaram Android alpha4; checksum e conteúdo ZIP do APK baixado passaram. Próxima prioridade Android passa a ser a qualidade de quadros/texturas de criaturas, tarefa `android.creature_sprite_frame_art_v1`. Goal Anima Wilds 1.0 segue ativo.

## 2026-12-06 — Sprite de corrida quadro a quadro (em progresso)

- Um ciclo Ember Fox de quatro poses genuinamente diferentes foi criado e ativado durante MOVE/RUN. A revisão em viewport 800×360 mostra silhuetas distintas em tamanho de celular. Testes confirmam quadro por estado temporal, idle restore, espécies com ataques existentes e hash de simulação imutável. Testes da arena, menus Android, controles virtuais, pausa e áudio passaram.
- A correção agora cobre somente a vertical slice de movimento Ember Fox; demais espécies, modos de exploração/minigames e estados da especificação ainda precisam de produção/revisão. O pre-release alpha5 será compilado no Actions após commit.

## 2026-12-06 — Ember Fox quadro a quadro e Android alpha5

- O ciclo de corrida Ember Fox de quatro poses foi integrado no runtime. Actions `47601199952` e `47601325165` passaram; release Android `v0.1.0-alpha.5` publicado. APK arm64 baixado, checksum SHA-256 `5e55cf12754505a9fa52c223fd26d97853c3490ca5c346dc02e1a2dab056c70d` e integridade ZIP verificados.
- Fechada a vertical slice de animação por quadros: somente Ember Fox em MOVE/RUN. Outros estados/espécies e texturas procedurais pobres continuam pendentes. Próxima tarefa: `android.creature_sprite_frame_roster_v1`; Goal Android-only segue ativo.
- Goal atualizado para explicitar paisagem, controles táteis e as prioridades visuais: quadros de sprites distintos e texturas legíveis durante o gameplay.

## 2026-12-06 — Locomoção quadro a quadro nas quatro espécies

- A arena seleciona agora ciclos transparentes de quatro poses distintas para Ember Fox, Moss Badger, River Otter e Amber Beetle. `MOVE` percorre um ciclo a 0,12 s por quadro e `RUN` a 0,085 s; a seleção restaura a folha de idle ao parar. Referências e hashes estão em `assets/art/animation-provenance.json`.
- `arena_attack_visual_smoke` e `arena_smoke` passaram em Godot 4.6.1. A suíte verifica as quatro poses de cada animal em ambos os estados, transparência, idle restore e hash determinístico imutável. Capturas de runtime a 800×360 e contato de sprites foram revisados.
- A fonte dos quatro strips pesa 5.331.883 bytes e corresponde a 25.160.448 bytes RGBA sem compressão. APK alpha6 publicado; tamanho e delta registrados em `.agent/checkpoints/0198-android-alpha6-release.md`.
- A seção 12 ainda tem lacunas em ações aéreas, defesa, esquiva, estados de recuperação, vitória/derrota, canalização, transformação, evolução, interação, outras telas e famílias. O objetivo visual não está concluído.


## 2026-12-06 — Android alpha6 publicado

- Actions push `47604907678` passou smokes Android em 1m07; build/release `47605041678` publicou `v0.1.0-alpha.6`. A tentativa `47603714783` ficou parada na etapa combinada; checks foram separados e limitados a 120s e a execução seguinte passou.
- APK arm64 baixado e verificado; SHA-256 `e5bdd93459a0a2f72f8a59ab0808aefe7eed6071f9ad5b43a87bdb704b6f00ea`, tamanho 61.737.515 bytes (+2.868.157 em relação à alpha5). A Action confirmou pacote/assinatura e o ZIP/manifesto foram verificados após download.
- Cobertura de corrida MOVE/RUN das quatro espécies fechada como unidade; próxima tarefa de quadros é `android.creature_animation_action_states_v1`. Goal permanece ativo e Android-only; sem teste em aparelho físico.


## 2026-12-06 — Ciclos idle desenhados no runtime Android

Auditoria do runtime encontrou os quatro quadros nos strips, mas a animação mantinha sempre o frame 0 ao repousar. A apresentação agora percorre os quatro desenhos anatômicos de Ember Fox, Moss Badger, River Otter e Amber Beetle. As quatro folhas de captura 800×360 mostram as poses reais e a verificação de hash confirma que o relógio visual não altera a simulação. `tools/validate_assets.py` validou os 44 strips e proveniência. Lacunas de estados, texturas procedurais e validação física Android seguem abertas; alpha12 está pendente no Actions.


## 2026-12-06 — Quadros de ataques pesados no Android

Quatro strips dedicados adicionam desenhos anatômicos de wind-up, lançamento, impacto e recuperação para raposa, texugo, lontra e besouro. A sequência agora usa os mesmos estágios temporais do combate para jogador e rival. `arena_attack_visual_smoke` passou incluindo hashes de simulação; contato de 48 estados e capturas 800×360 foram revisados. O material adiciona ~24 MiB de texturas RGBA na memória importada estimada; validar aparelho físico continua pendente. Próximo build/release Actions: alpha13.


## 2026-12-06 — Quadros reais de aterrissagem por espécie

- A aterrissagem passou de uma pose fixa para quatro quadros ilustrados por espécie-base, selecionados durante os 120 ms do estado LAND.
- O smoke verifica transparência, diversidade de pixels, troca dos quatro quadros e hash de simulação preservado; validador e contato de 52 combinações/13 estados passaram. Dezesseis capturas de runtime 800×360 foram revisadas.
- Evidência e lacunas restantes: `.agent/evidence/android-landing-animation-alpha14.md`. Texturas procedurais, cobertura fora da arena/roster-base e validação física Android seguem abertas; compilar/publicar alpha14 em Actions.


## 2026-12-06 — Android alpha14 publicado

`v0.1.0-alpha.14` publicado: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.14. Actions push `47621245336`, release `47621436570` e publish job `145993616705` passaram. APK arm64 baixado, SHA-256/ZIP verificados; mantido localmente em `build/`. Quadros de aterrissagem de quatro espécies revisados em capturas 800×360. Evidência: `.agent/evidence/android-release-v0.1.0-alpha.14.md`. Goal visual continua aberto para texturas, telas/famílias adicionais e teste físico Android.


## 2026-12-06 — Cenário texturizado de arena (alpha15 em validação)

A arena trocou o fundo de polígonos/linhas planas por arte original em pixel art Rootstone. O fundo final é RGB 640×360 e 128 cores; estimativa de textura bruta 0,66 MiB. HUD, sprites, chão e efeitos foram revisados na captura OpenGL real 800×360. Processador/proveniência/validator e smokes focalizados passaram. Evidência: `.agent/evidence/android-arena-texture-alpha15.md`. Corrigi também as capturas LAND alpha14 para dimensões reais 800×360. Actions e APK alpha15 pendentes; auditoria visual continua para outros modos, famílias e texturas.


## 2026-12-06 — Android alpha15 publicado

`v0.1.0-alpha.15` publicado: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.15. Actions push `47623194780`, release `47623343627` e publish job `145999570401` passaram. APK arm64 baixado, SHA-256/ZIP conferidos e mantido em `build/`. A arena ganhou cenário texturizado; captura 800×360 revisada. Evidência `.agent/evidence/android-arena-texture-alpha15.md` e release `.agent/evidence/android-release-v0.1.0-alpha.15.md`. O Goal segue ativo para texturas/telas/famílias adicionais e validação em aparelho real.

## 2026-12-06 — Exploração com quadros de corrida (alpha16 em validação)

- Idle/corrida em strips desenhados foi integrado à exploração para as quatro espécies-base; o smoke seleciona e restaura os quatro quadros reais de cada uma.
- Capturas OpenGL 800×360 por quadro foram revisadas. As poses variam; a figura ocupa poucos pixels na cena completa, então a percepção em tela pequena ainda precisa melhorar.
- Estados de ação restantes, formas evoluídas, minigames, famílias adicionais, texturas de outros modos e validação física Android seguem pendentes. O Goal visual continua aberto.


## 2026-12-06 — Android alpha16 publicado

`v0.1.0-alpha.16` foi publicado pelo GitHub Actions após smokes Android e export arm64. APK baixado: 94.622.672 bytes, SHA-256 `addc322f8ccf355c83163385fb1ab3ce78b752dcf60e2017544eeb9807bc2b03`; checksum e ZIP passaram. APK permanece em `build/`. Evidência: `.agent/evidence/android-release-v0.1.0-alpha.16.md`. O Goal segue ativo para melhorar leitura dos sprites em tela, integrar estados/famílias/modos restantes, auditar texturas e testar em Android físico.


## 2026-12-06 — Visual da corrida do Bosque (alpha17 em validação)

- Corrida agora anima idle/corrida por quadros reais para as quatro espécies-base; rival e jogador ficam separados na largada.
- Fundo processual de linhas/retângulos foi substituído por arte texturizada original e validada: 640×360 RGB, 128 cores, aproximadamente 0,66 MiB em memória bruta.
- Smoke, validator e capturas 800×360 revisadas passaram. Variação existe nos strips, mas as figuras ainda são pequenas no frame completo.
- Ações e estados restantes, formas evoluídas, outros modos, texturas adicionais e aparelho físico seguem pendentes.

## 2026-12-06 — Android alpha17 publicado

`v0.1.0-alpha.17` publicado por GitHub Actions (`47627440420`); export arm64 e publicação passaram. APK baixado, SHA-256 `10dc04a6a57a17df3ba270986704592b1b817507cd7cd9fb232a720a71bac8e7` e integridade ZIP verificados. Evidência: `.agent/evidence/android-release-v0.1.0-alpha.17.md`. O goal continua ativo para cumprir a matriz visual completa de `PROJECT_SPEC.md`.


## 2026-12-06 — Corrida Aquática texturizada (alpha18 em validação)

- Fundo aquático de gradientes/linhas foi substituído por arte original de caverna submersa com cáusticas, rochas, areia e flora texturizadas. Saída RGB 640×360/192 cores: 285 KB comprimidos, aproximadamente 0,66 MiB brutos; origem/processador/hashes validados.
- Smokes de textura e fluxo de corrida, import Godot 4.6.1 e asset validator passam. Captura runtime OpenGL 800×360 revisada; jogadores e HUD continuam legíveis.
- As animações de nado ainda usam oscilação de posição; estados/espécies restantes, outros minigames e Android físico continuam pendentes. Actions e APK alpha18 aguardam. Evidência: `.agent/evidence/android-aquatic-race-texture-alpha18.md`.

## 2026-12-06 — Ciclos de nado por espécie (alpha19 em Actions)

Quatro strips de quatro poses específicas foram integrados ao jogador e ao rival da Corrida Aquática, com alternância em fase oposta e escala ajustada para leitura em landscape 800×360. Raposa, lontra e besouro têm mudanças bem visíveis de membros/cauda; os quadros do texugo continuam mais sutis e estão registrados como lacuna. Capturas completas e limites: `.agent/evidence/android-aquatic-swim-animation-alpha19.md`. Os smokes locais e Actions passaram; `v0.1.0-alpha.19` foi publicado e o APK baixado passou checksum/ZIP. Detalhes em `.agent/evidence/android-release-v0.1.0-alpha.19.md`. A auditoria visual global e Goal permanecem ativos.

## 2026-12-06 — Contraste do nado do texugo (alpha20 em preparação)

O ciclo anterior era genuinamente quadro a quadro, mas a mudança das patas do texugo era pouco legível no viewport completo. Criei uma folha v2 com remadas e extensão de patas mais diferentes, preservei v1 como histórico e troquei apenas o runtime do texugo. As quatro capturas foram revisadas; gameplay smoke, isolamento de simulação e validação de assets passam. Evidência `.agent/evidence/android-moss-badger-swim-frames-alpha20.md`. Próximo: Actions/export e release alpha20.

Alpha20 publicada pelo GitHub Actions: `v0.1.0-alpha.20`; APK baixado, SHA-256 e ZIP verificados. Evidência do release: `.agent/evidence/android-release-v0.1.0-alpha.20.md`. O Goal visual global continua aberto.

## 2026-12-06 — Ciclos de voo e céu texturizado Android (alpha21)

A auditoria do circuito aéreo encontrou sprites estáticos com oscilação de posição e um céu de gradiente/geometria. Agora as quatro espécies-base usam ciclos próprios de quatro poses, e o fundo é uma paisagem ilustrada de vale a 640×360. A captura 800×360 levou ao aumento e separação horizontal dos corredores; anéis, nuvens de percurso e HUD permanecem visíveis. O smoke compara os quatro quadros reais por espécie e confirma que a seleção visual não muda tempo/distância; o gameplay smoke mantém verificações de curso, energia, colisão, pontuação, recompensa e replay. Proveniência, importação, fundo e capturas estão documentados em `.agent/evidence/android-aerial-flight-animation-alpha21.md`. `v0.1.0-alpha.21` foi publicado e o APK baixado passou checksum/ZIP; a CI validou package/signature e confirmou os novos recursos no pacote sem folhas brutas. Registro `.agent/evidence/android-release-v0.1.0-alpha.21.md`. A auditoria global §12 continua ativa.


## 2026-12-06 — Android alpha22 em andamento

A trilha de obstáculos agora reproduz sete estados com quadros próprios para cada uma das quatro espécies-base. Fundo e quatro obstáculos ilustrados substituem o cenário plano, rival/faixas ficam mais legíveis e HUD cresceu para 12–14 px na viewport Android 640×360. Capturas OpenGL reais e lacunas da §12 estão em `.agent/evidence/android-obstacle-course-animation-alpha22.md`; smoke, validador de arte/proveniência e captura passam. Próximo: commit/push, Actions, Release APK `v0.1.0-alpha.22`, validar pacote e checksum. O goal amplo continua aberto.


## 2026-12-06 — Android alpha22 publicada

`v0.1.0-alpha.22` está publicada via Actions: `.agent/evidence/android-release-v0.1.0-alpha.22.md`. Os jobs de push (`47638562334`) e export/publicação (`47638714330`) passaram; APK arm64 98.085.380 bytes, checksum SHA-256 conferido, ZIP íntegro, package ID e assinatura validados no Actions. Quatro sprites e o fundo estão no APK; folhas brutas foram excluídas. `build/` guarda apenas APK/checksum/manifesto mais recentes. Continue a auditoria visual Android §12; Goal permanece aberto.

## 2026-12-06 — Corrida das evoluções alpha23 em preparação

Cindercrest e Bramblefort agora têm quatro quadros próprios de corrida integrados à arena; `arena_attack_visual_smoke` e `tools/validate_assets.py` passam, sem mudança dos hashes de simulação. A captura em runtime 640×360 não foi validada por falha do ambiente gráfico (backend dummy / X11 `BadShmSeg`); isso fica explicitado em `.agent/evidence/android-evolved-run-frames-alpha23.md`. Próximo: build Android Actions e novo Release alpha23, validar APK/assinatura/checksum/ZIP, limpar caches e seguir a auditoria §12. Formas evoluídas em outras ações, outras espécies/estados, leitura visual runtime e validação em handset seguem pendentes.

## Android alpha23 publicada

`v0.1.0-alpha.23` foi compilada e publicada pelo GitHub Actions; APK arm64 baixado e validado (SHA/ZIP/assinatura/package), com strips Cindercrest/Bramblefort incluídos e folhas brutas excluídas. Evidência `.agent/evidence/android-release-v0.1.0-alpha.23.md`; próximo checkpoint `.agent/checkpoints/0230-android-alpha23-release.md`. Revisão runtime em tela pequena segue bloqueada pelo ambiente gráfico, e o gate visual completo §12 continua aberto.

## Android alpha24 — ataques básicos evoluídos

Capturas runtime 640×360 revisadas para quatro quadros de mordida Cindercrest e quatro quadros de investida Bramblefort; smoke e validador de assets/proveniência passam, com hash de simulação inalterado. Evidência `.agent/evidence/android-evolved-basic-attacks-alpha24.md`. Publicação Android alpha24 pelo Actions e validação do APK estão pendentes. Este slice não fecha a prioridade visual §12.

## Android alpha24 publicada

`v0.1.0-alpha.24` publicada após os dois workflows Actions aprovados. APK arm64: 101.916.787 bytes, SHA `203cf050dc5c61efe6242eb5e40c9e537596147891f6c0b0e83aa5e7c7fba228`; checksum/ZIP baixados e pacote/assinatura CI confirmados. Evidência `.agent/evidence/android-release-v0.1.0-alpha.24.md`; gate visual global §12 segue aberto.

## Android alpha25 — ataques pesados evoluídos

Novas tiras de quatro poses para os ataques pesados de Cindercrest e Bramblefort estão integradas. Smoke, validador e capturas runtime Android 640×360 passam/revisadas. A publicação alpha25 pelo Actions e a validação do APK após download estão pendentes. Evidência `.agent/evidence/android-evolved-heavy-attacks-alpha25.md`; §12 permanece em andamento.

## Android alpha25 publicada

Release `v0.1.0-alpha.25` publicada e validada: APK arm64 104.039.272 bytes, SHA `9208f08e7aa084ec412e6c50f92a0335783324d7e94d3552f3d69777b185fe28`; SHA/ZIP baixados e package/signature Actions passaram. Evidência `.agent/evidence/android-release-v0.1.0-alpha.25.md`. Prioridade visual global §12 continua aberta.

## Android alpha26 — ataques especiais evoluídos

Cindercrest e Bramblefort receberam quatro quadros próprios para os ataques especiais. Smoke temporal/determinismo, validador de assets/proveniência e capturas runtime 640×360 passam. Registros: `.agent/evidence/android-evolved-special-attacks-alpha26.md` e `.agent/checkpoints/0233-android-evolved-special-attacks.md`. Publicação Actions e verificação do APK estão pendentes; a auditoria global da §12 continua aberta.

## Android alpha26 publicada

`v0.1.0-alpha.26` compilada e publicada pelo GitHub Actions (`47646347892`; export `146072085166`, publicação `146072608783`). APK arm64 106.313.321 bytes, SHA-256 `85799d23382126850b7553a4a19080f2d51ea33c98e7fe70c675314298c09a65`; checksum/ZIP e package/assinatura CI conferidos. Bundle inclui os dois strips especiais evoluídos e exclui folhas PNG fonte. `build/` guarda somente APK/checksum/manifesto. Evidência `.agent/evidence/android-release-v0.1.0-alpha.26.md`. A auditoria visual completa §12 permanece aberta.

## Android alpha27 — defesa e dano evoluídos

Cindercrest/Bramblefort receberam quadros próprios para guarda e reação a dano. O smoke temporal verifica os oito ciclos e a simulação determinística; o validador confirma 73 tiras/72 runtime e proveniência. Capturas runtime Mesa/OpenGL a 640×360 foram revisadas. Evidência `.agent/evidence/android-evolved-defense-hit-reaction-alpha27.md`, checkpoint `.agent/checkpoints/0234-android-evolved-defense-hit-reaction.md`. Build/Release Actions e APK estão pendentes; teste em handset e auditoria completa da §12 continuam abertos.

## Android alpha27 publicada

`v0.1.0-alpha.27` compilada e publicada pelo Actions (`47648515364`; export `146078984265`, publish `146079491211`). APK arm64 110.541.670 bytes, SHA-256 `39cd3b8e35acda75fb615ab9291df6cc56e07b5740fe6d685f53dc22aa0f33aa`; download, checksum/ZIP e package/assinatura CI confirmados. Bundle inclui as quatro strips evoluídas de defesa/dano e exclui folhas fonte. `build/` guarda só APK/checksum/manifesto. Evidência `.agent/evidence/android-release-v0.1.0-alpha.27.md`. A §12 continua aberta.

## Android alpha28 — queda, recuperação e resultado evoluídos

Cindercrest e Bramblefort receberam quadros realmente diferentes para knockdown/recuperação e resultado de partida. Smoke de seleção temporal e hashes de simulação e validador/proveniência passaram; são 77 strips/76 integradas. Quatro capturas runtime landscape 640×360 foram revisadas: `.agent/evidence/android-evolved-recovery-outcome-alpha28.md`. Salto/queda/aterrissagem evoluídos, demais espécies/formas/modos, texturas procedurais, validação física e revisão integral §12 permanecem abertos. Publicar alpha28 via Actions e verificar APK.

## Android alpha28 publicada

`v0.1.0-alpha.28` publicada via Actions `47650335373` (export `146084693130`, publish `146085336851`). APK arm64 de 113.963.163 bytes, SHA-256 `58624d9292a9bbe74c78478884dfb3f6fbc9f7d2a91f6a354ebd1d0b0e1d7135`; download, checksum, ZIP, package/signature da CI e inclusão das quatro tiras novas confirmados; folhas fonte ausentes do APK. `build/` mantém somente APK/SHA/manifesto. Release: `.agent/evidence/android-release-v0.1.0-alpha.28.md`. §12 segue aberta.


## Android alpha29 — salto/queda/aterrissagem evoluídos

Cindercrest e Bramblefort agora têm quadros próprios nos estados de salto, queda e aterrissagem; smoke confirma variação temporal e hashes da simulação preservados. Validator confirma 81 strips/80 runtime. Quatro capturas 640×360 foram revisadas, com a ressalva de que o HUD fica pequeno no contato e não houve aparelho físico: `.agent/evidence/android-evolved-airborne-landing-alpha29.md`. Publicação Actions pendente; demais espécies, formas, modos, texturas e auditoria global §12 seguem abertas.


## Android alpha29 publicada

`v0.1.0-alpha.29` foi compilada/publicada via Actions `47652320386` (export `146090977259`, publish `146091610300`). APK arm64: 118.138.242 bytes, SHA-256 `1f906ae55a1cbad17dcd0619181866882dff3f3a574526eac286ecf2fa7df5d9`; download, checksum, ZIP, package/assinatura passaram. Inclui as tiras de salto/queda/aterrissagem Cindercrest/Bramblefort e exclui folhas-fonte. Evidência `.agent/evidence/android-release-v0.1.0-alpha.29.md`. Próxima ação: continuar auditoria visual Android §12; Goal ativo.


## Android alpha30 em preparação — Tidecrest/Auricrystal evoluídos

Tidecrest e Auricrystal agora têm sprite evoluído e quatro quadros próprios de corrida; smoke verifica seleção dos quadros, restauração e determinismo, e validators de arte/conteúdo passam (83 strips, 82 runtime). Capturas runtime landscape 640×360 foram revisadas em `.agent/evidence/android-evolved-tidecrest-auricrystal-run-alpha30.md`. Actions/release pendentes; outras animações dessas formas, handset e auditoria global §12 continuam abertos.


## Android alpha30 publicada

`v0.1.0-alpha.30` compilada e publicada via Actions `47654308233` (export `146097144372`, publish `146097911675`). APK arm64 120.273.658 bytes; SHA-256 `96b09bd397a1c8d4a42d938b5cbb3ea73c6d274913ca9abeb3139c7cc3c85ab4`; download, checksum, ZIP, package e assinatura passaram. Inclui sprites evoluídos Tidecrest/Auricrystal e strips de corrida; folhas-fonte estão excluídas. Evidência `.agent/evidence/android-release-v0.1.0-alpha.30.md`. Próximo: continuar a auditoria visual Android §12.


## Android alpha31 em preparação — ataques evoluídos

Tidecrest e Auricrystal agora têm quadros próprios de ataque básico; smoke verifica frames/restauração e hash de simulação, validator aceita 85 strips/84 runtime, e conteúdo passa. Duas capturas runtime 640×360 revisadas: `.agent/evidence/android-evolved-tidecrest-auricrystal-basic-attacks-alpha31.md`. Actions/release pendentes; demais estados das formas, handset e auditoria §12 continuam abertos.


## Android alpha31 publicada — ataques básicos evoluídos

`v0.1.0-alpha.31` publicada e verificada via GitHub Actions run `47655599077` (export `146101323039`, publish `146102073683`). APK arm64 de 121.687.314 bytes; SHA-256 `ae2740df5371c6f1942974c935a9766950cc87da904f9169cc298d89608049be`; checksum, ZIP, package e assinatura aprovados. Inclui ataques básicos em quatro quadros para Tidecrest/Auricrystal evoluídos e exclui folhas fonte. Evidência `.agent/evidence/android-release-v0.1.0-alpha.31.md`. A auditoria visual global §12 segue aberta; sem teste físico.


## Android alpha32 em preparação — ataques pesados evoluídos

Tidecrest/Auricrystal agora têm quatro poses próprias para ataque pesado. Smoke verifica fases e hashes distintos, arte restaurada e determinismo; validators/importação passam com 87 tiras (86 integradas). Capturas OpenGL runtime landscape 640×360 revisadas: `.agent/evidence/android-evolved-heavy-attacks-tidecrest-auricrystal-alpha32.md`. Actions/APK pendentes; demais estados e gate global §12 continuam abertos.


## Android alpha32 publicada — ataques pesados evoluídos

`v0.1.0-alpha.32` compilada/publicada pelo Actions `47657366317` (export `146106803626`, publish `146107460553`). APK arm64 123.236.138 bytes; SHA-256 `3a2e4c329aff41cc1b7448bb02af2ad4e9e290f397a345eca77f476c78842bc4`; checksum, ZIP, package e assinatura passam. Capturas runtime 640×360 e evidência `.agent/evidence/android-evolved-heavy-attacks-tidecrest-auricrystal-alpha32.md`. Gate §12 segue aberto.


## Android alpha33 em preparação — ataques especiais evoluídos

Tidecrest/Auricrystal agora têm especiais de quatro quadros com anéis d’água e pulso de cristal. Smoke verifica seleção/restauração/determinismo; importação e validators passam com 89 strips (88 integradas). Capturas runtime landscape 640×360 revisadas: `.agent/evidence/android-evolved-special-attacks-tidecrest-auricrystal-alpha33.md`. Actions/APK pendentes; cobertura global §12 continua aberta.


## Android alpha33 publicada — especiais evoluídos

`v0.1.0-alpha.33` compilada/publicada via Actions `47658853650` (export `146111513838`, publish `146112293792`). APK arm64 125.313.354 bytes, SHA-256 `0eeb2a55d4edae3f03d72825d39dd2ef46469ffa649684d398ce27aede173f06`; checksum, ZIP, package e assinatura passam. Evidência `.agent/evidence/android-release-v0.1.0-alpha.33.md`. `PROJECT_SPEC.md` §12 permanece aberto.

## Android alpha34 — defesa evoluída em progresso

Tidecrest e Auricrystal agora usam guardas de quatro quadros com escudo aquático/cauda e barreira cristalina/casco. Smoke temporal e hash determinístico, importação Godot e `validate_assets.py` (91 strips, 90 integradas) passaram. Actions compilou e publicou `v0.1.0-alpha.34` (run `47660624433`, APK SHA-256 `84ae3f0874686c761af799a25f099a3b8af59151dd03fc71fa69d6d3187bd94a`). Capturas de quatro estados em viewport landscape 640×360 foram revisadas: as formas e partículas de defesa são distinguíveis; a auditoria também registra falta de teste em aparelho físico e cobertura restante de §12. Goal permanece ativo. Evidência: `.agent/evidence/android-evolved-guard-frames-tidecrest-auricrystal-alpha34.md`.

## Android alpha35 — reações de dano Tidecrest/Auricrystal

As duas formas evoluídas agora têm hit reactions com quatro quadros desenhados, de variação anatômica específica. Smoke confirmou seleção temporal e hashes de simulação inalterados; Godot import, `validate_assets.py` (93 strips/92 runtime), `validate_content.py` e o workflow Android passaram. As capturas OpenGL em paisagem 640×360 por quadro foram revisadas: `.agent/evidence/android-tidecrest-hit-reaction-640x360.png` e `.agent/evidence/android-auricrystal-hit-reaction-640x360.png`. A captura mostra ausência de corte e também indica que HUD/menus ainda ficam pequenos em telefone; revisão em aparelho físico pendente. `v0.1.0-alpha.35` publicada e verificada — detalhes em `.agent/evidence/android-release-v0.1.0-alpha.35.md`. Goal segue aberto para demais espécies, estados, modos e texturas procedurais da §12.

## Android alpha36 — recuperação evoluída

Tidecrest/Auricrystal evoluídos agora têm quatro quadros próprios para derrubada e recuperação, com poses anatômicas distintas. Smoke de seleção/restauração/determinismo, importação, validadores (95 tiras/94 integradas) e Actions Android passaram. Capturas runtime 640×360 revisadas: `.agent/evidence/android-tidecrest-knockdown-recovery-640x360.png` e `.agent/evidence/android-auricrystal-knockdown-recovery-640x360.png`. As poses são distinguíveis e não cortadas; o texto de energia cruza parte do personagem caído e os rótulos ficam pequenos. `v0.1.0-alpha.36` publicada e checksum/ZIP conferidos; `.agent/evidence/android-release-v0.1.0-alpha.36.md`. Goal §12 permanece ativo; teste físico e cobertura restante continuam pendentes.


## Android alpha37 — resultado evoluído e HUD em queda

Tidecrest e Auricrystal agora têm quadros específicos de resultado; os quatro evoluídos exibem ciclos de knockdown/recovery e outcome revisados em capturas 640×360. O HUD inferior some durante as poses baixas/derrota e retorna no estado ativo, resolvendo a sobreposição observada na alpha36. Smoke de resultado, HUD e determinismo, `validate_assets.py` (97 tiras/96 integradas), `validate_content.py` e Actions Android passaram. Release `v0.1.0-alpha.37` publicada via Actions `47669410301`, APK SHA-256 `31f750cf85ba5a1598bd8c4eb6290996fe86787b32eab81edc27d0d4051730cc`, checksum/ZIP conferidos. Capturas OpenGL reais revisadas; menu e texto de navegação ainda pequenos, sem teste em aparelho físico. Auditoria prioritária §12 permanece aberta para outras espécies/estados/modos e texturas procedurais. Evidências: `.agent/evidence/android-evolved-outcomes-tidecrest-auricrystal-alpha37.md` e `.agent/checkpoints/0244-android-evolved-outcome-hud.md`.

## Android alpha38 — voo e aterrissagem de Tidecrest/Auricrystal

As formas evoluídas Tidecrest e Auricrystal receberam tiras de quatro quadros próprios para voo (salto/queda) e aterrissagem; smoke confirma variação temporal, seleção, tiras transparentes 543×724 e hashes de simulação preservados. `validate_assets.py` passou (101 tiras/100 integradas), `validate_content.py` passou, e importação limpa Godot 4.7.2 terminou. Capturas runtime 640×360 revisadas para as quatro formas; evidência `.agent/evidence/android-evolved-airborne-landing-tidecrest-auricrystal-alpha38.md`. Build e Release Android via Actions pendentes. HUD/menu ainda pequenos em escala de telefone; handset, cobertura das demais espécies/estados e qualidade de textura procedural permanecem lacunas da auditoria prioritária.

## Android alpha38 publicada

`v0.1.0-alpha.38` compilada e publicada pelo Actions `47674439738` (export `146160844872`, publish `146161634191`). APK arm64 de 135.855.542 bytes, SHA-256 `32a043ba0f7954990ab1586d0a089fa5789c731a050ef81880cf94733882d5a9`; checksum publicado confere e o ZIP interno passou. `build/` contém APK/checksum/manifesto. Evidência `.agent/evidence/android-release-v0.1.0-alpha.38.md`. Goal permanece ativo para a auditoria completa de `PROJECT_SPEC.md`; handset, legibilidade final e arte/estados restantes ainda pendentes.

## 2026-12-06 — Idle por quadros nas formas evoluídas

- Corrigi a volta a imagem estática em repouso para as quatro evoluções com tiras próprias de quatro quadros. Seleção runtime, retorno de estados, hash determinístico, validação dos assets/conteúdo e quatro capturas 640×360 foram revisados. Evidência `.agent/evidence/android-evolved-idle-frames-alpha39.md`; checkpoint 0246. As variações de Cindercrest/Auricrystal são mais suaves, e a inspeção global de `PROJECT_SPEC.md` §12, menus pequenos e aparelho físico continuam pendentes.

- Actions run `47677897771` compilou e publicou o APK Android em `v0.1.0-alpha.39`; SHA-256 e ZIP conferidos. Evidência `.agent/evidence/android-release-v0.1.0-alpha.39.md`.


## Android alpha40 — esquiva evoluída

- Corrigida lacuna direta da matriz artística: as quatro formas evoluídas tinham somente esquiva genérica das formas base. Ciclos próprios de quatro quadros foram integrados e revisados no runtime em 640×360.
- `arena_attack_visual_smoke`, `validate_assets.py` (109/108), `validate_content.py` e `git diff --check` passaram; hashes de combate mantidos. Relatório `.agent/evidence/android-evolved-dodge-frames-alpha40.md`, checkpoint 0247.
- Actions run `47680741874` compilou e publicou `v0.1.0-alpha.40`; APK 142.653.214 bytes, SHA-256 `650eda39cfcb92ee3f890cb7293aac03b2c8a88bdfbccff050c065e1521bb3d0`, checksum e ZIP conferidos. A auditoria global §12, revisão em aparelho e menus de tela pequena continuam pendentes.

## Android alpha41 — transformação evolutiva

- Corrigida a troca instantânea de textura: forma de origem, quatro quadros progressivos específicos à espécie e sequência reversa na destransformação.
- Smoke cobre quatro espécies, quadros únicos, runtime, reversão e hash determinístico. Proveniência e validação de conteúdo/assets passam. Capturas OpenGL 640×360 em `.agent/evidence/android-evolution-transitions-alpha41.md`.
- Bramblefort ainda precisa de mais contraste entre fases; Tidecrest/Auricrystal variam de escala. Menus pequenos e teste em handset continuam pendentes. Goal Android/§12 aberto.
- Actions `47684715447` publicou `v0.1.0-alpha.41`; export `146193561774` e release `146194427330` passaram. APK arm64 146.021.664 bytes, SHA-256 `761f972c0cd43cc4b1a7ddd9c6f864a390e0a46f817e396391dde8e4814e5b47`; checksum e ZIP passaram. Evidência `.agent/evidence/android-release-v0.1.0-alpha.41.md`.


## 2026-12-06 — Revisão alpha42 das transições evolutivas

- Gerei e revisei novas poses para Bramblefort, Tidecrest e Auricrystal, além de reprocessar Cindercrest com a limpeza e normalização de escala atualizadas. Bramblefort mostra fases intermediárias mais distintas; Tidecrest e Auricrystal mantêm o núcleo corporal em escala consistente entre os quadros.
- Integração das quatro tiras v2, teste de escala central no smoke e registros de proveniência foram concluídos. Quatro capturas OpenGL/Mesa em 640×360 foram revisadas; Actions `47688924749` publicou `v0.1.0-alpha.42`, com APK/checksum/ZIP/package/assinatura verificados.
- Esta evidência cobre somente as transições de evolução na arena. A matriz global `PROJECT_SPEC.md` §12, legibilidade de menus/HUD em telas pequenas e validação em aparelho físico continuam abertas.

- `v0.1.0-alpha.42` publicada por Actions `47688924749`; export `146206706540`, release `146207572578`. APK arm64 de 149.172.628 bytes, SHA-256 `088377fa66b6f86c96ee3afe9b5a9ef78e5443770fb6511dc33c8a6da610ee29`; checksum, ZIP, package e assinatura validados. Evidência `.agent/evidence/android-release-v0.1.0-alpha.42.md`.
- Próxima unidade: seguir a matriz Android `PROJECT_SPEC.md` §12 pela lacuna visual de maior impacto; telas pequenas e aparelho físico continuam pendentes. Goal permanece ativo.

## 2026-12-06 — Android phone HUD alpha43 candidate

Ajustei a faixa superior da arena para telefone: sete controles agora têm 44 px de altura e fonte 12; o status desce para ficar separado da linha de toque. Controles de ajuda, energia e loadout tiveram texto ampliado. A smoke `android_mobile_screen_coverage_smoke.gd` exige esses alvos e fontes em 800×360 e 720×320, além de conferir colisões/clipping já existentes.

A validação por GitHub Actions e a publicação alpha43 ainda estão pendentes. A captura gráfica local não pôde ser produzida: o Godot em modo headless usa renderizador dummy e não oferece a textura da janela; a sessão de desktop compartilhada não forneceu acesso funcional à janela do checkout. Não registro revisão visual desta alteração nem teste em aparelho físico. Manter legibilidade visual e validação física entre as lacunas abertas.

## Android alpha43 publicada — HUD de telefone

`v0.1.0-alpha.43` foi publicada por Actions `47691116239` (export `146213576112`, release `146214525528`). Os controles da arena agora medem 44 px e usam fonte 12; as smokes de 800×360/720×320 e toda a matriz Actions passaram. APK arm64 com 149,172,628 bytes; SHA-256 `b5ec5a69c2fbc33b871cf3a62392a13862e0df364f73eacb03e0d9b21fe0b306`; checksum/ZIP, package ID e assinatura verificados. Evidência `.agent/evidence/android-release-v0.1.0-alpha.43.md`.

Esta entrega cobre somente a faixa HUD da arena; não há nova captura gráfica nem verificação em aparelho físico para alpha43. Legibilidade do restante dos menus, validação em handset e a matriz de espécies/estados/modos/texturas da seção 12 permanecem abertas.

## 2026-12-06 — Correção da orientação Android alpha44 candidata

A auditoria da configuração identificou que `project.godot` usava `window/handheld/orientation=1`; o valor da enumeração do Godot é `SCREEN_PORTRAIT`. Os testes anteriores ajustavam viewports para dimensões horizontais e não conferiam nem a configuração exportada nem o manifesto do APK, por isso não detectavam o erro. A configuração agora usa `0` (`SCREEN_LANDSCAPE`).

Adicionei uma asserção da orientação ao smoke de cobertura móvel e um gate de export que lê `AndroidManifest.xml` do APK com `aapt` e rejeita manifesto sem orientação landscape explícita. Validação Actions e release alpha44 ainda pendentes; manter goal ativo até a Action comprovar a orientação compilada. A verificação física em dispositivo continua aberta.

## Android alpha44 publicada — orientação paisagem corrigida

A auditoria descobriu que `window/handheld/orientation=1` significa retrato no Godot; corrigi para `0` (`SCREEN_LANDSCAPE`). Actions `47692224568` passou no smoke do setting e no gate do `AndroidManifest.xml` compilado (`PASS: exported APK manifest forces Android landscape orientation`), além dos smokes, proveniência, export arm64, package e assinatura. Release [v0.1.0-alpha.44](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.44), APK 149.172.628 bytes, SHA-256 `f29740ef67066b12c0b22d9ac1349ad73f130b5cec5d24ab1b18070e23029815`; checksum e ZIP verificados após download. Evidência `.agent/evidence/android-landscape-orientation-alpha44.md`.

Não houve teste em aparelho físico; a auditoria da seção 12, legibilidade dos menus e validação handset continuam abertas.
## 2026-12-06 — Moss Badger swim art alpha45 candidate

Revisão da lacuna de nado: os quadros do texugo mudavam pouco a silhueta das patas. Integrei uma nova tira transparente 4×1 com alcance, compressão do remo, chute traseiro e recuperação, registrando geração e hash na proveniência. O runtime escolhe v3; a validação de assets e o smoke de nado em Godot 4.6.1 passaram sem alterar a simulação. A captura de runtime em tela não pôde ser feita pelo renderizador dummy local. Actions Android/export, manifesto landscape e release alpha45 ainda são necessários. Evidência: `.agent/evidence/android-moss-badger-swim-frames-alpha45.md`.

## Android alpha45 publicada — nado do Moss Badger

Actions `47694051630` validou o commit; Actions `47694384252` exportou e publicou [v0.1.0-alpha.45](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.45). O APK Android arm64 tem 149.865.106 bytes, SHA-256 `32ea994a7474a8745bb4855e97b4217cb6baae03bfab75e1e5697e9a7f02a6a1`; checksum e ZIP passaram. Log de export confirmou manifesto `landscape`; smokes, assets, pacote e assinatura passaram. Só o APK mais recente permanece local. Captura gráfica de runtime e teste físico continuam pendentes; auditoria §12 continua aberta. Evidências: `.agent/evidence/android-moss-badger-swim-frames-alpha45.md` e `.agent/evidence/android-release-v0.1.0-alpha.45.md`.

## 2026-12-06 — Capturas de runtime alpha45

Com o desktop gráfico disponível, gerei e revisei capturas OpenGL/Mesa das quatro espécies da Corrida Aquática a viewport 800×360 (quatro quadros por folha). Moss Badger v3 exibe mudanças de alcance, compressão e chute das patas; rivais permanecem em faixa separada. Godot 4.7.2 foi usado somente para revisão gráfica; Actions/Godot 4.6.1 continua sendo a validação de release e passou. As capturas mostraram uma lacuna restante: criaturas pequenas e texto do HUD miúdo nesta corrida em landscape telefone. PNGs e detalhes em `.agent/evidence/android-moss-badger-swim-frames-alpha45.md`.

## Android aquatic HUD small-screen follow-up

Expanded the aquatic race HUD to the landscape viewport, increased text to 15/13 px, and enabled wrapping. The focused phone smoke passes locally on Godot 4.7.2 at 800×360 and 720×320 for intro, race, and results states. The official Godot 4.6.1 Actions build and compiled APK landscape gate are pending. Evidence: `.agent/evidence/android-moss-badger-swim-frames-alpha45.md`.

## Android alpha46 publicada — HUD da corrida aquática

Actions `47697416961` validou o commit e Actions `47697715606` compilou/publicou [v0.1.0-alpha.46](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.46). Smoke do HUD, smokes Android e gate do `AndroidManifest` landscape passaram; APK baixado e checksum/ZIP conferidos. SHA-256 `d9cb4d9325f357b85464eb7f7c5c94bc11e59a791f838729354001eba25bb41b`, 149.869.391 bytes. `build/` contém só APK/checksum/manifest alpha46. A meta segue aberta: sem teste físico Android, nadadores ainda pequenos e auditoria §12 incompleta. Evidência `.agent/evidence/android-release-v0.1.0-alpha.46.md`.

## Android aquatic swimmers — alpha47 candidate

As capturas de alpha45 mostravam nadadores pequenos em 800×360. Aumentei em 30% somente a escala visual dos quatro sprites aquáticos; quadro, faixas, simulação e HUD permanecem independentes. Capturei/revisei novas folhas de runtime para as quatro espécies em Godot 4.7.2/Mesa, com separação das faixas e sem sobreposição ao HUD. Smoke/Actions e release alpha47 pendentes. Evidência `.agent/evidence/android-aquatic-phone-swimmer-scale-alpha47.md`.

## Android alpha47 publicada — nadadores maiores

Aumentei em 30% a escala visual dos nadadores aquáticos. Actions `47698961138` e `47699274662` passaram nos smokes, exportaram o APK arm64 e verificaram `landscape` no manifesto; o release [v0.1.0-alpha.47](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.47) foi publicado. APK baixado, checksum e ZIP verificados; SHA-256 `cd8b79a03ccb2d2ccdda1dc2bc29414d2b0fc54fa716350fbc703d4282b53ae5`. As quatro capturas OpenGL/Mesa em 800×360 foram revisadas. A auditoria visual §12 e o teste em aparelho físico continuam abertos. Evidência `.agent/evidence/android-aquatic-phone-swimmer-scale-alpha47.md`.


## Android alpha48 — orientação paisagem confirmada no APK

A regressão de orientação foi fechada para a alpha48. GitHub Actions `47703773678` passou a smoke de menu Android em paisagem a 800×360 e inspecionou o `AndroidManifest.xml` exportado: `PASS: exported APK manifest forces Android landscape orientation`. A manifestação do build registra `orientation=landscape` após esse gate. A release `v0.1.0-alpha.48` foi publicada; APK arm64 de 152.725.556 bytes, SHA-256 `b3850763bd74c215506264d7092b67e66cac641397285741d8414262fd77976b`; checksum e integridade ZIP conferidos. Evidência: `.agent/evidence/android-release-v0.1.0-alpha.48.md` e checkpoint 0253.

As quatro formas evoluídas agora selecionam quadros de nocaute próprios; smoke, determinismo e proveniência passaram em Actions. A revisão de captura runtime 640×360 não foi concluída, portanto essa tarefa continua aberta para inspeção em escala de telefone. Não houve teste em handset físico. A auditoria completa de `PROJECT_SPEC.md` §12 continua como tarefa prioritária e mantém o goal ativo.


## Android alpha49 — HUD livre para poses baixas

A revisão runtime da alpha48 produziu quatro folhas 2×2, cada uma com quatro quadros em viewport paisagem 640×360, usando Godot 4.7.2/Mesa. A sequência das quatro formas evoluídas está integrada e é selecionada sem alterar determinismo. A inspeção encontrou a linha de classe/elemento passando sobre o sprite durante queda, recuperação e derrota. Corrigi isso na alpha49: o rótulo inferior se oculta nesses estados, reaparece durante a luta e permanece no topo em equipes densas. O smoke local e os smokes Actions passaram.

`v0.1.0-alpha.49` foi publicada por Actions `47706866780` (export `146263293651`, publicação `146264155993`). APK arm64 de 152.725.556 bytes, SHA-256 `3e989488fb24313a559f29240a7f567bf47a792c29d53575b4cf30ea75eb67be`; checksum e ZIP conferidos, manifesto compilado confirmou landscape. Evidência `.agent/evidence/android-arena-loadout-hud-alpha49.md` e `.agent/evidence/android-release-v0.1.0-alpha.49.md`.

As poses finais de Bramblefort, Tidecrest e Auricrystal ainda se parecem demais entre si. As imagens alpha48 foram revisadas na sessão gráfica temporária, mas não ficaram no checkout porque o desktop tem filesystem separado. Não há captura pós-fix nem teste físico em handset. A auditoria abrangente de espécies, estados, modos e texturas procedurais da seção 12 segue aberta.


## Android alpha50 — correção explícita de paisagem e nocaute evoluído

A solicitação sobre versões em retrato levou a uma revisão do caminho completo: `project.godot` já estava em `SCREEN_LANDSCAPE`, mas o preset Android deixava orientação sem opção explícita. O preset agora fixa `screen/orientation=0`; o smoke em 800×360/720×320 confere projeto e preset, e Actions continua inspecionando o manifesto binário do APK antes de publicar. As quatro formas evoluídas receberam novo nocaute com quatro poses de colapso/repouso substancialmente distintas e proveniência atualizada. `arena-recovery-visual-smoke` e o smoke Android de tela pequena passaram localmente com Godot 4.6.1; `validate_assets.py` passou com 126 tiras/117 integradas. Capturas runtime OpenGL revisadas em 640×360; Actions 47709719948 passou os smokes e o manifesto compilado; release Actions 47710014544 publicou alpha50. APK baixado, SHA e ZIP conferidos. Evidências `.agent/evidence/android-evolved-knockout-frames-alpha50.md` e `.agent/evidence/android-landscape-preset-alpha50.md`. Os PNGs de captura foram revisados no clone desktop temporário, mas não transferidos para o repositório; handset e auditoria global §12 continuam pendentes.


## Android alpha53 - low-profile evolved forms at phone scale

Exploration now renders evolved Tidecrest and Auricrystal at 1.3x visual scale to improve recognition in the 800x360 Android landscape viewport. The adjustment is sprite-only; simulation, hitboxes, progression, movement and landscape export settings are unchanged. Godot 4.7.2/Mesa captures of idle and run for both forms were visually reviewed; anatomy-specific poses remain distinct and do not overlap the HUD. Physical handset review and the full PROJECT_SPEC.md section 12 audit remain open.

Godot exploration smoke passed exact scale and idle/run frame assertions. Actions run 47721669012 passed the evidence commit; release run 47722035056 exported and published [v0.1.0-alpha.53](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.53). The compiled APK manifest gate confirmed landscape. Downloaded arm64 APK: 155,794,504 bytes; SHA-256 e376b5fae2b41ee65c52b3e8afa87f593e8fcf3ba2f1898216646d3ea65e302b. Published checksum matched and unzip integrity passed. Evidence: .agent/evidence/android-evolved-phone-scale-alpha53.md and checkpoint 0257.


## Android alpha54 — HUD e orientação paisagem verificada

A alpha54 ampliou o painel de exploração e reorganizou as instruções em quatro linhas para leitura em telefone. A captura runtime 800×360 foi revisada: texto e status são legíveis, o Ember Fox permanece visível abaixo do painel e o botão AUDIO fica separado no canto superior direito. O smoke de exploração passou. Actions `47723231598` passou a exportação Android e o gate que inspeciona `AndroidManifest.xml`; Actions `47723717880` publicou [v0.1.0-alpha.54](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.54), jobs `146317041262`/`146318067846`. APK arm64 de 155.794.504 bytes: SHA-256 `61525ff98224eaf1088f16814a881c92d7fa310d42fc665915ac90d3038c72ef`; checksum e ZIP passaram. O manifesto de build e o `AndroidManifest.xml` compilado confirmam `landscape`. O setting Godot e o preset Android continuam explicitamente em paisagem. Evidência `.agent/evidence/android-exploration-hud-alpha54.md`; checkpoint 0258.

A verificação física em handset e a auditoria completa da seção 12 continuam abertas.

## Android alpha55 — textura do campo Mossball

A auditoria visual encontrou o campo de futebol Mossball quase plano, apesar de haver um recurso de fundo declarado. Adicionei uma textura original de prado arborizado, com capim, trevos, folhas e bordas vegetadas; origem, prompt, processador e hashes estão registrados. A captura runtime em 800×360 foi revisada e mostra campo, atletas, marcações e HUD. Actions 47726855250 passou; release 47727223966 publicou [alpha55](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.55). APK Android arm64 baixado: SHA-256 `974050bc2d5ebfec6843a032bdc520b8d1104a5c20ac40b87aca35c9c8dc75a8`, ZIP íntegro, manifesto compilado com `orientation=landscape`. Evidência `.agent/evidence/android-mossball-pitch-alpha55.md`, checkpoint 0259. O goal segue ativo: faltam a auditoria completa de §12 e validação em aparelho físico.

## Android alpha56 — nado da Ember Fox

A captura em 800×360 mostrava um ciclo aquático que visualmente se repetia em duas poses. Atualizei a tira para quatro movimentos distintos: deslize, alcance/impulso, braçada forte e recuperação. Fonte, prompt, processador e hashes estão registrados; o smoke existente garante quadros únicos e isolamento da simulação. Validação Actions `47730775010` passou; release `47731114194` publicou [alpha56](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.56). O APK baixado passou checksum e integridade ZIP; o manifesto compilado declara paisagem. Captura runtime revisada em `.agent/evidence/android-ember-fox-swim-frames-alpha56.md`, checkpoint 0260. O goal segue ativo para a auditoria visual global e a validação em aparelho.

## Android alpha57 — ciclo aquático do Amber Beetle

A captura alpha47 mostrava o ciclo do Amber Beetle quase como duas poses. A nova sequência redesenha as seis patas em quatro fases legíveis: deslize, alcance/impulso traseiro, remada forte e recuperação. A carapaça permanece consistente. Proveniência, processador reproduzível, smoke e captura runtime 800×360 estão registrados. Actions validation `47733938088` passou; release `47734350462` publicou [v0.1.0-alpha.57](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.57). APK baixado, checksum SHA-256 `c1e4ac7b424989535f8b7fec3f325187312bebebb0c90382208f8be50c614ddd` e ZIP passaram; manifesto confirma `orientation=landscape`. Evidência `.agent/evidence/android-amber-beetle-swim-frames-alpha57.md`, checkpoint 0261. Auditoria global §12 e verificação em handset permanecem abertas.

## Android alpha58 — orientação travada também no runtime

Para atender ao relato de retrato apesar da configuração de exportação paisagem, `GameState._ready()` agora solicita `SCREEN_LANDSCAPE` no Android antes de abrir o menu. O smoke móvel confere esse caminho junto com o setting do projeto e o preset. Actions validation `47736427061` e release `47736834818` passaram; o export job `146358732925` confirmou `PASS: exported APK manifest forces Android landscape orientation` e o publish job `146359804527` publicou [v0.1.0-alpha.58](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.58). APK baixado: 157.421.850 bytes, SHA-256 `cb3344036245e2f12bdd1fe26183ca3af39b843b171d5f62f0655856ad4520e5`; checksum e ZIP passaram. `build/` mantém apenas esse APK, checksum e manifesto. A chamada de runtime foi validada por smoke e código; sem handset conectado, comportamento físico continua pendente. Evidência `.agent/evidence/android-landscape-startup-alpha58.md`, checkpoint 0262. A auditoria §12 continua aberta.

## Android alpha59 — orientação reforçada ao retornar ao jogo

A orientação de paisagem já estava definida no projeto, no preset e no manifesto compilado alpha58; o autoload também solicitava a orientação no início. Alpha59 reaplica esse pedido quando o Android retoma o app. Smoke móvel Godot 4.6.1 passou em 800×360/720×320; `exploration_smoke` e validação de provenance também passaram. Actions validation `47739940407` e release `47740330036` passaram; o export job `146369811855` confirmou orientação paisagem no manifesto, e o publish job `146370907086` publicou [alpha59](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.59). APK baixado, checksum `de0b42363b4f623cf56f0d5764d7b61c92cf2f0b3135712bfc41e0a152aa4ce0` e ZIP passaram. Evidência `.agent/evidence/android-landscape-resume-alpha59.md`, checkpoint 0263. Sem handset conectado, validação física permanece aberta; continue a auditoria da seção 12.

## Android alpha60 — animação do comerciante Moss Badger

Na exploração, o comerciante agora seleciona os quatro quadros de corrida específicos para a espécie ao vagar e os quatro quadros de repouso durante a loja; ele para de andar durante a conversa. A escala subiu de 0,14 para 0,20 para ficar legível em tela pequena, sem alterar movimento ou hitboxes. `exploration_smoke` e `validate_assets.py` passaram; capturas runtime OpenGL/Mesa 800×360 dos dois estados foram revisadas. Actions validation `47742535732` passou. Release `47742893975` publicou [v0.1.0-alpha.60](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.60); export job `146377968294` confirmou o manifesto Android em paisagem, publish job `146378918016` passou. APK baixado, SHA-256 `71ca27929ca63c9b872c084b734b309336dea1a5f0fba6734272f0fb23ae5620` conferiu e ZIP passou. Evidência `.agent/evidence/android-exploration-npc-animation-alpha60.md`, checkpoint 0264. Auditoria §12 e validação física permanecem abertas.


## Android alpha61 — paisagem reforçada e nado do River Otter

O relato sobre orientação levou ao reforço do enum Godot `SCREEN_SENSOR_LANDSCAPE`, que Godot 4.6.1 exporta como Android `userLandscape` (`0xb`): horizontal, respeitando a preferência de rotação. O gate Actions confere a orientação no manifesto compilado. River Otter ganhou quatro fases de nado específicas e integradas para player/rival; smoke exige quatro desenhos únicos e diferença de silhueta adjacente de pelo menos 2,5%. Import, smokes, validator de assets e captura runtime OpenGL/Mesa 800×360 passaram. Actions validação `47746496101` passou; release run `47746945541` publicou [v0.1.0-alpha.61](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.61). APK Android arm64 de 158.028.525 bytes: SHA-256 `806b28bdae90dab142095102d684f0174e3b922f5808ec812d31da569a02746d`, checksum/ZIP passaram; build/ contém apenas APK/checksum/manifest atuais. Evidência `.agent/evidence/android-landscape-river-otter-swim-alpha61.md` e checkpoint 0265. Handset físico e auditoria global §12 continuam pendentes.

## Android alpha62 — fixar a orientação horizontal

O usuário reportou que os APKs recentes ainda abriam em retrato. A diferença entre alpha50 e alpha61 identificou a regressão: alpha61 usou enum de paisagem com sensor e exportou `userLandscape`, condicionado à preferência de rotação. Projeto, preset e runtime agora usam `SCREEN_LANDSCAPE`; o gate de export exige `landscape` fixo no manifesto. A auditoria em 800×360 também revelou dois controles do topo da Arena sobrepostos; seus espaçamentos foram corrigidos. Godot local 4.7.2 passou nos smokes de menu compacto, cobertura móvel, controles táteis e pausa/retorno. Actions validação `47749531252` e release `47749879558` passaram; export `146400027344` verificou `landscape` no manifesto do APK e publish `146401031812` lançou [alpha62](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.62). APK baixado (158.028.525 bytes) SHA-256 `910a072ea84c933fff053e682488b48f8791c5cb7db4532c574da254115c7ac7`; checksum e ZIP passaram. Evidência `.agent/evidence/android-landscape-fixed-alpha62.md`, checkpoint 0266. O goal continua ativo; §12 e teste em handset seguem pendentes.

## Android alpha62 — capturas runtime de nocaute evoluído

Resolvi a lacuna de evidência herdada do alpha50. Godot 4.6.1/Mesa/Xvfb capturou as quatro evoluções reais no runtime, com quatro quadros de 800×360 para cada forma. Actions `47751116150` verificou os quadros v2 corretos e estado determinístico, capturou e anexou os PNGs; revisei as folhas em contexto de arena e HUD. Juba/cauda e membros de Cindercrest, manto de Bramblefort, patas membranosas/cauda de Tidecrest e casco/pernas de Auricrystal mostram estágios legíveis de colapso. `validate_assets.py` passou com 129 tiras, 120 integradas. Capturas e proveniência `.agent/evidence/android-evolved-knockout-frames-alpha62.md`, checkpoint 0267. Continuar a cobertura global de espécie/form/estado/modo da §12 e a validação física Android.

## Android alpha62 — corrida das espécies base revisada

Moss Badger, River Otter e Amber Beetle já usavam as tiras de corrida, mas a proveniência não registrava `runtime_integrated` nem revisão em captura. As quatro espécies foram capturadas e revisadas no runtime a 800×360 por quadro; mapeamento e seleções são verificados pelos smokes existentes. Actions `47752200450` passou captura Godot 4.6.1, smokes Android, proveniência, export e gate de manifesto paisagem. `validate_assets.py` passou com 129 tiras; PNGs e proveniência atualizada estão em `.agent/evidence/android-species-run-cycles-alpha62.md`. A matriz §12 completa e validação em handset permanecem abertas.
