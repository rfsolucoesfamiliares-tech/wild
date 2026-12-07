# Retomada — Goal único Anima Wilds 1.0

## Unidade concluída — Android paisagem e ciclo aquático do River Otter, alpha61

- O proprietário relatou que as versões recentes iniciam em retrato apesar do manifesto Actions anterior estar em landscape. Reforcei projeto/preset para `SCREEN_SENSOR_LANDSCAPE`, reassert no início, retomada e foco da janela; smoke Android verifica as três camadas. O Godot 4.6.1 traduz esse enum para `userLandscape` (Android enum 11/`0xb`), valor que o gate Actions deve exigir do manifesto compilado.
- River Otter recebeu strip de nado v2 com quatro poses distintas; jogador e rival já usam o strip. O teste verifica quatro hashes únicos, mudança de pelo menos 2,5% da silhueta entre quadros adjacentes e isolamento da simulação.
- Godot 4.6.1, smoke Android 800×360/720×320, smoke de nado, assets, captura runtime e manifesto compilado passaram. Release [v0.1.0-alpha.61](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.61): Actions validação `47746496101`, publicação `47746945541`; APK de 158.028.525 bytes, SHA-256 `806b28bdae90dab142095102d684f0174e3b922f5808ec812d31da569a02746d`, checksum/ZIP verificados. Ver `.agent/checkpoints/0265-android-landscape-sensor-alpha61.md` e `.agent/evidence/android-landscape-river-otter-swim-alpha61.md`.
- Próxima ação: continuar a auditoria global da seção 12 em Android, atacando a maior lacuna de quadros/arte e mantendo os gates de exportação e release. O telefone físico ainda precisa ser verificado quando disponível.
- O goal permanece ativo: validar o restante de `PROJECT_SPEC.md`, completar a auditoria visual da seção 12, e validar em aparelho Android físico ainda está pendente.

## Estado geral

Goal nativo `01a23e5c-67fe-7a61-b23f-4db0c543bf17` continua ativo. `PROJECT_SPEC.md` segue como fonte canônica; nenhuma aprovação de gate global foi inferida a partir desta unidade.


## Retomada atual — checkpoint 0247 / Android alpha40 publicada

- Quatro formas evoluídas receberam esquiva com quatro quadros anatômicos selecionáveis. Smoke, validadores e quatro capturas OpenGL 640×360 revisados passaram; evidência `.agent/evidence/android-evolved-dodge-frames-alpha40.md`.
- `v0.1.0-alpha.40` publicada pelo Actions run 47680741874; APK SHA-256 `650eda39cfcb92ee3f890cb7293aac03b2c8a88bdfbccff050c065e1521bb3d0`, checksum e ZIP verificados. A auditoria visual de `PROJECT_SPEC.md` §12 permanece ativa; também faltam validação física Android e menus pequenos. Próximo: identificar e implementar a próxima lacuna prioritária.

## Retomada atual — checkpoint 0246 / Android alpha39 publicada

- Cindercrest, Bramblefort, Tidecrest e Auricrystal evoluídos têm agora quatro poses Idle selecionáveis, integradas no combate com hash de simulação inalterado.
- Capturas OpenGL 640×360 revisadas; smoke de animação, importação Godot, `validate_assets.py` (105/104) e `validate_content.py` passaram. Relatório `.agent/evidence/android-evolved-idle-frames-alpha39.md`.
- `v0.1.0-alpha.39` foi publicada pelo Actions run 47677897771; APK 139.588.197 bytes, SHA-256 `5f72ad784f37f1345a822d870f9f21ec05c30a8310fd7628a386c47312cac7ae`, checksum e ZIP conferidos. Evidência `.agent/evidence/android-release-v0.1.0-alpha.39.md`. Próximo passo: manter a auditoria visual global aberta. As variações Idle da raposa e do besouro são mais sutis; faltam revisão em aparelho, menus pequenos e demais lacunas de `PROJECT_SPEC.md` §12.

## Retomada atual — checkpoint 0245 / Android alpha38 publicada

- Tidecrest/Auricrystal evoluídos têm tiras próprias de quatro quadros de voo/aterrissagem. Smoke de seleção, quadros realmente distintos e hashes de simulação; import Godot, `validate_assets.py` (101/100 strips/runtime) e `validate_content.py` passaram.
- Capturas runtime OpenGL landscape 640×360 das quatro formas foram revisadas em `.agent/evidence/android-evolved-airborne-landing-tidecrest-auricrystal-alpha38.md`. HUD/menu ainda pequenos em escala de telefone; nenhum handset físico foi testado.
- `v0.1.0-alpha.38` publicada pelo Actions `47674439738`; APK arm64 135.855.542 bytes e SHA-256 conferidos, ZIP íntegro. `.agent/evidence/android-release-v0.1.0-alpha.38.md`. Cache `.godot` removido e `build/` contém só APK/checksum/manifesto.
- Próximo: seguir prioridade máxima de frames realmente variados e texturas específicas/rich, realizar próxima fatia de maior impacto e revisar a 640×360. O goal permanece ativo: espécies/estados/modos, texturas procedurais ricas, legibilidade e testes em aparelho ainda não cobrem totalmente PROJECT_SPEC.md.

## Retomada atual — checkpoint 0242 / Android alpha35

- Tidecrest/Auricrystal evoluídos receberam hit reaction em quatro quadros cada, com pose/anatomia específica. Smoke de seleção e determinismo, Godot import, validadores de assets/conteúdo e Actions Android passaram.
- `v0.1.0-alpha.35` foi publicada em https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.35. Actions `47664828820` (export `146130311108`, publish `146131002053`); APK arm64 de 129.520.990 bytes, SHA-256 `9feb3f4278d8b79b3ed98d438aabec3d06cd6740b46cbbff977267b2b632e3ad`. `.agent/evidence/android-release-v0.1.0-alpha.35.md`.
- Capturas Android landscape por quadro revisadas: `.agent/evidence/android-tidecrest-hit-reaction-640x360.png`, `.agent/evidence/android-auricrystal-hit-reaction-640x360.png`. As poses variam e não há recorte; HUD/menu está pequeno em 640×360 e teste em aparelho físico segue pendente.
- Continuar goal ativo: auditar e corrigir lacunas §12 para todas as espécies/formas/estados/modos e texturas procedurais; priorizar quadros desenhados com variedade substancial e revisar legibilidade em celular.

## Retomada atual — checkpoint 0241 / Android alpha34

- Tidecrest/Auricrystal têm defesa de quatro poses: escudo de água com cauda/patas e barreira cristalina com seis patas/casco; smoke de quadros distintos, seleção temporal e determinismo, validadores e Actions passaram.
- `v0.1.0-alpha.34` publicada: Actions `47660624433` (export `146117099641`, publish `146117758290`); APK arm64 127.333.190 bytes, SHA-256 `84ae3f0874686c761af799a25f099a3b8af59151dd03fc71fa69d6d3187bd94a`. Evidência `.agent/evidence/android-evolved-guard-frames-tidecrest-auricrystal-alpha34.md`.
- Capturas revisadas: `.agent/evidence/android-tidecrest-guard-640x360.png` e `.agent/evidence/android-auricrystal-guard-640x360.png`. As quatro poses de cada strip são legíveis e distintas no viewport; falta teste em aparelho Android físico. Goal segue aberto para completar a auditoria §12, texturas e estados das demais espécies.

## Retomada atual — checkpoint 0240 / Android alpha33

- Tidecrest/Auricrystal ganharam ataques especiais evoluídos com quatro quadros anatômicos; smoke, validators e capturas runtime 640×360 passam. Evidência `.agent/evidence/android-evolved-special-attacks-tidecrest-auricrystal-alpha33.md`.
- `v0.1.0-alpha.33` publicada e verificada: Actions `47658853650`, export `146111513838`, publish `146112293792`; APK 125.313.354 bytes, SHA-256 `0eeb2a55d4edae3f03d72825d39dd2ef46469ffa649684d398ce27aede173f06`. Evidência `.agent/evidence/android-release-v0.1.0-alpha.33.md`; `build/` mantém apenas APK/checksum/manifesto.
- Goal ativo; guarda, dano e demais estados evoluídos, outras espécies/modos/texturas e handset seguem pendentes.

## Retomada atual — checkpoint 0237 / Android alpha30

- Tidecrest e Auricrystal receberam textura de evolução e quatro frames próprios de corrida; smoke de MOVE/RUN/determinismo e validators passam; captura OpenGL 640×360 revisada. Evidência `.agent/evidence/android-evolved-tidecrest-auricrystal-run-alpha30.md`.
- Release Android `v0.1.0-alpha.30` publicada e verificada: `.agent/evidence/android-release-v0.1.0-alpha.30.md`. Continuar §12 cobrindo outros estados/espécies e texturas; manter `build/` com apenas APK/checksum/manifesto.
- Outras ações/estados das duas formas, cobertura visual restante e aparelho Android físico continuam pendentes.

## Retomada atual — checkpoint 0236 / Android alpha29

- Salto/queda/aterrissagem específicos de Cindercrest e Bramblefort concluídos e revisados; evidence `.agent/evidence/android-evolved-airborne-landing-alpha29.md`. Importação, smoke focado, validator (81 strips/80 runtime) e diff check passam.
- Próximo: enviar ao `main`, compilar/publicar APK `v0.1.0-alpha.29` pelo GitHub Actions, conferir APK baixado e atualizar os três artefatos correntes; continuar §12 visual.
- Limites: HUD é pequeno no contato composto 640×360; nenhuma validação em aparelho físico. Outras espécies/formas/estados/modos/texturas e cobertura integral da §12 continuam abertas.

# Retomada — Goal único Anima Wilds 1.0

## Estado

- Goal nativo `01a23e5c-67fe-7a61-b23f-4db0c543bf17` está ativo por solicitação do proprietário; Anima Wilds 1.0 permanece o objetivo completo e incompleto. A build de depuração anterior é apenas um marco testável, não a conclusão do Goal.
- A configuração do Codex Cloud e o workflow GitHub Actions estão publicados; a execução Actions `47558923128` passou e produziu um artefato por 30 dias. O runtime está conectado.
- O repositório `rfsolucoesfamiliares-tech/wild` está configurado em `.agent/checkpoints/0152-github-repository-migration.md`. O proprietário autorizou enviar o próximo commit compilável ao `main` e publicar o build pela Actions; o primeiro run no repositório migrado já passou.
- Escopo integral e requisitos: `PROJECT_SPEC.md` (SHA-256 `a8b8f1972bd850f7b267b602f464a83dbe839c297c5f7f75d656b440d59b0420`). Não declarar gates globais sem evidência.
- Tarefa ativa: `arena.multifighter_modes`; checkpoint recente: `.agent/checkpoints/0165-actions-build-local-duel-guard.md`. O benchmark AI-only v4 completou 100.224 partidas em 232 seeds, zero timeouts; análise e reprodução do seed final são registradas em `.agent/reports/ai-combat-benchmark-100k-v4.md`. Segue necessária investigação causal de classe/elemento/estilo e assimetria de equipes; GATE-07 e GATE-08 permanecem abertos. A especificação integral não foi reduzida.
- GATE-14: `VERIFIED` (12/12), relatório `.agent/reports/gate-14-minigames-acceptance-v1.md`; snapshot `.agent/evidence/gate-progress-audit-v14.md`. Esse estado aprova somente o catálogo funcional dos minigames. Outros 15 gates seguem em progresso e 5 não iniciados; Goal ativo.

## Unidade 0110 — temporização de ataque nos registros de equipe

- Elapsed/duration dos ataques primários e startup/active azul foram migrados para cada registro; aliases seguem compatíveis, hash inclui os valores. `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram. Falta migrar flags, combo e defesa; sem aprovação de GATE-08. Evidência `.agent/evidence/primary-attack-timing-team-state-v1.md`.

## Unidade 0109 — cooldown de ataque nos registros de equipe

- Cooldown primário usa o campo `attack_cooldown` por combatente; aliases de compatibilidade continuam sincronizados e o hash por equipe cobre o valor. `team_arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram. Fases de ataque e os demais estados por lado continuam por migrar. Evidência `.agent/evidence/primary-attack-cooldown-team-state-v1.md`; sem aprovação de GATE-08.

## Unidade 0108 — energia primária nos registros de equipe

- Energia de cada primário está no registro do lutador; os aliases antigos ficam sincronizados e o hash por equipe inclui a reserva. `team_arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram. A suíte integral não foi executada porque processos Godot de RPG balance e network client permanecem ativos. Evidência `.agent/evidence/primary-energy-team-state-v1.md`; GATE-08 aberto.

## Unidade 0107 — HP primário nos registros de equipe

- Registros de combatente agora são a fonte de verdade para HP primário; aliases de compatibilidade leem/escrevem o registro. `team_arena_smoke`, `ai_only_smoke` e `arena_smoke` passaram. Ainda faltam outros estados de combate e a matriz completa. Evidência `.agent/evidence/primary-health-team-state-v1.md`; sem aprovação de GATE-08.

## Unidade 0106 — resolução simultânea de especiais AI-only

- Em AI-only, os dois relógios de especiais avançam antes de resolver. Se ambos cruzam impacto no mesmo tick, os dois ataques conectam sem interrupção mútua. `ai_only_smoke` passou; trace e matriz completos repetidos duas vezes, idênticos. Matriz: 12/12, zero unresolved, 3/6 pares invariantes, 3/6 Red/Red. `make test` integral ficou pendente por processos Godot preexistentes de RPG/network ainda ativos no workspace. Ver `.agent/evidence/ai-mirror-special-interrupt-order-v1.md`; não declarar GATE-05.

## Laboratório de combate

- Execução `make benchmark-combat-100k` concluiu 100.224 partidas em 232 seeds, zero timeout. Manifesto original preservado em `.agent/evidence/ai-combat-benchmark-progress.json` (mutável e fora do commit).
- Auditoria curada `.agent/evidence/ai-combat-benchmark-100k-v1.md/json`: Azul 43.613, Vermelho 56.611; desequilíbrio e outliers por estilo/loadout permanecem. A execução AI-only não aprova equilíbrio ou GATE-07.
- `scripts/arena.gd` mudou depois daquela coleta para o minigame de sobrevivência. A execução permanece baseline da versão hashada, mas não se deve agregar lotes novos ao manifesto antigo; novo benchmark versionado é necessário antes da aceitação do gate. Não afrouxar critérios.

## Retrospectiva — RPG

- `rpg.ai_policy_balance_matrix_v1` comparou três políticas versionadas, com self-play estratificado e partidas cruzadas pareadas/espelhadas: 792 partidas, nenhum timeout/empate, side screen entre 48,48% e 51,01% por tamanho. Repetição integral idêntica, digest `85a33015a5a82dd759e59a1c03f1d8887b3954214b0227c2a2902d5c608d9b7a`.
- As taxas de espécie mudam com política/oponente; não calibrar atributos a partir desta matriz determinística pequena. Evidência `.agent/evidence/rpg-ai-policy-balance-v1.md`, relatório `.agent/evidence/rpg-battle-balance-v4.json`.
- `rpg_battle_balance_smoke`, `rpg_battle_smoke` e `make test` passaram. GATE-10 continua parcial; progresso do RPG não aprova balanceamento global.

## Retomada prioritária — Android visual (2026-12-06)

- Goal único nativo está ativo e focado exclusivamente em Android. Tarefa atual: `android.creature_animation_action_states_v1`; checkpoint 0198. Alpha6 é o último release publicado: `v0.1.0-alpha.6`, checkpoint 0198.
- Ciclos quadro a quadro de MOVE/RUN para as quatro espécies foram integrados na arena; smokes de sprites, arena, layout, controles e pausa passaram; capturas 800×360 foram revisadas e Alpha6 foi publicada. Conferir `.agent/evidence/android-creature-run-cycle-roster-v1.md`.
- Próxima ação: adicionar quadros anatômicos a estados aéreos/defesa/recuperação na arena e publicar cada APK compilável pelo Actions. O teste local deve usar `XDG_DATA_HOME`, `XDG_CONFIG_HOME` e `XDG_CACHE_HOME` graváveis sob `/tmp` neste ambiente.
- Restam estados visuais da seção 12, cobertura de exploração/minigames, auditoria de texturas além das novas folhas de locomoção e os 12 grupos/120 arquétipos. Não marcar o Goal completo.

## Continuidade do menu

- Checkpoint 0092 (`phase1.credits_support_routes_v1`) adicionou créditos verificáveis e formulário que salva feedback localmente. Smoke e suíte completa passaram; captura `.agent/evidence/main-menu-credits-support-1280x720.png` revisada.
- Unidade 0093 implementou Continue/New World pelo autoload `WorldSession`: sessão local versionada, seed/posição retomadas, confirmação ao substituir e perfil preservado. Smokes e `make test` passaram; `.agent/evidence/continue-new-world-v1.md` registra também que isso não constitui mundo aberto integral.
- Unidade 0094 conectou “Competitive Arena” diretamente ao rascunho normalizado e trial local existente. Smoke cobre entrada/início/saída; `make test` passou. Evidência `.agent/evidence/competitive-arena-menu-entry-v1.md`.
- Unidade 0095 conectou “Combat Lab” ao treino livre com dummy, sem XP, e verificou o perfil antes/depois. `make test` passou. Isso não substitui a seção 25 de laboratório automatizado.
- Unidade 0096 adicionou “Multiplayer · Local Co-op” para a expedição P1/P2, com controles e tutorial reais. Smokes e `make test` passaram; `.agent/evidence/local-multiplayer-entry-v1.md` registra o limite local.
- `phase1.main_menu_full_access` segue em progresso. Próxima unidade: lobby online em protocolo versionado e servidor local; depois servidor comunitário. Não apresentar os modos online como entregues.

## Histórico de unidades

- `0064-flag-capture-minigame.md`: modo local 2×2 com captura/retorno de bandeiras, IA runner/defender, dash, três pontos, recorde, replay, recompensas idempotentes e sons originais. Smoke focal, fluxo das oito cenas e `make test` passaram; evidência `.agent/evidence/flag-capture-minigame-v1.md`.
- `0065-survival-waves-minigame.md`: entrada dedicada `V` com tutorial, três dificuldades, 10 ondas finitas na arena real, saúde persistente, vitória/derrota, recorde, replay e prêmio idempotente. `make test`, fluxo de nove cenas, validadores e captura repetível passaram; evidência `.agent/evidence/survival-waves-minigame-v1.md`.
- `0066-creature-football-minigame.md`: futebol 2×2, com passes/chutes, bots animais, goleiro, placar, dificuldade, bônus anatômicos, recorde, replay e prêmio idempotente. `make test`, fluxo de dez cenas, validadores e captura repetível passaram; evidência `.agent/evidence/creature-football-minigame-v1.md`.
- `0067-knockout-arena-minigame.md`: ring-out 2D 4 animais, ataques com dano/impulso, dash, dificuldades, vitória/derrota/empate, recorde, replay e recompensas diárias idempotentes. Smoke, fluxo de onze cenas, `make test`, validadores e captura OpenGL repetível/revisada passaram; evidência `.agent/evidence/knockout-arena-minigame-v1.md`.
- `0068-cooperative-expedition-minigame.md`: expedição diária cronometrada de três santuários, companion animal IA ou coop local P1/P2, três dificuldades, score, recorde, vitória/timeout, replay e prêmio diário idempotente. Smoke, fluxo de doze cenas, `make test` com os 12 smokes, validadores e captura OpenGL repetível/revisada passaram; evidência `.agent/evidence/cooperative-expedition-minigame-v1.md`.
- `0069-gate14-minigames-verified.md`: matriz formal dos doze jogos, smokes na suíte, entrada/retorno, capturas e escopo de igualdade competitiva; GATE-14 verificado com limitações declaradas.
- `0070-audio-catalog-audit.md`: 27 WAVs catalogados, mas apenas uma faixa composta e nenhum controle de volume por categoria; GATE-15 segue pendente. Relatório `.agent/evidence/audio-catalog-audit-v1.md`.
- `0071-audio-music-catalog.md`: 15 composições locais novas + Mosslight = 16 faixas em 15 categorias; síntese reproduzível duas vezes, manifesto enriquecido e validador integrado. `make test` passou. Evidência `.agent/evidence/audio-music-catalog-v1.md`; GATE-15 segue pendente.
- `0072-audio-mixer-controls.md`: buses Music/SFX/Ambience/UI, preferências persistentes, overlay F2 e roteamento de players atuais; tema Verdant Ring ligado ao bus Music. Smoke focal/runtime e `make test` passaram. Evidência `.agent/evidence/audio-mixer-controls-v1.md`; GATE-15 segue pendente.
- `0073-audio-context-music.md`: player Music compartilhado troca de tema ao navegar por arena/bosque/minigames; inclui Rootback, fase de despertar e torneio. Smokes de fluxo/tournament/áudio e `make test` passaram. Evidência `.agent/evidence/audio-context-music-v1.md`; GATE-15 segue pendente.
- `0074-audio-combat-cues.md`: 15 cues sintetizados para UI, ataque/guarda/esquiva/poder/elemento/fusão/evolução, vitória/derrota e vocalizações por espécie; smoke de integração e geração determinística duas vezes; `make test` passou. Evidência `.agent/evidence/audio-combat-cues-v1.md`; GATE-15 segue pendente.
- `0075-audio-ambience-loops.md`: cinco camas ambientais de 12 s; água e vento selecionados nos minigames aquático/aéreo, player Ambience global e fallback headless. `make test` e `make verify-audio-runtime` passaram; geração integral repetida idêntica. Evidência `.agent/evidence/audio-ambience-loops-v1.md`; GATE-15 segue pendente.
- `make test` e validadores de conteúdo/assets passaram nesta retomada. Capturas `.agent/evidence/flag-capture-1280x720.png`, `.agent/evidence/survival-waves-1280x720.png` e `.agent/evidence/creature-football-1280x720.png`.

## Próximas ações

1. Planejar uma validação adicional de equilíbrio com política/oponente mais representativos e mais amostras antes de calibrar atributos; nunca tratar Wilson descritivo como inferência.
2. Continuar `phase1.main_menu_full_access` com arena competitiva integrada e os destinos restantes da seção 34, depois prosseguir pelas demais fases/gates obrigatórios.
3. Prosseguir pelas unidades e pacotes integrais dos 21 gates em `ROADMAP.md` e `ACCEPTANCE_CRITERIA.md`, sem reduzir escopo.

Preservar o arquivo preexistente `goal` e o manifesto mutável do laboratório; não os incluir no Git. Não publicar nem distribuir externamente.

- `0076-audio-elemental-cue-palette.md`: 12 cues originais por elemento, selecionados em impactos especiais; geração determinística, validador de variantes, smoke focal e `make test` passaram. Evidência `.agent/evidence/audio-elemental-cue-palette-v1.md`; GATE-15 segue pendente.

- `0077-audio-fusion-cues.md`: cues separados para fusão de classes e elemental, seleção de runtime validada, geração determinística, smoke focal e `make test` passaram. Evidência `.agent/evidence/audio-fusion-cues-v1.md`; GATE-15 segue pendente.

- `0078-audio-defense-dodge-variants.md`: contra-ataque temporizado e esquivas verticais selecionam cues próprios; smoke, suíte, validadores e geração determinística passaram. Evidência `.agent/evidence/audio-defense-dodge-variants-v1.md`; GATE-15 segue pendente.

- `0079-main-menu-entry.md`: novo menu 2D tornou-se a cena inicial e conecta exploração, arena rápida, corrida, áudio e saída; smoke e `make test` passaram; captura 1280×720 inspecionada. Evidência `.agent/evidence/main-menu-entry-v1.md`. A seção 34 segue incompleta; lista de destinos pendentes registrada na evidência.


- `0080-minigames-hub.md`: o hub do menu conecta os doze minigames a cenas existentes; smoke de todos os caminhos, lançamento real, retornos, suíte completa e validadores passaram. Captura `.agent/evidence/minigames-hub-1280x720.png` inspecionada; evidência `.agent/evidence/minigames-hub-v1.md`. `phase1.main_menu_full_access` continua aberta; próximo passo é implementar um destino real pendente e seu sistema, em unidade pequena.


- `0081-creature-collection.md`: coleção de quatro espécies lê o catálogo/perfil, apresenta evolução e progressão, e altera a criatura ativa compartilhada. Smoke, `make test`, validadores e capturas do menu/coleção passaram. Evidência `.agent/evidence/creature-collection-v1.md`. `phase1.main_menu_full_access` segue aberta: implementar próximos destinos e sistemas reais, sem placeholders.


- `0082-rpg-turn-engine-core.md`: núcleo headless por turnos de 1×1 a 4×4 usa catálogo existente, iniciativa e ações básicas com hashes reprodutíveis. `rpg_battle_smoke` e `make test` passaram. GATE-10 ainda não é funcionalmente completo. Próxima tarefa persistida: `rpg.turn_engine_tactical_depth_v1` — posições, proteção, trocas, estados e sinergias, preservando determinismo.


- `0083-rpg-formation-protection.md`: formação 2×2, alcance de classes, interceptação de aliado, troca de slots e validação sem mutação em erro. `rpg_battle_smoke`, `audio_effects_smoke` e `make test` final passaram. Evidência `.agent/evidence/rpg-formation-protection-v1.md`. Próxima tarefa: `rpg.status_synergy_v1` — estados temporários e sinergias de classe/elemento com regras declarativas e replay determinístico.


- `0084-rpg-status-synergy.md`: receitas de sinergia fogo/vento, água/vento e guardião/místico; burn e dampened são limitados por ativações/golpes. Smokes e `make test` integral passaram. Um aviso ObjectDB não fatal segue no encerramento do smoke de áudio e está declarado na evidência. Próxima tarefa: `rpg.environment_joint_actions_v1`.

- `0085-rpg-environment-joint-actions.md`: três ambientes com cura/modificadores; sinergias cobram ambos os participantes, refletem posições da formação e registram resolução determinística. Smokes e `make test` passaram; GATE-10 segue parcial. Próxima tarefa: `rpg.playable_battle_flow_v1` — integrar seleção de equipe/ambiente e ações do motor à UI tática local.

- `0086-rpg-playable-battle-flow.md`: setup local de time/campo/tamanho, combate 2D 1×1–4×4, IA determinística para Red e perfil com W/L/XP idempotentes; rota pelo menu, smokes, suíte e capturas revisadas. GATE-10 segue parcial. Próxima tarefa: `rpg.battle_ledger_v1` — persistir o histórico/replay completo com regras, times, eventos e hash final.

- `0087-rpg-battle-ledger.md`: ledger persistente de RPG com versão, ID canônico, validação, replay/hash exato, recarga e recompensas idempotentes; smoke focal, UI smoke e `make test` passaram. GATE-10 segue parcial.
- Próxima ação RPG: `rpg.battle_balance_audit_v1`, montar benchmark pareado e reproduzível por tamanho de equipe, campo, composição e política de IA; diagnosticar enviesamentos antes de ajustes. Em paralelo, fases restantes e os outros gates permanecem no escopo do Goal.

## Continuidade — rede

- `network.protocol_contract_v1` (0097) concluída: contrato `AW` binário v1 validado cruzadamente em Go/GDScript, Go oficial checksum-verificado em instalação local, ADR-001 e suíte completa PASS. GATE-07 continua parcial; nenhuma conexão online foi implementada.
- `network.local_lobby_server_v1` (0098) concluída: handshake WebSocket real de loopback com dois clientes Godot, servidor Go, sala determinística, Ping/Pong, limites e rejeição do bind wildcard. Não há gameplay em rede ou segurança para acesso remoto.
- `network.authoritative_coop_slice_v1` (0099) concluída: protocolo v2 e minijogo de coleta no bosque a 60 Hz, dois clientes Godot, snapshots/resultados, rejeição de comandos inválidos e replay hash determinístico; smoke da cena 2D independente. Evidência `.agent/evidence/network-authoritative-coop-v1.md`.
- Unidade 0100 integrou o laboratório ao menu e incluiu servidores Go para Linux/Windows amd64; o binário Windows só foi cross-compiled. Unidade 0101 adicionou agenda de falhas WebSocket repetível e recuperação única do resultado terminal após aborto. Unidade 0102 limitou mensagens por sessão e preservou o fluxo Godot normal. Unidades 0103–0105 corrigiram orientação, custo/cooldown e dois efeitos especiais AI-only e mantiveram trace/matriz reproduzíveis. Ainda há 3/6 pares Red/Red. Próxima subunidade: `arena.ai_mirror_special_interrupt_order_v1`; `arena.multifighter_modes` e o laboratório permanecem abertos. Requisitos de auth/TLS, partida ativa retomável e servidores remotos seguem sem entrega. Nenhum GATE de rede foi aprovado.
- Retomar também o fluxo da seção 34 e as demais fases conforme `.agent/state.json`, `.agent/tasks.json`, `ROADMAP.md` e `PROJECT_SPEC.md`; não declarar conclusão até os gates e executáveis integrais estarem comprovados.

## Retomada — unidade 0111

- `arena.primary_attack_flags_team_state_v1` concluída: flags pending/resolved/connected, ataque pesado/direção azul, escala de dano e combo por lado vivem nos registros primários; aliases continuam sincronizados e a assinatura determinística inclui esses estados.
- PASS em `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke`, logs em `.agent/evidence/primary-attack-flags-*-smoke-v1.txt`. `make test` integral não foi executado porque os processos preexistentes de RPG balance e network client seguem ativos.
- Próxima tarefa: migrar guarda/defesa, temporizadores de status e hitstun dos combatentes primários para os registros, verificando reset, interrupção e replay. Manter `arena.multifighter_modes` e GATE-08 abertos; o Goal 1.0 continua ativo.

## Retomada — unidade 0112

- `arena.primary_defense_status_team_state_v1` concluída: `player_guarding`, timers de status, stagger, hitstun, knockdown e invulnerabilidade de recuperação dos primários são armazenados nos registros de equipe; aliases continuam compatíveis. Hash de equipe e reset cobertos.
- PASS em `team_arena_smoke`, `impact_state_smoke`, `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke`. Logs em `.agent/evidence/primary-defense-status-*-smoke-v1.txt`. Um parse inicial falhou por indentação no novo setter, foi corrigido e a repetição passou. `make test` integral não foi executado enquanto os processos preexistentes seguem ativos.
- Próxima tarefa: mapear e migrar os demais estados especiais/movimento dos combatentes primários ao estado por equipe; manter `arena.multifighter_modes` e GATE-08 abertos.

## Retomada — unidade 0113

- `arena.primary_special_team_state_v1` concluída: cooldown, elapsed/duration, startup/active azul, flags pending e flash azul, além de elapsed/duration/pending/cooldown vermelho, agora ficam nos registros primários. Aliases preservados; assinatura determinística inclui estado de especial.
- PASS em `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke`; logs em `.agent/evidence/primary-special-*-smoke-v1.txt`. O smoke detectou inicialmente reset incompleto de startup/active; foi corrigido e repetido com PASS. `make test` integral segue adiado por processos preexistentes ativos.
- Próxima tarefa: migrar temporizadores e estado primário de dash/projétil, verificando movimento, invulnerabilidade e replay. GATE-08 e a matriz completa continuam em aberto.

## Retomada — unidade 0114

- `arena.primary_movement_projectile_team_state_v1` concluída: cooldown/invulnerabilidade/tempo/direção/pendência do dash azul e cooldown de projétil azul/vermelho são campos dos registros primários; aliases preservados. A assinatura inclui esses estados e os projéteis dinâmicos seguem hashados.
- PASS em `team_arena_smoke`, `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke`; este último verifica colisões reais de projéteis nas duas orientações. Logs `.agent/evidence/primary-movement-projectile-*-smoke-v1.txt`. `make test` integral segue adiado por processos preexistentes.
- Próxima tarefa: migrar estado de locomoção/jump primário e verificar run/jump/counters e replay. GATE-08 permanece aberto.

## Retomada — unidade 0115

- `arena.primary_locomotion_team_state_v1` concluída: corrida ativa, altura/velocidade/gravidade do salto, timer de aterrissagem e janela/flash do contra armazenados no registro primário azul. Aliases compatíveis e assinatura hash atualizada.
- PASS em `team_arena_smoke`, `arena_smoke` (corrida, salto, ataques aéreos e counters), `combat_determinism_smoke` e `ai_only_smoke`; logs `.agent/evidence/primary-locomotion-*-smoke-v1.txt`. `make test` integral segue adiado por processos preexistentes.
- Próxima tarefa: inventariar e migrar orientação/facing e estados de animação/hit-flash por combatente. GATE-08 permanece aberto.

## Retomada — unidade 0116

- `arena.primary_orientation_animation_team_state_v1` concluída: facing azul/vermelho, timers `attack_flash`/`hit_flash` e estado/tempo visual de animação são armazenados nos registros primários. Aliases existentes mantidos; orientação, estado e timers entram no hash. `animation_time` é armazenado, mas não entra no hash pois avança por frame de renderização.
- PASS em `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` (60/144 Hz) e `ai_only_smoke`. A divergência inicial de replay foi resolvida retirando o tempo visual do hash; evidencia-se em `.agent/evidence/primary-orientation-animation-team-state-v1.md` e logs associados. `make test` integral segue adiado por processos preexistentes.
- Próxima tarefa: migrar timers de tick de dano contínuo (burn) para os primários e testar o ciclo completo. GATE-08 continua aberto.

## Retomada — unidade 0117

- `arena.primary_status_damage_ticks_team_state_v1` concluída: acumuladores de tick de burn dos dois primários armazenados nos registros, sincronizados pelos aliases e cobertos pelo hash de equipe. Cadência preservada: 2 HP ao cruzar 1 s.
- PASS em `team_arena_smoke`, `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke`. Log focal testa dano de ambos os lados e reset. A primeira execução encontrou ausência de tipo em duas variáveis de teste; corrigido e repetido. `make test` integral segue adiado por processos preexistentes.
- Próxima tarefa: inventariar os últimos estados globais de classe/equipe e identificar quais ainda precisam de autoridade por combatente. GATE-08 continua aberto.

## Retomada — unidade 0118

- `arena.primary_class_stack_team_state_v1` concluída: stacks de classe dos lados azul/vermelho nos registros primários; aliases preservados e assinatura inclui os valores. Gain de stack de Berserker em impacto especial continua coberto.
- PASS em `team_arena_smoke`, `class_mechanics_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke`; logs `.agent/evidence/primary-class-stacks-*-smoke-v1.txt`. `make test` integral segue adiado por processos preexistentes.
- Próxima tarefa: migrar a seleção de forma/evolução e flags de fusão do primário quando forem estado individual do combatente; GATE-08 continua aberto.

## Retomada — unidade 0119

- `arena.primary_loadout_flags_team_state_v1` concluída: flags de forma evoluída azul e fusões de classe/elemento dos primários azul/vermelho armazenadas nos registros; aliases compatíveis, assinatura/hash e reset cobertos.
- PASS em `team_arena_smoke`, `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke`; logs `.agent/evidence/primary-loadout-flags-*-smoke-v1.txt`. `make test` integral segue sem execução por processos preexistentes.
- Próxima tarefa: migrar o índice da criatura primária azul para o campo `fighter_index` e o marcador de participação para o registro; verificar seleção, persistência de recompensa e reset. GATE-08 continua aberto.

## Retomada — unidade 0120

- `arena.primary_species_engagement_team_state_v1` concluída: espécie azul é alias de `fighter_index`, participação é campo `engaged` no primário, ambos incluídos na assinatura determinística e no reset correspondente.
- PASS em `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke`, `class_mechanics_smoke` e `ai_only_smoke`; evidências `.agent/evidence/primary-species-engagement-*-smoke-v1.txt`. `make test` integral segue adiado por processos Godot preexistentes. GATE-08 aberto.
- Próxima ação: inventariar estado global restante por lado para definir uma migração pequena e independente.

## Retomada — unidade 0121

- Auditoria de estado de arena concluída. `guard_input_held` permanece como estado simulação relevante: detecta transição de defesa para contra, atualiza também durante hitstop, zera no reset, mas ainda não está no primário nem no hash.
- Próxima unidade em andamento: migrar esse latch para o primário azul e verificar hold/release/hitstop/reset, sem alterar a ordem atual do tick. GATE-08 permanece aberto.

## Retomada — unidade 0122

- `arena.primary_guard_input_latch_team_state_v1` concluída: latch `guard_input_held` no primário azul, coberta pelo hash/reset e atualizada no mesmo ponto durante hitstop. Cinco smokes PASS; casos de borda hold/release/hitstop verificados.
- Próxima ação: retomar o parent `arena.multifighter_modes` e avançar os modos de arena obrigatórios ainda pendentes. `make test` integral segue adiado por processos preexistentes; GATE-08 aberto.

## Retomada — unidade 0123

- `arena.local_two_player_duel_v1` concluída: duelo local P1/P2 acessível na arena, com movimento/combate/defesa separados, estado e comandos P2 no replay/hash, sem XP single-player. Smokes de equipe, arena, determinismo, classes e AI-only passaram; captura real 1280×720 revisada.
- Limites: teclado P2/gamepad não validados em hardware, remapeamento conflitante não coberto. Multiplayer online e times mistos permanecem ausentes; GATE-08 continua aberto. `make test` integral ainda aguarda encerramento do processo de balanceamento Godot preexistente.
- Próxima ação: avançar `arena.multifighter_modes` contra a lista completa da seção 14, sem tratar esta fatia local como gate aprovado.

## Retomada — unidade 0124

- Em andamento: `arena.local_mixed_player_bot_teams_v1`. A seção 14 ainda exige equipes mistas; a próxima fatia estende o fluxo P1/P2 para 2v2 com um suporte AI em cada lado, mantendo o modo 1v1 acessível.
- Critérios: entradas primárias separadas, atuação dos dois suportes, transição/rematch, replay determinístico, sem recompensa single-player e captura OpenGL inspecionada. Online e a matriz integral permanecem abertos.

## Retomada — unidade 0124 concluída

- `arena.local_mixed_player_bot_teams_v1`: transição local 1v1 → 2v2 P1/P2 + suportes AI → saída padrão. Smokes de equipe e replay passaram; captura 1280×720 inspecionada.
- Limites: slots primários apenas para humanos, sem configuração arbitrária de vagas, validação hardware P2 ou partida online. `make test` integral aguarda PID preexistente 273373; GATE-08 aberto.
- Próxima tarefa: continuar `arena.multifighter_modes` com a próxima modalidade em falta segundo a seção 14 de `PROJECT_SPEC.md`.

## Retomada — unidade 0125

- Em andamento: `network.authoritative_arena_sim_v1`. Próxima fatia do multiplayer é a simulação autoritativa de arena 1v1 no servidor Go, com roster imutável, ticks fixos, inputs sequenciados por sessão, combate determinístico e replay verificável.
- Este núcleo ainda não é modalidade online jogável: transporte AW, fluxo de sala, cliente Godot, validação de latência/desconexão e GATE-09 permanecem pendentes.

## Retomada — unidade 0125 concluída

- `network.authoritative_arena_sim_v1` implementou o núcleo Go server-owned de combate 1v1. Suíte Go, race detector e vet passaram; perfis estão verificados contra o roster local.
- Ainda não é online jogável: falta protocolo AW de arena, ligação ao lobby, cliente Godot/UI, snapshots, desconexão e integração da mecânica completa. GATE-08/GATE-09 continuam abertos.
- Próxima ação: definir o contrato AW para arena (start/input/snapshot/result) e preservar interoperabilidade com o protocolo cooperativo v2.

## Retomada — unidade 0126 concluída

- `network.authoritative_arena_protocol_v3_v1`: kinds 13–16 e schemas estritos em Go/GDScript; vetor golden compartilhado. Go, vet, smoke de protocolo e lobby v2 regressivo passaram.
- Próxima tarefa: integrar v3 e a simulação autoritativa ao servidor de sala; não há arena online jogável ainda. GATE-09 permanece aberto.


## Retomada — unidade 0127 concluída

- `network.authoritative_arena_lobby_integration_v1`: AW v3 e a simulação autoritativa foram integrados ao lobby loopback. Host inicia partida; inputs são validados por sessão/slot/sequência; snapshots/resultados saem no tick fixo; desconexão produz aborto. Atualização de lotação chega ao host. Cadência de snapshot cooperativa v2 preservada em seis ticks.
- PASS: `go test ./... -count=1 -v`, `go test -race ./... -count=1`, `go vet ./...`, `network_protocol_smoke`, smoke de dois clientes Godot v3 (hash comum e aborto) e regressão de dois clientes Godot v2. Evidências `.agent/evidence/network-authoritative-arena-lobby-*`. `git diff --check` passou. O processo Godot preexistente PID 273373 impediu a suíte integral `make test`; não foi interrompido.
- Limites: sem cena online visual, servidor público/Internet, reconexão durante partida, identidade persistente, modos mistos ou integração completa do moveset local. GATE-08/GATE-09 seguem abertos.
- Adendo solicitado pelo proprietário: segurança online proporcional ao jogo, mantendo validação autoritativa e controles básicos; sem requisito de hardening empresarial/auditoria independente. Registrado na seção 41 de `PROJECT_SPEC.md` e refletido em `goal`/`NETWORK_SPEC.md`.
- Próxima tarefa: `network.authoritative_arena_client_scene_v1` — criar cena Godot 2D de arena conectada ao `NetworkClient`, com criaturas, controle local, interpolação de snapshots, HUD/resultado, fluxo pela sala e smoke de ponta a ponta. Não declarar GATE-09 até cumprir a matriz integral e validação remota exigida pela especificação.


## Retomada — unidade 0128 concluída

- `network.authoritative_arena_client_scene_v1`: criada cena Godot 2D e rota pelo menu, usando AW v3. Controles: WASD/setas movimento, J light, K heavy, L special, Shift dash, Space guard. Start é limitado pelo servidor ao host; o cliente interpola snapshots, apresenta ACK/HP/hash/resultado e libera foco da UI ao começar. Rejeição e desconexão são mostradas. Arte usa sprites animais aprovados e cenário desenhado em 2D.
- `make network-arena-smoke GO=... GODOT=...` PASS: Go arena/lobby focados; dois clientes Godot contra server temporário; duas cenas com rejeição do não-host, sprites, inputs ACK e hashes idênticos, aborto; repetição com pacote Linux iniciado automaticamente. Pacotes Linux/Windows atualizados. `main_menu_smoke`, protocolo e exploração passaram; captura OpenGL 1280×720 revisada.
- Lote paralelo `audio.mosslight_ambience_loop_v1` também concluído: 12 s determinísticos, manifesto, seleção na exploração e limpeza ao sair. Validador, compilação Python e runtime windowed/Xvfb passaram. Hashes/logs em `.agent/evidence/audio-gap-batch-*` e `.agent/evidence/audio-ambience-*`. A tarefa pai `audio.full_catalog_v1` não está completa.
- Quatro adendos operacionais foram preservados em `.agent/OPERATING_ADDENDUM_I.md` até `IV.md`; a síntese está em `.agent/OPERATING_ADDENDUM.md` e vinculada em `AGENTS.md`. A execução paralela deste checkpoint usou visual, smoke/rota e lote de áudio em arquivos delimitados; não há medição comparativa para afirmar ganho percentual.
- Limites: loopback apenas, sem cena online remota, reconexão em andamento, matchmaking, bots, equipes online, espectadores ou replay; GATE-09 segue aberto. GATE-08 e GATE-15 também abertos. PID 273373 permanece ativo, logo `make test` integral foi adiado sem encerrar o processo.
- Próxima tarefa: retomar `arena.multifighter_modes` (GATE-08) como caminho crítico da arena; o auditável GATE-09 seguirá com hospedagem remota e requisitos restantes da seção 36 depois.


## Retomada — unidade 0129 concluída

- Fluxo local ampliado para 1v1/2v2/3v3/4v4: P1 e P2 controlam os primários; IA determinística preenche os outros slots.
- `team_arena_smoke` passou em `.agent/evidence/local-mixed-player-bot-teams-3v3-4v4-smoke-v2.txt`; replay repetido 3v3/4v4 e SHA-256 por tick passou em `.agent/evidence/local-mixed-player-bot-teams-3v3-4v4-determinism-v3.txt`.
- O ciclo local atual termina em 4v4; ao avançar a partir dele, retorna à arena padrão 1v1. Não há seleção arbitrária de slots nem P3/P4 humano. Isso não conclui a seção 14 nem aprova GATE-08.
- PID preexistente 273373 ainda executa `rpg_battle_balance_smoke.gd`; preservar e adiar `make test` integral.
- Próxima ação: continuar a auditoria incremental de `PROJECT_SPEC.md` seção 14 e selecionar a próxima lacuna funcional do caminho da arena. GATE-08/09/15 continuam abertos.


## Retomada — unidade 0130 concluída

- Casual/Free agora carregam inventário persistido e aplicam os modifiers dos charms sem projeção normalizada Competitiva; Casual escolhe rival por experiência, banda de raridade, poder e ID. O perfil real do rival local acompanha progressão/equipamento. Hash, HUD e aviso Free cobrem o loadout.
- Evidência: `.agent/evidence/arena-casual-free-equipment-v1.md`; checkpoint `.agent/checkpoints/0130-arena-casual-free-equipment.md`.
- Smokes finais PASS: ruleset, replay determinístico, arena, loadout Competitivo, inventário, validador de conteúdo, JSON e `git diff --check`.
- Limites: apenas uma combinação de charm validada; balanceamento por matriz/loadout segue pendente. PID 273373 permanece ativo; não iniciar `make test` integral até que termine.
- Próxima ação: continuar `arena.competitive_casual_free_modes` com validação representativa de equilíbrio entre faixas e itens; manter `arena.multifighter_modes`, GATE-08, GATE-09 e áudio integral abertos.

## Retomada — unidade 0131 concluída

- Runner `tools/run_arena_pve_balance_matrix.gd` + analisador `tools/analyze_arena_pve_balance.py`; alvo `make benchmark-arena-pve-balance`.
- 1.512 partidas Casual/Free AI-only, três níveis, seis pares de espécies, todos os seis charms contra slot vazio, três pares de estilo, dois lados espelhados; 0 timeouts, 174,84 s. Smoke curto repetido com digest idêntico. Ver `.agent/evidence/arena-pve-balance-matrix-v1.md`.
- Vermelho venceu 948/1512 (62,7%), consistente com AI lab 100k. Auditar orientação/estado antes de quaisquer ajustes de combate; resultados de IA não comprovam equilíbrio humano.
- 208/756 pares espelhados mantiveram o mesmo lado vencedor, variando por estilos. Há métodos distintos nos caminhos de decisão/movimento de IA azul e vermelha. Próxima unidade: trace pareado com observações iniciais idênticas e localizar a primeira divergência antes de modificar combate.
- `arena.competitive_casual_free_modes` segue em progresso; GATE-08 aberto. PID 273373 ainda executa `rpg_battle_balance_smoke.gd`; preservar e adiar `make test` integral.
- Próxima ação: construir/usar um trace de replay espelhado para comparar a primeira divergência dos caminhos AI azul/vermelha. Preservar o caminho arena e só rodar regressão ampla após o processo antigo terminar.

## Retomada — unidade 0132 concluída

- O trace AI espelhado aceita espécie/estilo/ruleset/nível/equipamento/seed. Corrigidos o agendamento de ataque AI-only vermelho, movimento durante ataque e ordem de impacto simultâneo por ID estável; alcance de follow-up de combo é compartilhado.
- Smokes focados v2 de AI-only, determinismo, ruleset, loadout Competitivo e arena passaram. Trace Casual Ember Fox/River Otter, nível 31, Ember Seed contra vazio, aggressive/defensive: início canônico equivalente; primeira diferença de hitstun no tick 46 (`.agent/evidence/arena-pve-mirror-trace-casual-v5.json`). Causa completa permanece aberta.
- Matriz v2 completa: 1.512 lutas, 0 timeouts, 182,32 s; 800 azul / 712 vermelho, 47,1%. Mesmo lado vencedor em 188/756 pares espelhados (24,9%), contra 208/756 na v1. Não comprova equilíbrio humano/global.
- Preservar PID 273373 e processos preexistentes; `make test` integral segue adiado. Tarefa Casual/Free, GATE-08 e demais gates seguem abertos.
- Próxima ação: prosseguir aceitação integral da arena e investigar diferenças restantes em hitstun/traços; não repetir a matriz completa sem alteração relevante.

## Retomada — unidade 0133 concluída

- Causa de hitstun assimétrico localizada: só o caminho azul multiplicava hitstun da combo pelo fator de dano do golpe. Aplicada paridade no caminho vermelho; tracer agora inclui a escala de ataque.
- Trace Casual v6 preserva estado inicial canônico, confirma hitstun igual e localiza a primeira diferença residual em posição no tick 80. Ainda não há simetria total.
- Quatro smokes focados passaram. Matriz v3: 1.512/1.512, zero timeouts, 178,90 s; azul 804 / vermelho 708 (46,8% vermelho), 156/756 pares espelhados com vencedor no mesmo lado. Análises v1-v3 foram regeneradas após correção direcional do analisador.
- `arena.competitive_casual_free_modes` continua em progresso; GATE-08 aberto. Preservar PID 273373 e adiar `make test` integral até encerramento.
- Próxima ação: investigar divergência residual de posição no tick 80 e continuar aceitação integral da arena e caminho crítico do Goal.

## Retomada — unidade 0134 concluída

- Experimento de recuperação/reset AI-only foi revertido após falha do critério de dano bilateral. O gameplay foi restaurado ao SHA de `scripts/arena.gd` da matriz v3; instrumentação de trace não muda jogo.
- Matriz v3 continua válida. Smoke de baseline da unidade 0133 mede ambos os lados; falha exploratória fica preservada separadamente.
- Próxima ação: retomar aceitação integral da arena; investigar divergências restantes com hipótese pontual e regressão curta antes de alterações que afetem a matriz.

## Retomada — unidade 0135 em andamento

- PID 396187 executa `tools/run_ai_combat_benchmark.py --target-matches 100000 --manifest .agent/evidence/ai-combat-benchmark-100k-v2-progress.json`; Godot filho PID 396188; sessão de ferramenta 65285.
- Primeiro seed 2026: 432 partidas concluídas em 57,3 s. Consulte manifesto v2 antes de retomar; processo pode ter avançado/terminado.
- Este benchmark substitui o uso da evidência v1 para código atual, mas não altera nem apaga v1. Não modificar `scripts/arena.gd`, `tools/run_ai_style_matrix.gd`, `scripts/combat_agent.gd`, `scripts/competitive_capacity.gd` ou os arquivos `content/` hashados durante a execução.
- GATE-07 permanece aberto até relatório integral e revisão de anomalias. GATE-08 também segue aberto.

## Retomada — checkpoint 0136; benchmark 0135 ativo

- Correção concluída: `scripts/main_menu.gd` mostra os quinze destinos em duas colunas. `tests/main_menu_smoke.gd` valida colunas e containment de cada botão. Smoke e captura real OpenGL passaram; a captura atual foi inspecionada. Evidência `.agent/evidence/main-menu-grid-smoke-v1.txt`, `.agent/evidence/main-menu-grid-capture-gui-v1.txt`, `.agent/evidence/main-menu-1280x720.png`. O headless não fornece textura da janela e não foi usado para avaliar visual.
- O menu completo segue in progress: o layout não implementa destinos/serviços restantes (incluindo servidores comunitários).
- O benchmark atual já avançou além do estado registrado abaixo. Primeiro consulte o manifesto; no último poll, nove lotes/3.888 jogos foram concluídos, 0 timeouts, 57–60 s por lote. Estimativa simples de restante ~3h39. Processos não foram interrompidos.
- Não altere arquivos hashados do benchmark; valide os hashes do manifesto antes de reutilizar qualquer resultado. `make test` integral segue adiado pelo processo preexistente PID 273373.
- A varredura parcial em 4.752/100k mostrou lado agregado quase simétrico, com sinais de classe/elemento sujeitos a confusão e comparações múltiplas. Consulte `.agent/reports/ai-combat-benchmark-v2-interim-anomaly-scan.md`; não ajuste balanceamento até análise completa e reprodução.

## Retomada — checkpoint 0137; benchmark v2 recuperando

- A folha original de mordida Ember Fox está importada e ligada por `scripts/arena_attack_visuals.gd` como apresentação apenas. O smoke e a captura OpenGL passaram, o alfa é verdadeiro e o hash de simulação não muda. Evidências e limites no checkpoint `.agent/checkpoints/0137-ember-fox-bite-animation.md`.
- Não editar `scripts/arena.gd` nem entradas hashadas da coleta. O seed 2045 falhou quando o novo PNG ainda não tinha import sidecar; após a importação oficial, o mesmo seed foi retomado e passou (8.640 matches no manifesto). A execução completa foi reiniciada sem reset para o próximo seed.
- Após a confirmação do lote 2045, continuar o manifesto v2. A etapa analítica final deve revisar sinais de classe/elemento do corte parcial; nenhuma calibração antes de reproduzir os outliers.

## Retomada — checkpoint 0138; ataques do elenco inicial

- As quatro criaturas-base têm agora ataques ilustrados específicos de espécie através do adaptador. Evidências de smoke, validador e OpenGL estão listadas no checkpoint 0138. Não declarar a arena visual completa: especiais, outros estados/arquétipos e qualidade integral permanecem pendentes.
- O benchmark 100k continua rodando sobre o manifesto v2. Consulte `.agent/evidence/ai-combat-benchmark-100k-v2-progress.json` e o PID atual registrado em `.agent/state.json`; não altere suas entradas hashadas. Gate de balanceamento continua aberto.


## Estado operacional — checkpoint 0138

Benchmark AI v2 continua ativo no manifesto `.agent/evidence/ai-combat-benchmark-100k-v2-progress.json`: 12,960/100.000, 30 lotes. Média observada 59.66s/lote; projeção linear ~3.34h. Retomar do manifesto sem reiniciar nem alterar entradas hashadas; analisar estratos somente com coleta final. O processo Godot preexistente PID 273373 e demais smokes longos foram preservados.


## Retomada — unidade 0139

O cliente aceita endpoint de arena `wss://` remoto e só permite `ws://` em loopback. Política e regressão local/empacotada passaram; evidência `.agent/evidence/network-arena-remote-endpoint-v1.md`. Nenhum endpoint remoto real foi testado, o servidor permanece loopback e GATE-09 segue aberto. Próxima ação global permanece benchmark AI v2 resumível e, em paralelo, completar os requisitos restantes da arena sem tocar nos inputs hashados durante a coleta.


## Estado do benchmark v2 — seed 2056

Runner não está ativo. Manifesto preserva 12.960/100.000 em 30 lotes; seed 2056 excedeu guardas de 180 s e 600 s sem relatório. Não repetir a mesma execução sem instrumentação temporária de progresso; hashes do combate/content continuam iguais. Evidência `.agent/evidence/ai-combat-benchmark-v2-seed-2056-timeout-v1.md`. Prosseguir com trabalho de arena independente enquanto o seed é diagnosticado.


## Retomada — benchmark: falha de progressão no seed 2056

Não repetir a coleta 100k agora. Um confronto adaptive/defensive fica sem hits depois de 7.200 ticks (14.400 não alterou estado); a matriz deixa de contabilizar um bout e a asserção mantém Godot vivo até o timeout. O seed não é aceito. Reproduzir primeira divergência em harness focado, corrigir gameplay e, caso `combat_agent.gd`/`arena.gd` mude, criar novo manifesto para o novo hash. Preserve v2 histórico (12.960 resolvidas). Evidência `.agent/evidence/ai-combat-benchmark-v2-seed-2056-diagnostic-v1.md`.


## Retomada — checkpoint 0141; benchmark atual v4

A oscilação da IA adaptativa perto da parede foi corrigida: quando a fuga está bloqueada durante o ataque do rival, ela mantém posição e pode contra-atacar. O smoke `make ai-adaptive-boundary-smoke` passou nos dois cenários reproduzidos. A matriz diagnóstica para seed 2056 concluiu 432/432, sem timeout; mantém-se GATE-07 aberto.

Manifesto atual: `.agent/evidence/ai-combat-benchmark-100k-v4-progress.json`, hash novo de `scripts/combat_agent.gd`, alvo 100.000. Ao sincronizar o checkpoint multiplayer atual, concluídos os seeds 2026–2080: 23.760/100.000, zero timeout. O seed que travava concluiu oficialmente 432/432 em 62,875 s. O processo segue ativo (PID Python e filho Godot em `.agent/state.json`). Não modificar arquivos hashados nem misturar v2 (12.960 partidas) ou v3 (hash antigo). Checkpoint `.agent/checkpoints/0141-adaptive-retreat-edge-stall.md`.


## Unidade de áudio — cobertura nominal dos cues

Unidade `audio.scene_cue_manifest_coverage_v1` concluída. `python3 tools/validate_audio_catalog.py`, `python3 tests/audio_scene_cue_manifest_smoke.py` e `git diff --check` passaram; 80 WAVs não foram regenerados ou alterados. O manifesto cobre 12 contextos de minigame e Rootback warning/impact com path/hash/formato. Evidência `.agent/evidence/audio-scene-cue-manifest-coverage-v1.txt`. É verificação estrutural; não houve audição nem teste de playback. Prosseguir com o benchmark AI v4 sem alterar os arquivos hashados e manter `audio.full_catalog_v1`/GATE-15 abertos até cobertura e qualidade integral.


## Diretório de servidores comunitários — retomada

Unidade `phase1.community_server_directory_manual_v1` concluída. O menu abre um diretório local, persiste endereços permitidos, permite remoção e leva à arena com o endereço selecionado sem conectar automaticamente. Smokes `community_server_directory_smoke`, `main_menu_smoke` e `scene_flow_smoke` passam. Endpoints remotos não foram contatados; descoberta, matchmaking e GATE-09 continuam pendentes. Checkpoint `.agent/checkpoints/community-server-directory-manual-v1.md`.

O teste de fluxo agora verifica a restauração da ambiência Mosslight após minigame aquático. A primeira falha veio da expectativa obsoleta de áudio vazio; não representava falha do runtime e não foi tratada como aprovação do full suite. Confira o log atual `.agent/logs/scene-flow-smoke.log`.


## Unidade recente — descoberta local de salas públicas

`network.public_room_discovery_v1` concluída: criação segue privada por padrão; toggle Public publica a sala no lobby conectado; Browse lista até 16 salas públicas abertas e permite selecionar/entrar. Go tests, `network_protocol_smoke`, `network_lobby_smoke` com dois clientes e `make network-arena-smoke` passaram, incluindo a cena visual e servidor Linux empacotado. Evidência `.agent/evidence/network-public-room-discovery-v1.txt`. Descoberta é local ao servidor conectado; bind continua loopback. GATE-09 permanece aberto para hosting remoto, matchmaking, reconexão completa, bots, equipes, espectadores, replays e demais critérios.

O benchmark oficial v4 segue em andamento: manifesto `.agent/evidence/ai-combat-benchmark-100k-v4-progress.json`, 28.944/100.000 (67 lotes), zero timeouts, Python PID 411820. Manter hashes das fontes da matriz; atualizar estado a partir do manifesto e nunca misturar v2/v3. O estado anterior de 18.576/43 lotes estava desatualizado e foi corrigido no checkpoint.


## Unidade recente — reconexão de arena ativa

`network.active_arena_reconnect_v1` passou: cada ArenaStart entrega token de 128 bits; ao cair, os ticks pausam por 30 s. Kind 18 restaura o slot original, mantém snapshot/input IDs, rota token e notifica o peer; expiração aborta e invalida o token. A cena habilita Reconnect e retoma após Hello. Go tests de replay/expiração, Godot protocolo/client smoke, cenas online e servidor Linux empacotado passaram. Evidência `.agent/evidence/network-active-match-reconnect-v1.txt`. Somente arena 1v1 em memória; reconexão coop v2/servidor remoto continuam pendentes, GATE-09 permanece aberto.

Benchmark v4 no último sync: 28.944/100.000, 67 lotes, zero timeouts, média 63,084 s/lote (ETA linear estimado ~2,88 h). Runner Python PID 411820 continua ativo; hash das fontes do manifesto confere. Seguir somente no manifesto v4.

## Retomada — reconexão de co-op ativo e benchmark v4

`network.active_coop_reconnect_v1` está concluída nesta unidade: AW v2 agora retoma co-op em andamento na janela de 30 s, preserva estado/input ID e slot, rotaciona token, sincroniza peer e aborta após expiração. Smokes focados de Go, contrato Godot e dois clientes Godot passaram. Uma suíte ampla em paralelo bateu timeout numa prova arena preexistente enquanto o benchmark seguia ativo; não se trata esse run como aprovação integral. Ver `.agent/evidence/network-coop-active-reconnect-v1.txt`.

O runner oficial v4 segue ativo, PID 411820, manifesto `.agent/evidence/ai-combat-benchmark-100k-v4-progress.json`: 34.992/100.000 em 81 lotes, zero timeouts; último lote 65,011 s, média 63,275 s e ~2h39 de ETA linear. Não modificar as fontes hashadas. Próximo caminho de rede: matchmaking/bot fill e demais requisitos da seção 36. GATE-07/08/09 continuam abertos.

## Retomada — matchmaking FIFO e benchmark v4

`network.basic_fifo_matchmaking_v1` está concluída: Quick Match cria uma sala privada entre os dois primeiros jogadores do servidor conectado, com papel de host estável; kind 12 cancela a busca e sessões desconectadas saem da fila. A cena e o servidor iniciam a arena AW v3 existente. Testes Go repetidos, protocolo Godot, E2E de duas cenas, co-op reconnect e servidor Linux empacotado passaram. GATE-09 permanece aberto para bot fill, matchmaking completo/cross-server, equipes, espectadores, replay e hosting remoto. Evidência `.agent/checkpoints/network-basic-fifo-matchmaking-v1.md`.

Runner AI v4 deve ser consultado diretamente no manifesto antes de atualizar a contagem. Não tocar nas fontes hashadas. Ferramenta Go 1.27.4 já existe em `/home/meada/.local/share/anima-wilds/toolchains/go1.27.4/bin`; use esse caminho explícito, pois não está no PATH.

Checkpoint de benchmark lido nesta retomada: v4 em 38,880/100.000, 90 lotes, zero timeout, seed final 2115, média 63.312s/lote, ETA linear ~2h29m; PID 411820 ativo. Usar Go 1.27.4 pelo caminho local absoluto documentado (não repetir download). Próxima lacuna de rede: bot fill, depois times/espectadores/replay e hosting; GATE-09 aberto.

## Unidade recente — bot fill no matchmaking

`network.arena_matchmaking_bot_fill_v1` concluída: após 15 s sem par, a cabeça da fila recebe sala privada 1v1; o servidor inicia AW v3 e controla `moss_badger` pelo caminho normal de inputs autoritativos. Go focado/repetido, E2E de duas cenas, pacotes Linux e Windows (Windows só cross-compile) e smoke do servidor Linux empacotado passaram. A IA é heurística e não balanceada; times, espectadores, replay online, cross-server e hosting remoto seguem pendentes. GATE-09 permanece IN_PROGRESS. Evidência `.agent/checkpoints/network-arena-bot-fill-v1.md`.

O benchmark oficial v4 continua rodando no PID 411820. Última leitura após esta unidade: 43,200/100.000, 100 lotes, seed 2125, zero timeouts; média observada 63.311 s/lote e ETA linear ~2h18m. Hashes das 11 fontes do manifesto conferem; não as editar. Use Go 1.27.4 em `/home/meada/.local/share/anima-wilds/toolchains/go1.27.4/bin`. Próxima lacuna de rede: equipes/espectadores/replay e hosting remoto; GATE-09 segue aberto.


## Unidade recente — espectadores em arenas ativas

`network.live_arena_spectators_v1` implementa Watch por ID em partida AW v3 ativa: até seis clientes recebem snapshot inicial/ao vivo, aviso de pausa e resultado terminal; não ocupam slots, não controlam fighters e não interrompem a partida ao sair. A cena Godot mostra os dois animais e bloqueia comandos. Testes Go repetidos 10× e E2E de três cenas passaram; protocolo Godot, pacote Linux/Windows (Windows apenas cross-compile), ciclo de vida do servidor Linux e smokes de arena empacotada passaram. Replay após a partida, times, cross-server e hosting remoto seguem abertos; GATE-09 permanece IN_PROGRESS. Checkpoint `.agent/checkpoints/network-live-arena-spectators-v1.md`.

Retomada contínua: preservar o runner oficial `arena.combat_lab.current_source_100k_v4` e conferir manifesto/hash antes de cada checkpoint. A próxima lacuna multiplayer é replay online; depois, equipes e hospedagem remota. Goal 1.0 permanece ativo.

Checkpoint do benchmark após a unidade de espectadores: v4 em 47,952/100.000, 111 lotes, seed 2136, zero timeouts; média 63.340s e ETA linear ~2h07m. PID 411820 ativo e hashes das entradas conferem.

## Histórico — retomada do replay online antes do E2E Godot (superado)

Incremento `network.online_arena_replay_v1`: teste wire real do lobby em Go, schema Godot e playback/seek/export Godot passaram. Corrigi entrega duplicada do resultado terminal e validação de tipos/resultado do manifesto. `network-arena-smoke` reconstruiu Linux/Windows e passou Go/Godot; o primeiro reconnect E2E revelou colisão de kind AW v1/v3, corrigida e confirmada no rerun. Falta E2E download usando `NetworkClient` Godot. Replay só está em memória enquanto a sala vive, AW v3 1v1. Evidências `.agent/checkpoints/network-online-arena-replay-v1.md` e `.agent/evidence/network-online-arena-replay-v1.txt`.

Benchmark oficial v4 permanece ativo: conferir manifesto antes de avançar qualquer contagem; último sync 58.752/100.000 (136 lotes, seed 2161), zero timeouts até o manifesto consultado. Hashes das entradas oficiais conferem e devem permanecer congelados. CPU é o gargalo: lote Godot serial consome ~um núcleo, sem ganho medido por alteração operacional. Próxima ação imediata: implementar e rodar E2E que baixe replay real pelo NetworkClient Godot; depois times online e hosting remoto. Seguir benchmark e manter GATE-07/08/09 abertos.


## Retomada — replay Godot e hosting documentado

`network.online_arena_replay_v1` agora está concluída: `make network-replay-smoke` passa; inclui `network_replay_download_smoke.gd` com dois NetworkClient Godot, matchmaking/sala, combate até terminal, páginas WebSocket reais, verificação de hashes e export JSON. `network-arena-smoke` também passou após corrigir validação por par (versão, kind) AW v1/v3. Checkpoint/evidência: `.agent/checkpoints/network-online-arena-replay-v1.md`, `.agent/evidence/network-online-arena-replay-v1.txt`.

`network.community_hosting_guide_v1` documenta host Linux/Windows atrás de proxy TLS, e `local-lobby-server-smoke` passou no Linux empacotado. Guia em `NETWORK_HOSTING.md`; remoto não foi implantado/testado, GATE-09 aberto. Próxima lacuna multiplayer de produto: primeira arena online em equipes (2v2) no servidor autoritativo; depois validar hosting remoto quando ambiente apropriado estiver disponível.

## Retomada — simulação de equipe online v1

- Concluída subunidade `network.team_arena_sim_v1`: regras Go aditivas `arena-team-authority-v1`, quatro participantes, slot fixo por sessão, times 0–1/2–3, sequência de input, alvo determinístico, KO/timeout por equipe e replay/hash. AW v3 1v1 preservado.
- `go test -count=1 ./internal/simulation/arena` PASS; `.agent/logs/network-team-arena-sim-go-test-v1.log`. A tentativa inicial de replay sobre estado de teste mutado foi isolada; replay canônico e KO têm provas separadas.
- Benchmark v4 continua ativo; no último sync: 64.800/100.000, 150 lotes, seed 2175. Entradas congeladas conferem com hashes. Próximo: novo contrato/versionamento e integração de quatro sessões no lobby, depois cliente Godot/E2E real; GATE-09 segue aberto.

## Retomada — envelope de equipe AW v4

- AW v4 Go envelope reservou kinds 20–26; limites, round-trip e colisões versão-kind passaram em `network-team-arena-contract-go-test-v1.log`. `NETWORK_SPEC.md` documenta reserva sem sugerir payload ou cliente existente.
- Godot ainda não decodifica AW v4. Próximo: schemas/validators GDScript e então integração de quatro participantes no lobby, mantendo AW v3. Benchmark v4 permanece ativo com hashes congelados; consulte o manifesto antes de atualizar contagem.

## Retomada — contrato Godot de equipes

- `NetworkProtocol`/`NetworkClient` agora suportam framing e validação de payload AW v4; `network-protocol-smoke` PASS. APIs clientes de start/input/reconnect estão tipadas, mas sem rota no lobby Go.
- Próximo caminho crítico: integrar sala com quatro sessões, ownership fixo, tick/input/snapshot/resultados v4, preservando v3. A seguir cobrir reconnect/spectators/replay e E2E real com quatro clientes. GATE-09 aberto.


## Retomada — após integração online AW v4 2v2

- Slice `network.online_team_arena_v1` completo: quatro sessões, slots estáveis, snapshots compactos, retomada, espectador e resultado verificado; conferir `.agent/checkpoints/network-online-team-arena-v1.md`. GATE-09 permanece aberto (sem hosting remoto e sem replay de equipe transferível).
- Próximo caminho de trabalho permanece o benchmark `arena.combat_lab.current_source_100k_v4` em andamento: runner Python PID 411820, última contagem confirmada no manifesto 75.168/100.000, 174 lotes, seed 2199. Revalidar processo, manifesto e hashes antes de qualquer retomada/alteração; entradas do benchmark devem permanecer congeladas. Depois seguir caminho crítico de arena vertical slice/GATE-08 e tarefas independentes conforme `.agent/dependencies.json`.


## Retomada — especiais animados da arena

- Unidade `arena.authored_special_attack_animation_roster_v1` concluída para as quatro espécies-base; confira `.agent/checkpoints/0142-authored-special-attack-roster.md`. As strips são apresentacionais e não alteram `scripts/arena.gd` nem as regras congeladas do benchmark. Capturas e smoke estão em `.agent/evidence/arena-authored-special-attack-roster-v1.txt`.
- O benchmark `arena.combat_lab.current_source_100k_v4` continua ativo; confirmar PID, manifesto, hashes e contagem diretamente antes de qualquer ação. Em seguida avançar `arena.vertical_slice` e GATE-08. Nenhum gate foi aprovado por esta unidade.


## Retomada — hit reactions autorais das espécies-base

- Unidade `arena.authored_hit_reactions_roster_v1` concluída e evidenciada em `.agent/checkpoints/0143-authored-hit-reactions-roster.md`: quatro animais têm strip 4×1 próprio para recoil/recuperação; smokes de hit, especial e ataque passam, quatro capturas foram revistas e `validate_assets.py` confirmou 16 tiras runtime-integradas. Isso não fecha os gates globais.
- Benchmark `arena.combat_lab.current_source_100k_v4`: 80.352/100.000 válidas em 186 lotes, zero timeouts. O seed 2212 não foi aceito: Godot completou 432 jogos mas falhou em seguida por preload de PNGs antes do import headless. Rodar import, verificar os mesmos 11 hashes congelados e retomar pelo manifesto `.agent/evidence/ai-combat-benchmark-100k-v4-progress.json`, preservando seeds 2026–2211. Não modificar scripts/regras/conteúdo hashados.
- Próxima lacuna após retomada do benchmark: continuar `arena.vertical_slice` e a cobertura visual/estados da seção 12 do `PROJECT_SPEC.md`; manter GATE-02/03/08 abertos até evidência integral.

Atualização da retomada do benchmark v4: o import foi concluído e os 11 hashes conferidos. Seed 2212 passou no mesmo manifesto (432/432); seed 2213 passou em 64,842 s. Estado: 81.216/100.000, 188 lotes, zero timeouts. Runner contínuo ativo; consultar manifesto antes de retomar ou alterar qualquer fonte.
Último monitoramento: seed 2214 completou; manifesto v4 marca 81.648/100.000, 189 lotes, zero timeouts. Processo Python PID 468512 continua ativo (Godot por lote muda de PID); usar contagem e seed do manifesto como fonte de verdade.


## Retomada — Settings no menu principal

- `phase1.main_menu_sound_controls_settings_v1` concluída como integração de som e controles: smoke principal passou, as 17 ações aparecem, Escape cancela remapeamento, e capturas OpenGL da entrada/hub/rolagem foram revisadas em `.agent/checkpoints/0144-main-menu-settings-controls.md`. Configuração persistida do usuário não foi resetada. Acessibilidade global e demais páginas seção 34 seguem pendentes.
- Benchmark v4 no último sync: 82.944/100.000, 192 lotes, zero timeout, seed 2217. Processo Python PID 468512 segue ativo. As 11 entradas hashadas conferiram após import; consultar sempre o manifesto para contagem atual. Próxima continuidade: manter benchmark, então completar relatório 100k e seguir a cobertura visual de `arena.vertical_slice` sem reduzir escopo.
A execução anterior do benchmark terminou com SIGTERM após registrar seed 2217. Não foi descartado dado: o manifesto segue 82.944/100.000, 192 lotes íntegros e zero timeout. Rehash dos 11 inputs passou e o runner foi reiniciado com o mesmo manifesto; nova sessão iniciada em 2026-12-05, seed esperado 2218. Confirmar PID e manifesto na próxima retomada.


## Retomada — contact sheet de animações do roster-base

- `quality.animation_roster_contact_sheet_v1` concluída; `make animation-contact-sheet` repetido gerou hash idêntico em duas execuções. Contact sheet 4×4 e manifesto dos 16 hashes em `.agent/evidence/animation-roster-contact-sheet-v1.png/json`; inspeção panorâmica revisada. Não cobre todo o roster nem todos os estados da seção 12.
- Benchmark v4 havia concluído seed 2218 na última leitura (83.376/100.000, 193 lotes, zero timeout), com processo ainda ativo no handle 95644; conferir o manifesto `.agent/evidence/ai-combat-benchmark-100k-v4-progress.json` e PID antes de atualizar estado ou retomar. As 11 entradas congeladas permanecem imutáveis.
A sessão retomada recebeu SIGTERM após os seeds 2219–2220. Manifesto continua íntegro: 84.240/100.000, 195 lotes completos, zero timeout. Revalidei os 11 hashes congelados. Retomar mesmo arquivo em invocações limitadas a um lote, começando pelo seed 2221; cada lote concluído é salvo atomicamente.
Lotes 2221–2223 foram salvos no manifesto, elevando v4 para 85.536/100.000, zero timeout. Execução agora usa um loop de três invocações `--batch-limit 1` (cada lote é processo curto e manifesto persistente) para contornar SIGTERM em sessão longa. Rodada atual ativa; consultar PID e manifesto.
Última rodada curta encerrou normalmente nos seeds 2224–2226; estado validado do manifesto 86.832/100.000, 201 lotes, zero timeout. Runner de 3 lotes ativo desde seed 2227 (handle 10494, conferir PID vivo).
Rodada seguinte completou seeds 2227–2229, total 88.128/100.000, 204 lotes e zero timeouts. Runner bounded ativo desde seed 2230 (handle 86002; validar PID/manifeste). Contato-sheet segue byte-reprodutível; script agora inclui apenas entradas marcadas runtime-integrated e hash da proveniência canônica no sidecar.
Última rodada completou 2230–2232; manifesto em 89.424/100.000, 207 lotes completos, zero timeout. Nova rodada de até três lotes ativa no seed 2233 (handle 66624); usar manifesto como verdade.
Após o último checkpoint, seed 2233 foi salvo; v4 está em 89.856/100.000 (208 lotes, zero timeout), seed 2234 em execução. PIDs atualizados pela inspeção direta: runner Python 473457, Godot 473458, loop parent 473082 (handle 66624).
Lotes 2233–2235 foram persistidos; manifesto v4 agora 90.720/100.000, 210 lotes completos, zero timeouts. Nova rodada curta ativa no seed 2236, handle 55582.
Benchmark v4: seeds 2236–2238 persistidos, 92.016/100.000, 213 lotes completos e zero timeout. Runner de três lotes ativo desde seed 2239 (handle 59140; confirmar PIDs/manifesto ao retomar).
Benchmark v4 após seeds 2239–2241: 93.312/100.000, 216 lotes íntegros, zero timeout. Runner de três invocações curtas ativo desde o seed 2242; sessão 55243.
Manifesto AI benchmark v4 em 94.608/100.000, 219 lotes completos, zero timeout; seeds 2242–2244 recém-persistidos. Runner bounded ativo desde seed 2245 (handle 38471).
Benchmark v4: 95.904/100.000, 222 lotes completos, zero timeout; seeds 2245–2247 persistidos. Dez lotes ainda são necessários para atingir >=100k. Runner bounded ativo a partir do seed 2248 (handle 52203).
V4 em 97.200/100.000, 225 lotes completos, zero timeout; seeds 2248–2250 persistidos. Restam sete lotes para >=100k. Nova rodada curta ativa desde seed 2251, handle 34001.
Benchmark v4 em 98.496/100.000, 228 lotes íntegros e zero timeout; seeds 2251–2253 persistidos. Quatro lotes restantes para cruzar o mínimo; runner ativo a partir do seed 2254 (handle 79966).
Benchmark v4 em 99.792/100.000, 231 lotes válidos, zero timeout; último lote concluído seed 2256. Um lote de 432 resolve o limiar (100.224). Execução final ativa no seed 2257, sessão 77844; confirmar saída e manifesto antes de gerar relatório final.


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

## Retomada — unidade 0153

- `arena.local_p2_jump_v1` concluída. P2 salta com `O` nos modos locais usando a física do perfil por espécie; altura/velocidade/gravidade/aterrissagem entram no registro primário e no hash determinístico. A animação distingue subida, queda e aterrissagem, a sombra encolhe e o P1 considera a altura do alvo.
- `team_arena_smoke` e `make test` passaram. O smoke do lobby teve uma corrida no harness, corrigida para aguardar a contagem autoritativa de ações executadas, e passou três vezes seguidas.
- A próxima tarefa permanece `arena.multifighter_modes`, avançando a matriz da seção 14. Capturas específicas de P2, validação audiovisual integral e GATE-08 seguem pendentes. Ver `.agent/evidence/local-p2-jump-v1.md`.


## 2026-12-05 — Salto defensivo da IA local

- A IA adversária salta ao detectar um ataque próximo prestes a impactar nos modos locais de arena Casual/Free e exibição. A decisão usa estado determinístico por combatente, perfil de salto por espécie e cooldown; hitbox aérea, sombra, animação e hash acompanham a altura.
- A política permanece desativada para AI-only e Competitive Trial, preservando os benchmarks anteriores. `team_arena_smoke` cobriu a decisão, trajetória, aterrissagem e hash. A unidade e o Goal continuam ativos; a matriz de modos e GATE-08 permanecem abertos.

- Build Actions para `b3dff5e` publicada e checksum verificado: run `47566889699`, `.agent/evidence/github-actions-build-0155.md`.


## Retomada — unidade 0156

- `arena.local_support_ai_jump_v1` concluída. Aliados de IA dos times locais mistos saltam de forma determinística quando um ataque primário está próximo do impacto. A física segue o perfil da espécie, a altura afeta hurtbox/visual/sombra, cooldown e arco entram no hash, e AI-only/Competitive Trial preservam suas políticas.
- `team_arena_smoke`, `make test` e `make smoke-linux-debug` passaram; o build local Linux/X11 de 101584800 bytes tem SHA-256 `0b78790d0125957b5adeee6dff20604624bbc8a9d9e0fad2e424fd7b6c912c2c`. Evidência `.agent/evidence/local-support-ai-jump-v1.md`.
- A próxima ação autorizada é enviar esta versão compilável à `main` do GitHub e conferir a execução Actions, artefato, checksum e manifesto. Em seguida, continuar `arena.multifighter_modes`; a matriz integral, GATE-08 e o Goal seguem abertos. Checkpoint `.agent/checkpoints/0156-local-support-ai-jump.md`.


## Retomada — build Actions 0157

- O commit compilável `e44a6cf653e946729f649a85b2afcb6a67ccae09` está publicado em `main`; Actions run `47569425110` passou em export Linux/X11, smoke headless/OpenGL, manifesto, checksum e upload. Artefato verificado: 101584800 bytes, SHA-256 `30cfb025b91dd5770928d7289d1ad762b0d9e1c8a1d6e6aeda4728e0ffb3a7e6`, disponível em `build/actions-47569425110/` por 30 dias no GitHub. Evidência `.agent/evidence/github-actions-build-0156.md`.
- Próxima unidade permanece `arena.multifighter_modes`. A matriz completa, GATE-08 e o Goal Anima Wilds 1.0 continuam abertos; não declarar conclusão global.


## Retomada — unidade 0158

- `_reset_match()` agora limpa o salto defensivo dos aliados dos dois times locais, incluindo altura, velocidade, aterrissagem e cooldown. O smoke força saltos azul/vermelho e confirma rematch com slots, pose e spawns restaurados.
- `team_arena_smoke` e `make test` passaram; logs `.agent/logs/local-support-ai-jump-reset.log` e `.agent/logs/make-test-support-reset-0158.log`. Evidência `.agent/evidence/local-support-ai-jump-reset-v1.md`.
- Próxima ação: publicar esta correção no GitHub Actions e verificar a build. `arena.multifighter_modes`, GATE-08 e o Goal 1.0 continuam abertos. Checkpoint `.agent/checkpoints/0158-local-support-jump-reset.md`.


## Retomada — build Actions 0159

- O reset do salto dos apoios está compilado no commit `48321be0fec55bd6f6e461d84cdc214de2e23ca5`. Actions run `47570439975` passou em export, smokes headless/OpenGL, manifesto, checksum e upload. Binário baixado e verificado: 101585168 bytes, SHA-256 `edd1301055dff79ee34d366f8708d2a8f4962049d8d59cbdeba72262aadeb30d`; executável principal em `build/anima-wilds-linux-debug.x86_64`.
- Evidência `.agent/evidence/github-actions-build-0158.md`. Próxima tarefa: continuar `arena.multifighter_modes`; GATE-08 e o Goal permanecem abertos.

## Retomada — unidade 0160

- A IA local agora escapa de um golpe terrestre em Casual: decisão antecipada, hurtbox compacta em voo e impacto resolvido sem dano. O smoke executa o cenário real; `make test` integral passou. Evidência `.agent/evidence/local-ai-jump-melee-evasion-v1.md`.
- Próxima ação: publicar no GitHub Actions e conferir executável, checksum e manifesto. A matriz da seção 14, GATE-08 e o Goal 1.0 seguem abertos.

## Retomada — build Actions 0161

- A correção de evasão IA foi compilada na `main` pelo run 47572085557 e todos os checks de exportação e runtime empacotado passaram. Artefato baixado: 101586016 bytes, SHA-256 `0c1d2cf65026a920df89df12df1697744f1d283e391f366dd2f0ccdfd519d077`; build debug local em `build/anima-wilds-linux-debug.x86_64`. Evidência `.agent/evidence/github-actions-build-0160.md`.
- Próxima ação: retomar `arena.multifighter_modes` e os requisitos restantes da seção 14. GATE-08 e o Goal 1.0 continuam abertos.

## Retomada — unidade 0162

- A ordenação do matchmaking Casual tem cinco fixtures determinísticos cobrindo faixas de nível/equipamento, poder, desempate e fallback. `arena_ruleset_smoke`, suíte `make test` integral e validadores passaram. Evidências `.agent/evidence/casual-matchmaking-order-matrix-v1.md` e `.agent/evidence/casual-matchmaking-order-matrix-v1.json`.
- Próxima ação: enviar para GitHub Actions e verificar executável, manifesto e checksum. O diagnóstico não aprova equilíbrio global. A matriz de modos, GATE-08 e Goal 1.0 continuam abertos.

## Retomada — build Actions 0163

- O smoke Casual de cinco cenários e `make test` integral passaram; Actions run `47573504076` compilou o commit `53b411100854b1a2ea97019d6c20a55b70e3b60e`. Artefato baixado: 101588512 bytes, SHA-256 `bed9b63db91f42d9ce12dec695aa624baab9d6b95bff1c2d271f958634fb80d1`, disponível localmente em `build/anima-wilds-linux-debug.x86_64`.
- Próxima ação: seguir a seção 14. A matriz não fecha Casual/Free, `arena.multifighter_modes`, GATE-08 ou Goal 1.0.

## Retomada — unidade 0164

- Guardas internos impedem entrada em Casual/Free durante duelo local P1/P2; seleção permanece em Exhibition, sem abrir o aviso Free. Smoke focado e `make test` integral passaram. Evidência `.agent/evidence/casual-local-duel-transition-v1.md`.
- Próxima ação: compilar na GitHub Actions e verificar o pacote; depois continuar a seção 14. Goal e GATE-08 seguem abertos.

## Retomada — build Actions 0165

- A guarda de transições Casual/Free durante duelo local foi compilada no run `47574883238`. Artefato baixado: 101589424 bytes; SHA-256 `08ec36a74ff74991227f768a2511fec373d90653f106da039179907cdfdd9d39`; executável em `build/anima-wilds-linux-debug.x86_64`.
- Próxima ação: avançar os requisitos restantes da seção 14. A matriz completa, GATE-08 e Goal 1.0 seguem abertos.

## Retomada — unidade 0166

- `_on_tournament_button_pressed`, `_start_local_tournament`, `_on_competitive_trial_button_pressed` e `_start_competitive_trial` rejeitam chamadas diretas durante duelo local P1/P2. O smoke confirmou ausência de estado de torneio/Trial ou popup; nenhuma gravação de torneio foi criada.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/local-duel-competitive-mode-isolation-v1.md` e logs `.agent/logs/casual-local-duel-transition-v2.log`, `.agent/logs/make-test-local-duel-modes-v1.log`.
- Próxima ação: publicar pela GitHub Actions e verificar executável/checksum; continuar `arena.multifighter_modes`. GATE-08 e Goal 1.0 permanecem abertos.

## Retomada — build Actions 0167

- O isolamento competitivo em duelo local está compilado em `e6a3ab1`; Actions run `47576210588` passou exportação e smokes empacotados. SHA-256 da build `98c163be12f64243c23e2c9d822e1876222bdbe065115be8481209714d06302c` (101589632 bytes). Evidência `.agent/evidence/github-actions-build-0166.md`.
- Próxima unidade: continuar requisitos restantes de `arena.multifighter_modes`, especialmente aceitação Casual/Free e seção 14; GATE-08 e Goal permanecem abertos.

## Retomada — unidade 0168

- `_start_competitive_trial()` rejeita modo diferente de Exhibition. O smoke verificou chamadas diretas em Casual e Free sem alterar regraset, hash ou ativar Trial; `make test` integral passou.
- Próxima ação: publicar build via Actions e avançar `arena.competitive_casual_free_modes` e a seção 14. Evidência `.agent/evidence/casual-free-competitive-entry-guard-v1.md`; GATE-08 e Goal permanecem abertos.

## Retomada — build Actions 0169

- A entrada direta de Competitive Trial em Casual/Free foi compilada em `2ce9ba0`; Actions run `47577188672` exportou e smoke-testou o pacote. SHA-256: `40d8a4ac18ce8180788bbe860681757dd5e2989f9f470da24f7c9fdd67cb2da5` (101589536 bytes). Evidência `.agent/evidence/github-actions-build-0168.md`.
- Próxima unidade: continuar `arena.competitive_casual_free_modes` e a matriz `arena.multifighter_modes`. GATE-08 e Goal 1.0 permanecem abertos.

## Retomada — unidade 0170

- A matriz local de entradas verifica em Casual e Free handlers/starters de torneio e Competitive Trial; transições diretas são inertes e conservam o hash. `arena_ruleset_smoke` e `make test` integral passaram.
- Evidência `.agent/evidence/casual-free-entrypoint-transition-matrix-v1.md`; próxima ação é Actions e continuação de `arena.competitive_casual_free_modes`/`arena.multifighter_modes`. GATE-08 e Goal permanecem abertos.

## Retomada — build Actions 0171

- Actions run `47577989981` exportou e smoke-testou o commit `6477faa`; artefato Linux/X11 verificado, SHA-256 `78fc4d0e3b200c2ce05cb8fee228b920e587f308337f84a36c6542d1bc12f566` (101589872 bytes). Evidência `.agent/evidence/github-actions-build-0170.md`.
- Continuar `arena.competitive_casual_free_modes` e `arena.multifighter_modes`; Goal ativo e GATE-08 aberto.

## Retomada — unidade 0172

- Setters de modos alternativos recusam chamadas durante Casual/Free; as entradas testadas não alteram flags nem hash. `arena_ruleset_smoke` e `make test` integral passaram.
- Próxima ação: build Actions e continuação de `arena.competitive_casual_free_modes`/`arena.multifighter_modes`. Evidência `.agent/evidence/casual-free-alternative-mode-starter-guards-v1.md`; Goal e GATE-08 abertos.

## Retomada — build Actions 0173

- A proteção dos setters de modo Casual/Free está compilada no commit `45d127f`; run Actions `47578799196` aprovou export e smokes. SHA-256 da build `2ac3fa0d7ee3ab579a3f11ecc3e9b7086f490fe67300279f784fc3c615daa3c3` (101590624 bytes).
- Continuar `arena.competitive_casual_free_modes` e `arena.multifighter_modes`; GATE-08 e Goal 1.0 permanecem abertos.

## Retomada — unidade 0174

- O prompt Free passou a ser obrigatório também contra chamadas internas diretas; teste cobre cancelamento, confirmação sem prompt, confirmação real e replay do start. `make test` integral passou.
- Próxima ação: Actions e continuação de Casual/Free/section 14. Evidência `.agent/evidence/free-arena-confirmation-entry-guard-v1.md`; Goal e GATE-08 seguem abertos.

## Retomada — build Actions 0175

- A entrada Free agora exige confirmação explícita. Run `47579533450` aprovou export e smokes; SHA-256 `16d79863206f5b414075640df03ee33ac68effaafaf569669d8f3f0dc7273dd4` (101591408 bytes). Evidência `.agent/evidence/github-actions-build-0174.md`.
- Continuar `arena.competitive_casual_free_modes` e `arena.multifighter_modes`; GATE-08 e Goal 1.0 seguem abertos.

## Retomada — unidade 0176

- Seletor Exhibition/Casual/Free segue acessível em Casual/Free; smoke confirmou saída normal e roster canônico restaurado, sem reativar o controle manualmente. `make test` integral passou.
- Próxima ação: Actions e continuação de Casual/Free/section 14. Evidência `.agent/evidence/casual-free-exhibition-ui-exit-v1.md`; Goal e GATE-08 ativos.

## Retomada — build Actions 0177

- O seletor de modos continua disponível em Casual e Free, permitindo restaurar Exhibition. Build Actions `47580267244` passou; SHA-256 `2cd8c4847e4fb1f6e96342b80c59ac517a7d9623af04cec349ea955dc74bd891` (101591408 bytes). Evidência `.agent/evidence/github-actions-build-0176.md`.
- Continuar `arena.competitive_casual_free_modes` e `arena.multifighter_modes`; GATE-08 e Goal 1.0 abertos.

## Retomada — unidade 0178

- `arena_ruleset_smoke` confirmou persistência de `matches +1`, `wins +1` e `125 XP` em vitória Casual engajada, com nível preservado ao reentrar. Suíte `make test` integral passou.
- Evidência `.agent/evidence/casual-match-reward-persistence-v1.md`; build Actions desta alteração ainda precisa ser compilada e verificada.
- Próxima ação: publicar pelo GitHub Actions e continuar os critérios restantes de Casual/Free e seção 14. GATE-08 e Goal permanecem ativos.

## Retomada — build Actions 0179

- Run `47581282535` compilou e smoke-testou o commit `938b0ea`. Artifact baixado: 101592000 bytes, SHA-256 `0f4a7b25514a09cbb69111425ed176ba2bfb815bd1b606f2f1d323d0e25f2fa7`.
- Uma build canônica em `build/anima-wilds-linux-debug.x86_64`, checksum e manifesto. Evidência `.agent/evidence/github-actions-build-0178.md`.
- Próxima ação: continuar Casual/Free e critérios da seção 14, mantendo GATE-08 e Goal ativos.

## Retomada — unidade 0180

- Entrada do jogador confirmada nos dois regrasets: `move_right` altera a posição e `light` inicia ataque. Reset Casual limpa estado transitório; smoke focal e `make test` integral passaram.
- Evidência `.agent/evidence/casual-free-player-input-routing-v1.md`; próxima ação é Actions e continuação de Casual/Free/seção 14. Goal e GATE-08 seguem abertos.

## Retomada — build Actions 0181

- Run `47582456560` compilou e smoke-testou o commit `2cf7bd0`. Artefato baixado: 101593056 bytes, SHA-256 `43393319d6d45ebb9d6ba7ee078c17865dcdc294d280a470b7420b5ba7b54355`.
- Uma build canônica local em `build/anima-wilds-linux-debug.x86_64`; evidência `.agent/evidence/github-actions-build-0180.md`.
- Continuar os critérios restantes Casual/Free e seção 14; Goal e GATE-08 seguem abertos.

## Retomada — unidade 0182

- O laboratório v5 substituiu seis confrontos fixos por amostragem reprodutível de toda a matriz de pares classe×elemento e todos os pares de fusões. O agregador agora registra taxas por loadout classe×elemento e o analisador exige cobertura total com hashes válidos.
- Dois batches smoke: 864/864 completos, zero timeouts; `tests/ai_combat_benchmark_unit.py` passou. Evidência `.agent/evidence/ai-combat-benchmark-v5-sampler-smoke.md`.
- A coleta de 100k está ativa em `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json`; continuar monitorando/retomando o manifesto, então gerar e revisar o relatório v5. Não fechar GATE-07, combat_lab ou Goal 1.0 sem análise causal e outros critérios.

## Retomada — build Actions 0183

- Run `47585556118` passou para o sampler v5 e commit `db5f113`. Executável Linux/X11 baixado: 101593712 bytes, SHA-256 `eb77741404253fd9748ba23b3cd0b540b5ff314573d08f5b260e66262872c7ae`; build canônica única em `build/`.
- Evidência `.agent/evidence/github-actions-build-0182.md`. Coleta 100k v5 segue no manifesto; aguardar completude, confirmar cobertura/hash e fazer análise causal sem fechar GATE-07 prematuramente.

## Retomada — checkpoint 0184

- `phase1.main_menu_full_access` foi fechado com o smoke da suíte completa e acesso testado a todas as rotas da seção 34. Evidência `.agent/evidence/main-menu-section34-access-v1.md`; checkpoint 0184.
- Isso cobre navegação do menu, não interfaces internas de cada sistema. Continuar o benchmark v5 em `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json`; GATE-07, GATE-08 e Goal 1.0 seguem ativos.

## Retomada — checkpoint 0185 Android

- Pedido ativo: build Android no GitHub Actions e novo Release com APK. Preset arm64, script de template e job de export/validação já preparados; shell/YAML passaram validação local.
- Criar `v0.1.0-alpha.1` como pre-release após APK Actions passar e seu package, assinatura e checksum serem verificados. Build debug usa chave efêmera, não é pacote Play Store.
- Coleta de combate v5 também segue ativa em `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json`; seus 11 hashes congelados permanecem sem alteração.

## Retomada — checkpoint 0186 Android

- Run `47589062558`: Linux passou; Android export falhou na validação inicial do keystore. Log indicou o nome de variável incompatível com Godot; alterado para `GODOT_ANDROID_KEYSTORE_DEBUG_PASSWORD`.
- Repetir no Actions. Publicar Release apenas depois de validar APK, assinatura, identificador do pacote e checksum.

## Retomada — checkpoint 0187 Android

- Run `47589258485`: keystore passou, export ainda bloqueado pelo import de ETC2/ASTC desabilitado. Essa condição está documentada pelo código Godot 4.6.1.
- Habilitado `rendering/textures/vram_compression/import_etc2_astc=true` para produzir variantes móveis de textura. Nova execução Actions pendente; APK ainda não publicado.

## Retomada — checkpoint 0188 Android

- Run `47589595788` exportou e assinou o APK, mas o checker parou corretamente ao detectar ícone de projeto ausente. `project.godot` agora aponta para a arte Ember Fox já existente.
- Reexecutar Actions, baixar o APK após sucesso, verificar checksum e publicar `v0.1.0-alpha.1` como pre-release.

## Retomada — checkpoint 0189 Android

- Actions run `47590418923` aprovou export/smoke Linux, export APK Android e publicação. `v0.1.0-alpha.1` contém APK arm64, checksum e manifesto; arquivo baixado passou SHA/ZIP e Actions verificou pacote/assinatura.
- Release: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.1. Build de teste debug com chave efêmera, não validada em dispositivo.
- Unidade Android encerrada; tarefa ativa voltou ao benchmark v5 de 100k no manifesto `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json`. Concluir análise e replay; remover `.godot`, `__pycache__` e diretórios temporários depois da coleta. GATE-07 e Goal 1.0 seguem abertos.

## Retomada — checkpoint 0190 Android prioritário

- O proprietário definiu Android como foco exclusivo a partir daqui. O Goal único continua Anima Wilds 1.0; o novo adendo prioritário exige landscape, menus legíveis/tocáveis em telas pequenas, direcional no canto inferior direito, botões de comando no inferior esquerdo e feedback háptico breve/sutil em hardware compatível.
- O setting de orientação paisagem já existe; adaptação de menus/toque e controles ainda pendentes. Próxima unidade: `android.landscape_small_screen_ui_v1`; depois `android.virtual_controls_haptics_v1`. Builds Android compiláveis seguem pelo Actions.
- Benchmark v5 fora do escopo foi parado no último lote: 130 seeds/56.160 partidas completas, manifesto `.agent/evidence/ai-combat-benchmark-100k-v5-progress.json` preservado para retomada.

## Retomada — checkpoint 0191 Android landscape e toque

- Implementadas e verificadas localmente as prioridades do proprietário: landscape, menus adaptados a 800×360, direcional virtual inferior direito, comandos inferiores esquerdos, multitouch/diagonal e pulso háptico curto em Android compatível.
- `make test`, Android UI smoke, touch controls smoke e Actions run `47595248898` passaram. Release alpha `v0.1.0-alpha.2`: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.2; APK arm64 57,811,763 bytes, SHA-256 `035e93d2e9e1710d1c82cc1d85ce73fb7c397077bc2b5d9daf7174ba671c08e6`. Dispositivo físico não testado.
- Trabalho segue exclusivamente Android. Próxima unidade `android.mobile_screen_coverage_v1`: revisar demais telas e fluxos em landscape pequeno. Benchmark v5 continua pausado em 130 seeds/56.160 partidas com manifesto preservado.

## Retomada — checkpoint 0192 / Android alpha3

- Cobertura de menus, configurações, suporte, confirmação, seleção, arena e safe-area verificada em 800×360/720×320. Botão de fechamento do som é tocável, alvos remapeáveis têm 44 px e painel da arena se reposiciona para alturas curtas. Smokes focados Godot 4.6.1 passam; `make test` passou antes da última extensão de resize e regressões afetadas passaram depois.
- Actions run `47597984198` publicou [alpha `v0.1.0-alpha.3`](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.3). APK 57.820.158 bytes; SHA-256 `7299b8c0be0500126db2cc6523090fb917f3c0d43a1bdeea159c09ce8cd63ae5`; checksum e ZIP passam. Sem teste em aparelho real.
- Próxima unidade ativa: `android.in_game_pause_navigation_v1`. O projeto não tinha pause menu; implementar painel touch-first com retomar/voltar e suporte ao Back Android sem bloquear o overlay de pausa.

## Retomada — checkpoint 0193 Android pausa e navegação

- Implementado painel de pausa touch-first com Resume/Return to Menu, overlay processável durante pause, liberação de ações e Back/Escape Android. Smoke focal Godot 4.6.1 passa em arena, exploração, minigame, safe areas pequenas e preservação de perfil; regressões de controles e cobertura mobile passaram.
- Actions build/export e publicação Android alpha4 são o passo de distribuição em andamento. A próxima unidade é a prioridade visual adicionada pelo proprietário: auditoria e vertical slice de animações com quadros de sprites realmente diferentes e texturas de maior qualidade em tela Android landscape. `PROJECT_SPEC.md` já exige direção premium, avaliação visual e animação híbrida nas seções 7, 9 e 12; atender a prioridade exige corrigir o gap, sem declarar o goal visual satisfeito por causa da entrada.

## Retomada — checkpoint 0194 / alpha4

- Pause/navigation v1 concluída e release alpha `v0.1.0-alpha.4` publicada após Actions run `47599463778` e `47599611134`: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.4. APK baixado: 57.828.541 bytes, SHA-256 `9c90e82ed848e6feaaeb287b2a75413e009cc96883ceb5fd7075bf706ebcdffe`; checksum e ZIP aprovados. APK é debug de teste; não foi verificada em handset.
- Tarefa prioritária atual: `android.creature_sprite_frame_art_v1`. A inspeção de sprites/quadros distintos e texturas fracas precisa virar uma vertical slice frame-based, legível em Android landscape e fiel às seções 7/9/12 da especificação. Goal nativo permanece ativo e os gates globais ainda não estão concluídos.

## Retomada — checkpoint 0195 / prioridade visual Android

- O review da arena encontrou MOVE/RUN em um único frame, com movimento expresso por transforms. Foi adicionado um strip Ember Fox com quatro poses/contornos distintos e adapter de frame. `arena_attack_visual_smoke`, `arena_smoke`, smokes Android de controles, tela pequena, pause e áudio passaram; screenshot gameplay 800×360 está em `.agent/evidence/android-ember-fox-run-cycle-800x360.png`.
- A tarefa `android.creature_sprite_frame_art_v1` está em progresso. Esta fatia não resolve os outros 3 animais e estados exigidos; comparar a captura no celular não foi possível porque não há handset físico. A próxima compilação APK deve sair pelo GitHub Actions como alpha5.


## 2026-12-06 — Estado atual Android

Alpha11 é o último release público (v0.1.0-alpha.11). O trabalho alpha12 adiciona ciclos idle reais para quatro espécies, com capturas revisadas em `.agent/evidence/android-idle-animation-quality-alpha12.md`; assets passam validação e o smoke de captura assegura isolamento do hash de simulação. Próximo passo: enviar a alteração e publicar alpha12 via GitHub Actions. A prioridade visual total continua em aberto para demais estados/famílias e melhoria de texturas; manter a task e o Goal ativos.


## 2026-12-06 — Android alpha12 publicado

Release `v0.1.0-alpha.12`: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.12. Actions 47617337991 (push) e 47617476350 (export/release) passaram; APK arm64 baixado, checksum e ZIP conferidos. Evidência e lacunas em `.agent/evidence/android-release-v0.1.0-alpha.12.md`; checkpoint 0210. O Goal/task seguem ativos: os novos ciclos idle cobrem quatro espécies, mas ações prioritárias restantes, texturas e teste físico ainda não estão concluídos.


## 2026-12-06 — Ataques pesados alpha13 em validação

Trabalho após alpha12 adiciona strips exclusivos de heavy attack para as quatro espécies-base. Smoke de frame/determinismo e capturas 800×360 passaram; assets/proveniência validam 48 estados integrados. Aguardando push e publicação APK pelo GitHub Actions como `v0.1.0-alpha.13`. Ver `.agent/evidence/android-heavy-attack-animation-alpha13.md`; demais estados, texturas e teste físico permanecem pendentes.


## 2026-12-06 — Android alpha13 publicado

`v0.1.0-alpha.13` está publicado: https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.13. Actions 47619278411 e 47619437583 passaram; APK arm64 baixado, checksum/ZIP verificados. Evidência em `.agent/evidence/android-release-v0.1.0-alpha.13.md`, checkpoint 0212. Quatro ataques pesados têm quadros específicos por espécie; o Goal segue ativo para completar os demais estados, famílias, texturas e validação física Android.


## 2026-12-06 — Retomada alpha14

O estado LAND agora usa quatro quadros desenhados e específicos para cada uma das quatro espécies-base; ver `.agent/evidence/android-landing-animation-alpha14.md`. Validação de assets, contato 13×4, smoke de animação e 16 capturas Android landscape 800×360 passaram localmente, com hashes determinísticos preservados. Próximo: commit/push, deixar GitHub Actions compilar, corrigir/repetir se falhar, executar workflow de publicação `v0.1.0-alpha.14`, baixar e verificar APK/SHA/ZIP e manter artefatos locais. Goal permanece ativo: texturas, mais estados/telas/famílias e validação física ainda não estão concluídos.


Alpha14 publicado e validado: `.agent/evidence/android-release-v0.1.0-alpha.14.md`; APK arm64 mantido em `build/`, SHA/ZIP conferidos. Retomar com audit prioritário de texturas procedurais e próximo conjunto de estados/telas Android previsto pela §12, mantendo os requisitos landscape/touch/pause e o goal ativo.


Alpha15: cenário Rootstone texturizado, captura Android exata de 800×360, processador/proveniência e smokes locais prontos. Próximo passo imediato: commit/push, Actions export, corrigir/repetir se necessário, release `v0.1.0-alpha.15`, validar APK/SHA/ZIP e manter build local. Depois seguir audit de texturas dos demais modos/telas e lacunas da §12; goal permanece ativo. Capturas LAND alpha14 foram corrigidas para dimensões reais; ver `.agent/evidence/android-landing-animation-alpha14.md`.


Alpha15 publicado e verificado: `.agent/evidence/android-release-v0.1.0-alpha.15.md`; APK local em `build/`. Próximo objetivo de maior prioridade: continuar auditoria de texturas procedurais e cenários/modes Android além da arena; depois ampliar quadros nos estados/famílias em aberto da §12. As capturas LAND agora são realmente 800×360. Goal continua ativo.

Alpha16 em andamento: corrida e idle quadro a quadro integrados à exploração para quatro espécies-base. `exploration_smoke` passa e as capturas OpenGL em 800×360 foram revisadas: `.agent/evidence/android-exploration-run-frames-alpha16.md`. Próximo: revisar a evidência, atualizar checkpoint, enviar código e deixar o Actions compilar/publicar `v0.1.0-alpha.16`; conferir APK/SHA/ZIP. Goal permanece ativo: frames são pouco perceptíveis em enquadramento completo e ainda faltam formas evoluídas, ações/famílias/modos, texturas adicionais e validação física.

Alpha16 publicada e verificada: `.agent/evidence/android-release-v0.1.0-alpha.16.md`; APK local em `build/`. Próxima unidade: melhorar leitura dos quadros de corrida em escala de celular e seguir pela matriz de estados/anatomias de `PROJECT_SPEC.md`, auditando texturas processuais em outros modos/telas. Capturas mostram o sprite pequeno no enquadramento total. Formas evoluídas e teste físico permanecem pendentes; Goal Android-only ativo.

Alpha18 em validação local: fundo da Corrida Aquática agora usa arte original texturizada 640×360 com proveniência. Smokes aquatic background/race, import Godot e validator passam; captura runtime 800×360 revisada. Evidência: `.agent/evidence/android-aquatic-race-texture-alpha18.md`. Próximo: commit/push, build e Release APK alpha18 via Actions, validar o pacote; depois priorizar quadros de nado e outras lacunas de `PROJECT_SPEC.md`. Goal Android-only ativo.

Alpha19 publicado e verificado: ciclos aquáticos de quatro quadros específicos por espécie estão integrados para os quatro animais-base, jogador e rival lontra. Capturas OpenGL 800×360 revisadas em `.agent/evidence/android-aquatic-swim-animation-alpha19.md`; raposa/lontra/besouro leem bem e as poses do texugo precisam de maior diferença. Os smokes aquáticos e `tools/validate_assets.py` passam. Release `v0.1.0-alpha.19`: `.agent/evidence/android-release-v0.1.0-alpha.19.md`; APK mais recente em `build/` com checksum verificado. O gate visual global §12 continua aberto. Próxima prioridade: continuar auditoria de quadros/texturas dos estados e modos restantes, começando pelo contraste das poses do texugo e revisando `PROJECT_SPEC.md`.

Atualização alpha20: o nado do texugo recebeu strip v2 com patas mais separadas; quatro capturas 800×360 e smokes focados passam. Evidência `.agent/evidence/android-moss-badger-swim-frames-alpha20.md`. Próximo passo: push, Action de export, release `v0.1.0-alpha.20`, baixar/conferir checksum, assinatura (na CI), ZIP e texturas; remover caches e manter só APK/checksum/manifesto atual. Meta global Android/§12 segue ativa.

Alpha20 publicada: `.agent/evidence/android-release-v0.1.0-alpha.20.md`. APK local `build/anima-wilds-android-debug.apk` é o mais recente e passou SHA/ZIP; Actions confirmou assinatura/pacote. Caches temporários serão removidos após o registro. Continue auditoria abrangente §12 Android pelo task `android.animation_texture_audit_v2`.

Alpha21 em preparação: quatro ciclos de voo específicos para cada espécie-base e fundo de vale texturizado agora integram o circuito aéreo. Revisão OpenGL 800×360 e validação visual registradas em `.agent/evidence/android-aerial-flight-animation-alpha21.md`; smoke de corrida/animação e provenance passam. Publicado como `v0.1.0-alpha.21`; APK do Actions verificado com checksum/ZIP, strips e fundo presentes, folhas brutas excluídas. Registro `.agent/evidence/android-release-v0.1.0-alpha.21.md`. Próximo: continuar o Goal Android-only e a auditoria global `PROJECT_SPEC.md`; caches locais ficam limpos.

## Retomada — checkpoint 0228 / Android alpha22

- Trilha de obstáculos usa quadros variados para sete estados e quatro espécies-base; fundo com textura e quatro objetos foram integrados. Capturas Mesa OpenGL exatas em 640×360 e revisão HUD estão em `.agent/evidence/android-obstacle-course-animation-alpha22.md`. Smoke do percurso e `tools/validate_assets.py` passam.
- Próximo: criar checkpoint commit, push e publicar `v0.1.0-alpha.22` pelo GitHub Actions; corrigir/repetir falhas, baixar e verificar APK/ZIP/SHA/recursos, atualizar release e limpar caches. Continuar a auditoria aberta de `PROJECT_SPEC.md` §12; formas evoluídas, muitos estados de combate, texturas e validação em handset faltam.

## Retomada — Android alpha22 publicada

- Release `v0.1.0-alpha.22` está publicada; Actions `47638562334` e `47638714330` passaram. APK arm64 em `build/` com SHA/manifesto; assinatura, package ID, ZIP, recursos dos obstáculos e exclusão das folhas brutas foram conferidos. Evidência `.agent/evidence/android-release-v0.1.0-alpha.22.md`.
- Próxima prioridade continua a auditoria global `PROJECT_SPEC.md` §12: ampliar quadros por espécie/forma/estado nos modos apropriados, elevar texturas simples e manter revisão em resolução Android. Goal ativo e incompleto.

## Retomada — checkpoint 0229 / evolução de corrida

- Cindercrest e Bramblefort agora usam quatro poses anatômicas próprias em MOVE/RUN e restauram a ilustração evoluída ao parar. Smokes visual e de proveniência passam; detalhes e hashes em `.agent/evidence/android-evolved-run-frames-alpha23.md`.
- A tentativa de captura runtime Android 640×360 foi bloqueada pelo executor gráfico e não conta como prova visual. Próximo: enviar compilação ao Actions, publicar `v0.1.0-alpha.23`, validar o APK, remover caches e continuar o gate visual §12. Formas evoluídas em ações de combate, Tidecrest/Auricrystal e demais estados permanecem lacunas.

## Retomada — Android alpha23 publicada

- Release `v0.1.0-alpha.23`: Actions push `47641019919`, build/publicação `47641197603`; APK arm64 SHA `6c0f7e53ffbfafba83ff79cc7720caa2f002ee04ae44b29a27cbdd2493c88837`, 100.117.699 bytes. ZIP/checksum local, package ID/assinatura Actions e inclusão das strips/exclusão das folhas brutas confirmados. Apenas os três artefatos atuais permanecem em `build/`.
- Cindercrest/Bramblefort têm MOVE/RUN de quatro quadros. Captura runtime em 640×360 ainda pendente por falha gráfica; demais ações evoluídas e matriz §12 seguem abertas. Retomar com auditoria Android do estado/família mais impactante, sem encerrar o Goal.

## Retomada — checkpoint 0231 / Android alpha24

- Ataques básicos com quatro poses cada para Cindercrest e Bramblefort. Smoke focado, provenance e validador passam; captura OpenGL runtime real em 640×360 inspecionada e registrada em `.agent/evidence/android-evolved-basic-attacks-alpha24.md`.
- Próximo: commit/push e Actions para compilar/publicar `v0.1.0-alpha.24`; conferir jobs, APK baixado, checksum/ZIP/pacote/assinatura/recursos e manter só APK/checksum/manifesto atuais. Remover caches.
- §12 permanece aberta: heavy/special/defense/hit/knockdown/recovery/result das formas evoluídas, Tidecrest/Auricrystal, estados e espécies restantes, texturas em outros modos e revisão em Android físico.

Alpha24 publicada e validada: `.agent/evidence/android-release-v0.1.0-alpha.24.md`. APK local foi substituído pelo arm64 alpha24 após SHA-256/ZIP e verificações Actions; `build/` contém somente APK/checksum/manifesto. Cindercrest/Bramblefort ataques básicos receberam revisão runtime a 640×360. Próxima ação: seguir cobrindo ataques/estados evoluídos e outras lacunas visuais da §12; não encerrar o Goal.

## Retomada — checkpoint 0232 / Android alpha25

- Cindercrest e Bramblefort têm quadros anatômicos próprios de ataque pesado. `arena_attack_visual_smoke.gd` e `tools/validate_assets.py` passam; capturas runtime Mesa OpenGL em 640×360 foram inspecionadas em `.agent/evidence/android-evolved-heavy-attacks-alpha25.md`.
- Próximo: commit/push e Actions para compilar e publicar `v0.1.0-alpha.25`; conferir jobs, baixar/verificar APK, atualizar build/ e manter somente APK/checksum/manifesto. Remover caches.
- §12 continua aberta: especiais, defesa, dano, queda/recuperação/resultados evoluídos, outras famílias, texturas em outros modos e validação em dispositivo físico.

Alpha25 publicada e verificada: `.agent/evidence/android-release-v0.1.0-alpha.25.md`. Cindercrest/Bramblefort têm animações de quatro quadros para ataque pesado, além de corrida e ataque básico; capturas Android runtime a 640×360 foram inspecionadas. Próxima prioridade: estados evoluídos especiais/defesa/dano/recuperação/resultados, depois espécies e texturas faltantes da auditoria §12. Goal segue ativo.

## Retomada — checkpoint 0233 / Android alpha26

- Ataques especiais Cindercrest/Bramblefort agora têm quatro quadros específicos por forma; captura OpenGL runtime 640×360 inspecionada. Smoke mantém hash de simulação, e validator confirma 69 tiras/68 runtime: `.agent/evidence/android-evolved-special-attacks-alpha26.md`.
- Commit/push e Actions de export/release `v0.1.0-alpha.26` pendentes. Depois baixar e verificar APK/SHA/ZIP/package/assinatura/recursos, manter apenas três artefatos atuais em `build/` e remover caches.
- §12 permanece aberta: defesa, dano, recuperação/resultados evoluídos, outras espécies/estados/modos, texturas e aparelho Android físico.

## Retomada — Android alpha26 publicada

- Release `v0.1.0-alpha.26` publicada pelo Actions `47646347892`; export `146072085166`, publish `146072608783` passaram. APK arm64: 106.313.321 bytes, SHA `85799d23382126850b7553a4a19080f2d51ea33c98e7fe70c675314298c09a65`; download, checksum/ZIP, package/assinatura e inclusão dos strips especiais confirmados. Só APK, SHA e manifesto ficam em `build/`.
- Evidências: `.agent/evidence/android-evolved-special-attacks-alpha26.md`, `.agent/evidence/android-release-v0.1.0-alpha.26.md`, checkpoint 0233.
- Continue a auditoria `PROJECT_SPEC.md` §12: defesa/dano/recuperação/resultados evoluídos, demais espécies/estados/modos/texturas e validação física Android. O Goal continua ativo.

## Retomada — checkpoint 0234 / Android alpha27

- Guarda e reação a dano em quadros próprios estão integrados para Cindercrest e Bramblefort; smoke e validator passam, com simulação preservada. Quatro capturas runtime viewport landscape 640×360 revisadas: `.agent/evidence/android-evolved-defense-hit-reaction-alpha27.md`.
- Próximo: commit/push, Actions export/release `v0.1.0-alpha.27`, corrigir/repetir falhas, baixar/verificar APK e manter somente APK/checksum/manifesto local; remover caches.
- §12 segue aberta para queda/aterrissagem, recuperação/resultados evoluídos, demais espécies/estados/modos/texturas e revisão em Android físico.

## Retomada — Android alpha27 publicada

- `v0.1.0-alpha.27` publicada por Actions `47648515364`, export `146078984265`, publish `146079491211`. APK arm64 110.541.670 bytes; SHA `39cd3b8e35acda75fb615ab9291df6cc56e07b5740fe6d685f53dc22aa0f33aa`; download, ZIP/checksum, package/assinatura e quatro strips de defesa/dano confirmados. `build/` mantém apenas APK/SHA/manifesto.
- Evidências de arte, release e checkpoint 0234 registram guarda/dano Cindercrest/Bramblefort e limites; Goal ativo.
- Próximo: continuar §12 com queda/aterrissagem, knockdown/recuperação e resultados evoluídos; demais espécies/estados/modos/texturas e validação em Android físico permanecem pendentes.

## Retomada — checkpoint 0235 / Android alpha28

- Cindercrest e Bramblefort ganharam knockdown/recuperação e resultados com quatro quadros de arte distintos por estado; smoke determinístico, provenance e quatro capturas 640×360 passaram. Registro `.agent/evidence/android-evolved-recovery-outcome-alpha28.md`.
- Preparar/publicar alpha28 pelo Actions, baixar e verificar APK, manter `build/` com APK/SHA/manifesto e remover caches. A auditoria visual §12 e o goal seguem ativos.
- Pendências: salto/queda/aterrissagem evoluídos, outras espécies/formas/modos, texturas procedurais e validação física Android.

## Android alpha28 publicada

`v0.1.0-alpha.28` foi publicada pelo Actions `47650335373`, export `146084693130`, publish `146085336851`. APK arm64 113.963.163 bytes; SHA-256 `58624d9292a9bbe74c78478884dfb3f6fbc9f7d2a91f6a354ebd1d0b0e1d7135`; checksum/ZIP, package e assinatura da CI confirmados. Novas tiras de recuperação/resultado estão no bundle e folhas brutas foram excluídas. Registro `.agent/evidence/android-release-v0.1.0-alpha.28.md`. Goal segue aberto para a auditoria completa §12.

## Retomada — checkpoint 0248 / alpha41

- O goal único foi atualizado com as prioridades Android exclusivas, paisagem, menus/controles táteis, publicação via Actions, qualidade visual e critérios de conclusão. Continua ativo.
- Transições evolutivas por espécie mostram a forma de origem, quatro quadros anatômicos e reversão em ordem inversa. Smokes, provenance/conteúdo e capturas OpenGL/Mesa 640×360 passam. Evidência `.agent/evidence/android-evolution-transitions-alpha41.md`; checkpoint 0248.
- Release `v0.1.0-alpha.41` publicada pelo Actions `47684715447`; APK arm64 146.021.664 bytes, SHA-256 `761f972c0cd43cc4b1a7ddd9c6f864a390e0a46f817e396391dde8e4814e5b47`, checksum/ZIP verificados. Registro `.agent/evidence/android-release-v0.1.0-alpha.41.md`.
- Próximo: refinar a variação sutil de Bramblefort e a escala variável de Tidecrest/Auricrystal; auditoria §12, handset e legibilidade dos menus continuam abertas.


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
## 2026-12-06 — Retomada visual Android alpha45

A orientação do APK compilado foi corrigida e comprovada em alpha44 (manifesto Android exige `landscape`). Próxima fatia visual: nova tira Moss Badger v3 para nado aquático, com quatro fases mais distintas de patas. `validate_assets.py` e `aquatic_race_swim_animation_smoke.gd` passam em Godot 4.6.1; o renderizador headless dummy não fornece textura para captura em tela. Publicar/verificar alpha45 por Actions, remover caches locais, e depois continuar a auditoria global §12 e validação física. Evidência: `.agent/evidence/android-moss-badger-swim-frames-alpha45.md`.

## Android alpha45 publicada — retomada

Release v0.1.0-alpha.45 publicada por Actions 47694384252; APK arm64 exportado com manifesto landscape, checksum/ZIP/package/assinatura aprovados. O nado do Moss Badger usa a tira v3. Manter o Goal aberto: sem teste em aparelho físico, sem captura runtime da nova tira neste ambiente e ainda há lacunas no escopo §12. Próximo: continuar auditoria visual Android e resolver a lacuna restante de maior impacto.

## Capturas runtime alpha45

A sessão desktop permitiu capturar e revisar os quatro ciclos aquáticos em runtime, cada viewport 800×360, com Godot 4.7.2 e OpenGL/Mesa; a release mantém smoke e build oficiais em Godot 4.6.1. O nado do Moss Badger v3 mostra patas com silhuetas de alcance/remo/chute/retorno distintas. HUD da corrida continua com texto pequeno e as criaturas ocupam pouca área na tela; aparelho físico não testado. Ver as quatro folhas em `.agent/evidence/android-aquatic-race-*-swim-frames-alpha45-800x360.png`.

## Próxima fatia Android — HUD aquático

O HUD aquático agora usa largura responsiva e fonte maior com quebra de linha. Smoke direcionado passou localmente em 800×360 e 720×320. Validar em Actions/Godot 4.6.1 e confirmar o manifesto landscape no próximo APK; a orientação do projeto já está em `SCREEN_LANDSCAPE=0`.

## Android alpha46

Release alpha46 publicada via Actions; APK baixado, checksum/ZIP e manifesto landscape verificados. HUD da Corrida Aquática ampliado e smoke validado em 800×360/720×320. Próximo: continuar auditoria visual §12, priorizando quadros/texturas de maior impacto. Teste físico Android e tamanho dos nadadores continuam pendentes.

## Próxima fatia — escala dos nadadores

Alpha47 candidata aumenta em 30% os sprites de nado. Capturas revisadas em 800×360 mostram as quatro espécies mais visíveis e ainda separadas do HUD/rival. Aguardar/validar Actions 4.6.1 e publicar APK; auditoria visual §12 e teste em aparelho real continuam abertos.

## Android alpha47

Release alpha47 publicada e APK/manifesto/checksum/ZIP conferidos. Os quatro nadadores agora estão 30% maiores em tela; captura runtime 800×360 revisada para cada espécie. Próximo: continuar auditoria dos quadros específicos por espécie, forma e estado. Sem teste físico Android ainda.


## Retomada Android — pós alpha49

Release alpha49 validada com manifesto landscape e APK/checksum/ZIP conferidos. O rótulo de classe/elemento da arena se oculta em queda, recuperação e derrota; smoke confirma retorno em jogo normal/vitória e permanência no HUD superior denso. A auditoria visual segue na maior lacuna: finais de knockdown com poses próximas em Bramblefort, Tidecrest e Auricrystal, além da cobertura restante por estado/modo/textura procedural. Capturas runtime alpha48 foram revistas em 640×360, mas não foram persistidas devido à separação de filesystem do desktop. Não alegar revisão pós-fix ou teste físico.


## Retomada — Android alpha50: orientação explícita

A orientação `SCREEN_LANDSCAPE` da aplicação não bastou para a confiança do proprietário no APK final. Foi acrescentado `screen/orientation=0` ao preset Android e o smoke agora verifica esse valor junto com `project.godot`; Actions mantém inspeção de `AndroidManifest.xml` do APK compilado. Em paralelo, knockout das quatro evoluções foi substituído por quatro poses v2 específicas, com smoke de seleção e proveniência passando. Alpha50 foi capturada/revisada em 640×360, enviada ao `main`, validada e publicada por Actions. Manifesto compilado confirma landscape; APK baixado, checksum/ZIP aprovados; caches temporários locais foram removidos e `build/` contém só alpha50. Evidências `.agent/evidence/android-landscape-preset-alpha50.md` e `.agent/evidence/android-evolved-knockout-frames-alpha50.md`. Os PNGs foram revisados em clone desktop isolado, mas não ficaram no repo. Próxima unidade: continuar auditoria Android §12; handset segue pendente. O goal §12 e teste físico Android continuam abertos.


## Android alpha53 - low-profile evolved forms at phone scale

Exploration now renders evolved Tidecrest and Auricrystal at 1.3x visual scale to improve recognition in the 800x360 Android landscape viewport. The adjustment is sprite-only; simulation, hitboxes, progression, movement and landscape export settings are unchanged. Godot 4.7.2/Mesa captures of idle and run for both forms were visually reviewed; anatomy-specific poses remain distinct and do not overlap the HUD. Physical handset review and the full PROJECT_SPEC.md section 12 audit remain open.

Godot exploration smoke passed exact scale and idle/run frame assertions. Actions run 47721669012 passed the evidence commit; release run 47722035056 exported and published [v0.1.0-alpha.53](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.53). The compiled APK manifest gate confirmed landscape. Downloaded arm64 APK: 155,794,504 bytes; SHA-256 e376b5fae2b41ee65c52b3e8afa87f593e8fcf3ba2f1898216646d3ea65e302b. Published checksum matched and unzip integrity passed. Evidence: .agent/evidence/android-evolved-phone-scale-alpha53.md and checkpoint 0257.


## Retomada — após Android alpha54

A orientação foi confirmada no APK compilado alpha54: setting do projeto e preset Android fixam landscape; Actions inspeciona o manifesto e bloqueia publicação se não for paisagem. Release `v0.1.0-alpha.54` publicada e APK/checksum/ZIP verificados. HUD de exploração revisado em 800×360. Artefato local `build/` contém somente a versão atual. Evidência `.agent/evidence/android-exploration-hud-alpha54.md`, checkpoint 0258. Continue a auditoria prioritária da seção 12 e deixe teste físico Android como validação aberta.

## Android alpha55 — campo Mossball texturizado

A versão compilável mais recente está publicada em [v0.1.0-alpha.55](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.55). O APK foi validado após download (SHA-256 `974050bc2d5ebfec6843a032bdc520b8d1104a5c20ac40b87aca35c9c8dc75a8`, ZIP íntegro) e o manifesto exportado declara `orientation=landscape`. O Actions gate verificou também menus, controles, animações, fundos e assets. A lacuna do campo Mossball foi corrigida e revisada em captura 800×360. Continue a auditoria §12 priorizando a próxima lacuna de maior impacto; não feche o goal antes da cobertura global e da validação Android. Consulte `.agent/evidence/android-mossball-pitch-alpha55.md` e checkpoint `.agent/checkpoints/0259-android-mossball-pitch-alpha55.md`.

## Android alpha56 — ciclo aquático da Ember Fox

Release [v0.1.0-alpha.56](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.56) foi compilado e publicado pelo Actions. A nova tira de nado tem quatro poses anatômicas distintas; teste, proveniência e captura runtime 800×360 estão em `.agent/evidence/android-ember-fox-swim-frames-alpha56.md`. APK arm64 verificado: SHA-256 `a429951c433f4343daea7c6f244fc051e618d557f0dfc9aa9c87f3fc73184978`, ZIP íntegro; manifesto: `orientation=landscape`. Continue a auditoria de animações/texturas e não feche o goal enquanto houver lacunas de §12 ou validação Android física pendentes.

## Android alpha57 — Amber Beetle aquatic animation

Latest release [v0.1.0-alpha.57](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.57). Amber Beetle's aquatic cycle now uses four distinct six-leg poses with source and processor provenance. Local Godot 4.6.1 smoke, asset validation, and an 800×360 OpenGL runtime capture passed. Actions validation `47733938088` and release `47734350462` passed. Downloaded APK: SHA-256 `c1e4ac7b424989535f8b7fec3f325187312bebebb0c90382208f8be50c614ddd`, ZIP intact, compiled manifest landscape. Local `build/` keeps only the latest APK/checksum/manifest. Evidence `.agent/evidence/android-amber-beetle-swim-frames-alpha57.md`, checkpoint 0261. Continue §12 audit and physical Android validation; the goal remains active.

## Android alpha58 — orientação Android no runtime

Alpha58 publicada via Actions após adicionar `DisplayServer.screen_set_orientation(SCREEN_LANDSCAPE)` ao `_ready()` do autoload para Android. Actions validation `47736427061`, release/export `47736834818`/`146358732925`, publish `146359804527`; manifesto compilado confirma paisagem. APK baixado, checksum `cb3344036245e2f12bdd1fe26183ca3af39b843b171d5f62f0655856ad4520e5` e integridade ZIP aprovados. `build/` contém somente APK/checksum/manifesto alpha58. Sem handset disponível, experiência física continua por verificar. Próxima tarefa: retomar auditoria Android de animações/texturas da seção 12. Checkpoint 0262.

## Android alpha59 — reassert orientation on resume

Latest release [v0.1.0-alpha.59](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.59) was exported and published by Actions. `GameState` reapplies Android `SCREEN_LANDSCAPE` on app resume as well as startup. Godot 4.6.1 small-screen smoke passed at 800×360/720×320; exploration smoke and asset provenance passed. Actions validation `47739940407`; release `47740330036`, export `146369811855`, publish `146370907086`. The compiled manifest gate confirmed landscape. Downloaded APK checksum `de0b42363b4f623cf56f0d5764d7b61c92cf2f0b3135712bfc41e0a152aa4ce0` matched and ZIP integrity passed; `build/` holds only alpha59 release assets. Evidence `.agent/evidence/android-landscape-resume-alpha59.md`, checkpoint 0263. Physical handset and global §12 coverage remain open; continue the Android-only goal.

## Android alpha60 — Moss Badger merchant animation

Latest release [v0.1.0-alpha.60](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.60) passed Actions validation `47742535732` and release `47742893975`; export job `146377968294` confirmed landscape in the compiled manifest and publish job `146378918016` succeeded. Exploration now uses four authored Moss Badger running frames and four shop-idle frames, pausing the merchant during interaction; scale 0.20 improves phone readability without changing simulation/hitboxes. Godot 4.6.1 exploration smoke, asset provenance and reviewed 800×360 runtime captures passed. Downloaded APK SHA-256 `71ca27929ca63c9b872c084b734b309336dea1a5f0fba6734272f0fb23ae5620` matched and ZIP integrity passed. Local `build/` contains only alpha60 APK/checksum/manifest. Evidence `.agent/evidence/android-exploration-npc-animation-alpha60.md`, checkpoint 0264. Continue Android-only §12 audit; handset validation remains open.

## Próxima ação — alpha62 em paisagem fixa

Regressão rastreada: alpha61 trocou orientação fixa por `SCREEN_SENSOR_LANDSCAPE`, que exporta `userLandscape` e pode respeitar uma preferência do aparelho que mantém retrato. Projeto, preset e autoload agora usam `SCREEN_LANDSCAPE`; o gate Actions exige `landscape` fixo no APK compilado. O smoke compacto também encontrou sobreposição entre botões da Arena; os alvos táteis foram espaçados. Local Godot 4.7.2 passou menu pequeno, cobertura móvel, toque e pausa/retorno. Actions validation `47749531252` e release `47749879558` passaram no Godot 4.6.1; export `146400027344` confirmou manifesto compilado `landscape` fixo e publish `146401031812` publicou [v0.1.0-alpha.62](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.62). APK baixado: 158.028.525 bytes, SHA-256 `910a072ea84c933fff053e682488b48f8791c5cb7db4532c574da254115c7ac7`; checksum e ZIP passaram. O diretório `build/` contém só alpha62, seu checksum e manifesto. Evidência `.agent/evidence/android-landscape-fixed-alpha62.md`, checkpoint 0266. Sem handset, a orientação física segue pendente. Continuar a auditoria prioritária da §12.

## Continuação do goal — evidência de nocaute evoluído

Quatro capturas reais por evolução (Cindercrest, Bramblefort, Tidecrest e Auricrystal) foram geradas no runtime Godot 4.6.1 em 800×360 por quadro. Actions `47751116150` passou; sprites, HUD e oponente foram revistos em cada folha. Proveniência e PNGs runtime agora estão versionados; `validate_assets.py` passou (129 tiras, 120 runtime-integradas). Consulte `.agent/evidence/android-evolved-knockout-frames-alpha62.md`, PNGs correlatos e checkpoint 0267. A lacuna de retenção alfa50 está fechada. Próximo: continuar a matriz da `PROJECT_SPEC.md` §12 pela lacuna visual de maior impacto; o goal permanece ativo e falta teste em Android físico.

## Continuação — locomoção base na arena Android

Capturas runtime 800×360 das quatro espécies base foram revisadas; variações anatômicas no galope permanecem legíveis com HUD/rival. Actions `47752200450` passou e os quatro PNGs foram retidos. Corrigi metadados de integração explícita das três tiras que já eram selecionadas no runtime. `validate_assets.py` passou (129 tiras). Consulte `.agent/evidence/android-species-run-cycles-alpha62.md` e checkpoint 0268. Próximo: auditoria por forma/estado/modo da §12; não encerrar o goal antes da revisão visual completa e teste Android físico.
