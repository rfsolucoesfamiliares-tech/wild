## Esquiva evoluída por quadros — Android alpha40

- Cindercrest, Bramblefort, Tidecrest e Auricrystal agora têm quatro poses anatômicas distintas de esquiva; o runtime escolhe pelo tempo de dash e mantém o hash determinístico de combate.
- Smoke de animação, captura OpenGL em escala de celular 640×360, validação de assets (109 tiras/108 integradas), conteúdo e diff passam. Evidência: `.agent/evidence/android-evolved-dodge-frames-alpha40.md`; checkpoint 0247.
- O gate visual global de `PROJECT_SPEC.md` §12 continua aberto; esta fatia corrige somente esquiva evoluída. GitHub Actions run 47680741874 compilou e publicou `v0.1.0-alpha.40`; APK 142.653.214 bytes, SHA-256 `650eda39cfcb92ee3f890cb7293aac03b2c8a88bdfbccff050c065e1521bb3d0`, ZIP e checksum verificados. Evidência `.agent/evidence/android-release-v0.1.0-alpha.40.md`.

## Idle evoluído por quadros — Android alpha39

- As quatro formas evoluídas agora têm tiras Idle próprias de quatro quadros, selecionadas por evolução no combate. Quadros gerados e processados preservam identidade anatômica e transparência. Smoke confirma seleção/retorno de estado e hash da simulação inalterado.
- Capturas OpenGL paisagem 640×360 revisadas por forma. A lontra tem amplitude mais clara; movimentos de respiração da raposa e do besouro são mais sutis. `validate_assets.py` reporta 105 tiras/104 runtime-integradas; `validate_content.py` passa. Evidências em `.agent/evidence/android-evolved-idle-frames-alpha39.md` e `.agent/evidence/android-release-v0.1.0-alpha.39.md`.
- Este incremento corrige a pose estática no Idle das evoluções, mas não fecha a matriz artística de `PROJECT_SPEC.md` §12. Legibilidade dos menus e revisão física Android também permanecem pendentes. Checkpoint 0246; `v0.1.0-alpha.39` publicada pelo Actions (run 47677897771), APK verificada.

# Implementação

## Bosque Mosslight — cenário artístico v1

- Substituí o campo visual primitivo dentro do primeiro quadro explorável por uma ilustração original de bosque, mantendo as tiles determinísticas apenas onde ficam fora do quadro de 640×360. Um sprite com filtro nearest desenha a placa e os atores permanecem acima dela.
- O portal de arena e sua interação foram alinhados ao arco visível (`ARENA_GATE = (232, -100)`). O rótulo agora aparece junto ao vão do portal.
- O pipeline `tools/process_mosslight_background.py` reduz a fonte a 640×360 e 96 cores; duas execuções produziram o mesmo SHA-256 `e0b8508c0f2589643f7e6da9bec2dfb719a4f005b4c94b687afcd112c91c0db1`. A proveniência registra fonte, processamento, hashes e ressalva de licença para redistribuição.
- Verificações focadas: importação Godot 4.6.1, `exploration_smoke`, `validate_assets.py` e captura OpenGL 1280×720 revisada. Captura `.agent/evidence/exploration-mosslight-1280x720.png` SHA-256 `b7511cd1ec0b76e4798857c0cd55699fb465948cb2c21f39248c8a2fb34e8835`; log `.agent/logs/exploration-background-smoke.log`.
- Esta alteração visual não aprova o gate artístico global: outros biomas, transições, animação ambiental e inspeção ampla ainda estão pendentes. A atribuição de licença de redistribuição segue pendente da definição da licença open source do projeto; a proveniência registra os Termos de Uso consultados e seus limites.

## Catálogo musical procedural original v1

- `tools/generate_audio.py` sintetiza 15 novas faixas originais e determinísticas, além do tema Mosslight preexistente: menu, biomas aquático/aéreo/cavernoso/prado/pântano, duas arenas, chefe e fase, evento, minigame, comunidade, cooperação e torneio. Cada nova faixa tem oito compassos, harmonia/modalidade, baixo, motivo sincopado, timbre diferenciado e percussão sintetizada; não usa samples externos.
- O manifesto registra título, contexto, BPM, raiz MIDI, modo, compassos, instrumentação, forma, duração do loop, SHA-256 e origem. `tools/validate_audio_catalog.py` verifica contagem/categorias, integridade dos hashes, WAV mono PCM16 a 22,05 kHz, duração, teto de pico de 0,80 e silêncio nas bordas. Está integrado a `make test` e `verify-assets`.
- Duas regenerações integrais produziram hash agregado idêntico `44ad583d7bda75cc13901081c7976e4cd51a53262d75b3202e538ba250146323`; `make test` passou nesta revisão.
- A biblioteca está produzida e validada estruturalmente. A reprodução por contexto foi centralizada em `AudioSettings`: Mosslight; arena; torneio; Rootback e fase de despertar; temas aquático/aéreo/meadow; cooperação; Wildgames em competições; Seedmoon em memória/precisão; tema Hollow na caça ao tesouro. Não há ainda menu/festival/comunidade ou biomas cavernoso/pântano com cenas próprias. A integração não constitui avaliação auditiva subjetiva; efeitos da matriz e revisão de emenda/mix continuam em aberto; GATE-15 não está aprovado.

## Mixagem e preferências de áudio v1

- `scripts/audio_settings.gd` cria buses independentes Music, SFX, Ambience e UI, carrega/salva níveis em `user://audio_settings.cfg` e oferece painel de quatro sliders por F2. Arena e bosque exibem botão `SOUND F2`.
- Todos os players encontrados em arena, exploração e doze minigames foram atribuídos a categorias. A arena toca Verdant Ring no bus Music e mantém arena ambience no bus Ambience; impactos/avisos e sinais de minigame passam pelo bus SFX.
- `audio_settings_smoke.gd` verifica existência e independência dos buses, persistência dos valores, quatro sliders, entrada visível e roteamento runtime da arena; `make test` passou.
- O painel agora tem cues de confirmação/cancelamento e os temas de jogo foram ligados aos contextos disponíveis em unidades posteriores. Ainda faltam outros efeitos da matriz e a avaliação auditiva de mix/loop; GATE-15 não está aprovado.

## Efeitos de combate, interface e criaturas v1

- `tools/generate_audio.py` gera 15 cues originais por síntese local e determinística: confirmação/cancelamento de UI, ataque, guarda, esquiva, carga de poder, elemento, fusão, evolução, vitória/derrota e uma vocalização harmônica distinta para cada espécie jogável.
- A arena aciona os cues nas transições de ataque/guarda/dash/poder/elemento/fusão/evolução e nos resultados; resultados também vocalizam a criatura. O painel do mixer usa o bus UI para confirmar/fechar. Benchmark rápido suprime efeitos para manter medições determinísticas e leves.
- `tools/validate_audio_catalog.py` verifica os eventos obrigatórios, hashes, duração, WAV mono PCM16/22,05 kHz e pico <=0,80. Regeração integral duas vezes idêntica (hash agregado `f9e64bd6969242b466e498ceaf3098c28203d25414f54e79f120aed05e5491d8`). `audio_effects_smoke` e `make test` passaram.
- Permanecem pendentes ambientes contínuos de água/vento/chuva/caverna/festival, variações de impacto e de defesas/elementos/fusões, cobertura de efeitos por personagem e avaliação auditiva. GATE-15 segue pendente.

## Inventário animal — armazenamento e economia v1

- `scripts/equipment_inventory.gd` persiste uma bolsa local versionada separada do XP, com saldo de Grove Tokens, itens únicos, reivindicações idempotentes, instâncias determinísticas e equipamento selecionado por criatura.
- Os seis charms do catálogo competitivo têm preços e valores de venda/recompensa declarados em `content/equipment_economy_rules.json`; todos são compatíveis com anatomias animais. Recompensas repetidas por chave são recusadas; uma cópia adicional do mesmo charm vira moeda, sem duplicar a bolsa. Compra desconta saldo, venda desocupa a criatura equipada e concede o valor definido.
- `validate_content.py` verifica correspondência exata entre catálogos, IDs únicos, limites de preço e conversão de duplicata. `equipment_inventory_smoke` cobre persistência, idempotência, identidade, compra, equipamento individual, duplicata, venda e item desconhecido; Godot import e os validadores passaram.
- Esta é somente a camada de armazenamento e regra econômica. Fontes de recompensa de partidas PvE e aplicação dos modificadores em combate ainda não foram conectadas. Competitive segue seu loadout emprestado e normalizado. Nenhum gate de inventário/economia completo foi aprovado.
- A exploração agora liga a bolsa ao NPC animal Moss Badger: B abre o comércio apenas por proximidade; G recebe uma única vez 100 Grove Tokens como presente de amizade; 1–6 compra, Q troca a criatura, `[`/`]` escolhe um charm guardado e E equipa o animal selecionado. Movimento é pausado e a câmera centraliza a placa durante a loja. A captura `.agent/evidence/exploration-shop-1280x720.png` foi revisada e o smoke cobre alcance, presente único, débito, equipamento por criatura e retorno do enquadramento.
- A loja e a seleção persistente existem, mas ainda não aplicam os modificadores do charm no combate PvE e não têm recompensas por partidas/atividades. O presente do NPC é a única fonte de tokens integrada até agora; o sistema completo segue parcial.

## Auditoria conservadora dos gates

- Reconciliados os 21 gates do spec com arquivos, testes, manifesto e evidências atuais. Snapshot em `.agent/evidence/gate-progress-audit-v1.md`: 15 `IN_PROGRESS`, 6 `NOT_STARTED`, nenhum `VERIFIED`. A tabela não substitui o pacote completo exigido para aceitação; as ausências explícitas (rede, RPG 4×4, minigames, comunidade, distribuições, auditoria integral) seguem no escopo. Checkpoint `0055-gate-progress-audit.md`.

## Fatia inicial — arena local

- Godot 4.6.1; projeto 2D com viewport virtual 640×360.
- Arena local com Fox Cinderpaw e Badger Brambleback; arte-base acompanhada e separável com script determinístico.
- Movimento WASD/setas, esquiva com Shift, golpe com Espaço, Solar Burst com E, IA de aproximação/ataque, vida, efeitos, revanche e áudio sintetizado localmente.
- Hitboxes retangulares de ataque e hurtboxes determinísticas; direção, alcance e profundidade controlam colisão. Esquiva concede 0,22 s de invulnerabilidade e acertos aplicam flash visual.
- Máquina de estados testada para idle, movimento, ataque, esquiva, dano e nocaute. Os estados usam transforms procedurais no sprite estático; não substituem animações desenhadas por frames.
- Cobertura automatizada inicial em `tests/arena_smoke.gd`.
- Catálogos JSON versionados cobrem as quatro criaturas jogáveis, 12 classes, 12 elementos e matrizes completas de 66 pares para cada tipo de fusão. `tools/generate_fusions.py` gera os pares deterministicamente e `tools/validate_content.py` verifica cardinalidade, referências, nomes e hashes.
- F/G ativam as fusões de classe e elemento no combate. A arena aplica modificadores de classe e elemento, custo/recuperação maiores na fusão, e estados elementais; o smoke test cobre Magma (queimadura/desequilíbrio) e Névoa (lentidão/empurrão).
- As 12 classes têm mecânicas especiais distintas: impacto e empurrão, proteção, marca, onda de área, attunement, cura, ataque eco, acúmulo de impulso, esquiva reposicionada, raiz, alcance e camuflagem adaptativa. Fusão de classe ativa as duas mecânicas componentes. `tests/class_mechanics_smoke.gd` verifica os efeitos individuais e uma combinação de alcance; valores seguem preliminares e sem validação competitiva.
- Cindercrest e Bramblefort têm sprites próprios, selecionáveis com V após o nível 10. Cada criatura registra nível, XP, partidas e vitórias no perfil local `user://`; participação em luta concede 25 XP e vitória ativa concede bônus de 100 XP. A progressão atual chega a 100 e tem teste isolado de persistência, mas ainda não implementa maestria, XP ponderado por dificuldade, ramificações ou atributos de evolução.
- A cena `scenes/exploration.tscn` traz um bosque 2D com tiles determinísticos consultados na área visível, trilha de entrada, portal para arena, câmera que segue a criatura, troca do elenco com Q e texugo NPC errante. T alterna entre arena e bosque; Enter abre o portal próximo. É uma demonstração local limitada, ainda sem chunks persistentes, biomas, descobertas, missões ou colisão ambiental.
- A fatia vertical ainda não está completa: faltam balanceamento de todas as classes/fusões, comportamentos das 66 fusões de cada matriz, animações desenhadas por espécie, colisores de física, iluminação de produção e inspeção audiovisual ampla.
- As quatro espécies da arena usam tiras artísticas RGBA distintas de quatro quadros (idle respirando) em `assets/art/animation_sources/`; cada uma tem escala própria para manter proporções. O tempo do estado Idle seleciona os quadros. O smoke test percorre o ciclo e wrap da raposa, verifica o frame ocioso do texugo e seleciona as quatro tiras no roster. Formas evoluídas continuam usando seus sprites individuais. Locomoção e estados de combate ainda usam transforms procedurais.
- O estado Move tem parâmetros por criatura em `movement_profile`: ritmo de passada, balanço vertical, squash/stretch horizontal e vertical e inclinação. `arena_smoke` garante que as quatro combinações geram movimentos distintos; capturas por espécie foram analisadas. São perfis procedurais iniciais, não ciclos de corrida desenhados nem implementação dos demais estados exigidos.

Detalhes, comandos e hashes aprovados serão adicionados conforme cada unidade termina.

- Golpes básicos agora usam perfis de ataque por espécie com windup, janela ativa, duração, avanço e pose próprios. O acerto do jogador e do rival só é resolvido no quadro ativo; dash tem carga antes de deslocamento e imunidade, e hit recoil decai até idle. `arena_smoke` verifica timing/interruptibilidade e `validate_content.py` limita os perfis. Isso usa poses procedurais sobre os sprites de Idle; a habilidade especial continua sem animação por fases.
- A arena aceita golpe leve com Espaço, pesado com Alt e guarda segurada com Ctrl. Golpe pesado tem windup e recuperação estendidos, alcance +18 e multiplicador de dano 1,7; guarda frontal reduz dano recebido em 75%, consome movimento e deixa o flanco/traseira expostos. `arena_smoke` cobre timing, dano e orientação da guarda.
- Espaço aceita direcionamento para pista superior ou inferior (W/↑ e S/↓); a mesma entrada combina com golpe pesado. A arena usa retângulos de impacto verticais separados, anima a pose/arco no mesmo sentido e preserva hurtboxes fixas. Smoke cobre hit acima, neutral miss abaixo e hit abaixo.
- Element Burst (E) tem canalização de 0,24 s, impacto de 0,09 s e recuperação até 0,76 s. O tick no quadro ativo aplica dano, status elemental e especiais de classe; dano recebido cancela a execução pendente. A animação `CHANNELING` e os anéis de carga/impacto/afterglow são procedurais. Smoke verifica timing, fusions e interrupção; ainda não há recurso de energia ou ultimate.
- `combo_profile` por criatura define três hits máximos, janela curta de cancelamento, dano progressivamente reduzido e hitstun. Apenas um hit conectado cancela a recuperação; whiff, golpe pesado e quarto hit não estendem a sequência. Receber dano limpa a cadeia. Hitstun bloqueia ações/movimento e paralisa a IA; HUD mostra `2 HIT COMBO`/`3 HIT COMBO` e escala percentual. Smoke e validador cobrem as restrições.
- O combate agora roda em `_physics_process` a 60 Hz fixos, configurados no projeto. Entrada de movimento/guarda é amostrada em snapshots; golpes, esquiva, alternância de elenco/fusões/evolução e revanche são comandos consumidos no tick. O render processa animações, partículas e HUD sem alterar o resultado simulado. `command_log` retém por tick snapshot, comandos consumidos e hash SHA-256 de estado quantizado. `tests/combat_determinism_smoke.gd` compara execuções de 90 ticks com renderizações simuladas a 60 e 144 Hz e confirma igualdade do log e do hash final. Isso comprova determinismo local no cenário coberto; autoridade de servidor, sincronização de relógio e replay persistente/portável ainda não existem.
- `ControlSettings` configura 15 ações remapeáveis para teclado e gamepad, incluindo direções, combate e fluxo entre cenas. A tela CONTROLS captura tecla física, botão ou eixo, não aceita conflito com outras ações, altera somente os bindings do dispositivo remapeado, salva em ConfigFile local e oferece reset. O painel pausa o tick e pode ser cancelado; testes cobrem persistência, rota do comando e vetor de movimento. Captura OpenGL 1280×720 revisada. O suporte por modelo físico ainda requer teste com controles reais.
- Corrida (tecla Z / trigger esquerdo) e salto (C / trigger direito) estão ligados aos bindings remapeáveis. `arena_roster.json` define quatro multiplicadores de corrida e arcos de salto diferentes, limitados pelo validador. A altura virtual, gravidade, queda e aterrissagem avançam no tick; a sombra muda com altura. Golpes leves no ar resolvem contra o plano do chão, com escala própria; o ataque terrestre do rival erra acima de 36 unidades. Guarda no rising-edge abre 0,14 s de counter frontal, que bloqueia, interrompe o golpe inimigo e causa 13 de dano/0,32 s de hitstun. `arena_smoke` e replay determinístico cobrem essas interações.
- `content/combat_tuning.json` configura hitstop por categoria de golpe, threshold/decay de stagger, tempo caído e invulnerabilidade de recuperação. O hitstop pausa ticks, timers, partículas e animação; ações permanecem enfileiradas e são consumidas depois. Dano acumula stagger e cancela ações/derruba; inputs light/jump encurtam knockdown do jogador, e a saída dá i-frames fixos. Teste dedicado verifica congelamento, replay log, ações bufferizadas, knockdown de jogador/rival e recuperação natural/ativa. Capturas de postura caída e recuperação revisadas.
- A primeira fatia local de equipes adiciona um aliado autônomo a cada lado: alvo mais próximo, movimento, windup, hitbox, dano, knockback e pool de vida independentes. HUD resume 200 HP por lado; derrubar um integrante não termina a luta, eliminar a equipe termina e revanche restaura membros. Hash de estado inclui posições e temporizadores dos quatro combatentes. `team_arena_smoke` e `make test` passaram; captura 2v2 foi inspecionada. O código ainda usa `player`/`rival` como atores principais e o restante da matriz de modos, cooperação e multiplayer permanece pendente.
- O tamanho da equipe agora é configurável entre um e quatro por lado. O botão `MODE` alterna 1v1/2v2/3v3/4v4, recria os companheiros, reinicia a luta e atualiza vida agregada. Indicadores compactam em 3v3/4v4. Smokes verificam criação/reset para os quatro tamanhos e trocas de modo; capturas 2v2 e 4v4 foram inspecionadas. Ainda não há regras de modos distintas para FFA, ondas, chefes, torneios, treino, cooperação, casual/competitivo/livre, composição mista, preenchimento de bots ou online. Os aliases `player`/`rival` também permanecem no núcleo legado.
- FFA para até oito participantes foi adicionado ao ciclo `MODE`. Cada bot tem equipe individual, persegue qualquer adversário vivo e pode ser atingido por ataques/habilidade especial; estados elementais/classe de suporte são mantidos por ator. A luta segue após eliminações e encerra com zero ou um sobrevivente. HUD mostra vida própria, total/quantidade de rivais e marca o jogador visualmente. Smoke e replay determinístico verificam montagem, alvo, especial, eliminação/vitória e igualdade de 90 ticks. Os quatro sprites atuais repetem entre bots; seleção de participantes, espectador, regras de KO/empate e demais modalidades continuam pendentes.
- O ciclo local inclui sobrevivência por ondas após FFA. A primeira onda tem dois adversários; as ondas seguintes chegam a quatro simultâneos, com vida e dano crescentes. O HP do jogador persiste entre ondas, a derrota exibe ondas concluídas e a revanche reinicia em 1. A próxima onda só é criada no limite do tick depois da eliminação do último inimigo. `team_arena_smoke` cobre progressão, escala, carry-over de HP, derrota e revanche; `combat_determinism_smoke` compara duas execuções de 90 ticks. Captura OpenGL da onda 1 foi inspecionada. Ainda não há limite/chefes, recompensas específicas, seleção de dificuldade ou balanceamento de ondas.
- Primeiro desafio de chefe de arena: Crowned Rootback, uma criatura quadrúpede original de casco-rocha, raízes e musgo. Usa sprite transparente próprio, três fases com limiares de HP, Root Sweep e Moss Quake com telegraphs, dano de fase, vulnerabilidade após esquiva/interrupção, sons sintetizados de aviso/impacto e recompensa adicional de 250 XP na vitória. `team_arena_smoke` cobre padrões/avisos, interrupção, fraqueza, transições, recompensa, revanche e retorno à luta normal; replay de 90 ticks determinístico e validadores verificam sprite/áudio/proveniência. Captura OpenGL revisada. É o primeiro de pelo menos 16 chefes exigidos; faltam outros 15, chefes de exploração, cooperação e balanceamento final.
- Treinamento livre entrou no ciclo após chefe: texugo passivo e invulnerável, sem dano ao jogador ou encerramento da sessão; o alvo recupera vida após nocaute, enquanto o HUD preserva dano total e melhor combo. Enter reinicia posição, vida, recargas e métricas. Smokes verificam ciclo, passividade, invulnerabilidade, recuperação, reset e repetição determinística; captura OpenGL foi inspecionada. Opções de alvo/dificuldade, gravação/comparação de combos, hitbox view e laboratório de fusões permanecem pendentes.

- Primeiro encontro cooperativo local: o ciclo de modos inclui `CO-OP BOSS`, com uma criatura humana e um aliado de IA contra Crowned Rootback. O chefe escolhe o adversário ativo mais próximo para aproximação e golpes telegrafados; o aliado pode ser atingido sem encerrar a luta. Vitória concede bônus cooperativo de 350 XP. O replay inclui o modo no hash. `team_arena_smoke`, replay de 90 ticks e `make test` passaram; captura OpenGL 1280×720 revisada. É uma fatia local de um chefe: dois humanos, rede, torneios, chefes adicionais/de exploração e regras completas permanecem pendentes. Evidência `.agent/evidence/cooperative-rootback-boss.md`.

- Núcleo inicial de torneio: `content/tournament_rules.json` expõe regras públicas versionadas 1.0.0 para uma exibição local não ranqueada de quatro participantes. `TournamentBracket` gera seeding determinístico por SHA-256/seed, duas semifinais e final bloqueada, verifica placares/vencedores, fixa hash de regras nos registros e salva/revalida resultado local. O validador de conteúdo confere schema e elenco permitido; o novo smoke percorre regra, chave, erros/tampering e reload. `make test` passou. É só a camada de regra/chave: não há UI, integração com partidas reais, normalização competitiva, ranking ou online. Evidência `.agent/evidence/tournament-bracket-v1.md`.

- Duelo local `AI ONLY` adicionado ao ciclo: duas espécies distintas executam movimento, combate e defesa pelo tick determinístico; teclas de combate humanas são ignoradas, o resultado não altera perfil/XP e o botão retorna ao 1v1. O `ai_only_smoke` repete duas partidas completas e compara logs/hashes finais; smoke de equipes cobre a transição CO-OP BOSS → AI ONLY → 1v1. `make test` passou; captura OpenGL 1280×720 revisada. Esta modalidade ainda não executa partidas AI-only em equipes nem integra o torneio à chave. Evidência `.agent/evidence/ai-only-duel.md`.

- Torneio local jogável ligado à arena: o botão `TOURNAMENT` cria chave determinística v1.1 de quatro vagas (jogador + três bots), joga a semifinal humana, resolve a outra semifinal em combate AI-only real e leva o vencedor humano à final. A UI bloqueia troca de modos/loadout durante combate e avança apenas após resultado. Cada resultado é persistido e revalidado em `user://tournaments`, com seed e hash exato do ruleset público; XP/recorde de progressão ficam isolados. `tournament_flow_smoke`, `tournament_bracket_smoke`, captura OpenGL e `make test` passaram. É exibição local não ranqueada, single-match e sem normalização; IAs têm capacidades assimétricas. Evidência `.agent/evidence/tournament-flow-v1_1.md`.

- Baseline AI-only agora aplica política simétrica de movimento/ataque dos dois lados, sem especiais/guarda não pareados. O motor acrescenta telemetria JSONL local versionada por combate: duração fixa, ações, hits geométricos, dano e uso defensivo/especial. Smokes repetem o mesmo replay e espelham Ember Fox × Moss Badger: Ember vence em ambos os lados. É evidência de simetria lateral para um único par, não de equilíbrio de espécie; especiais, defesa, loadouts e estilos diversos ainda estão fora. `make test` passou; nenhum gate foi aprovado. Evidência `.agent/evidence/ai-side-symmetry-telemetry.md`.

- Ferramenta `make benchmark-mirror` percorre os seis pares do elenco-base nas duas posições e grava relatório JSON com HP, telemetria, vencedor e hash final. Os 12 combates terminaram, sem timeout; duas execuções produziram o mesmo relatório. Cinco pares foram invariantes à troca de lado; Ember Fox × Amber Beetle não foi, e a diferença de vitórias (Ember 5, Amber 5, River 2, Moss 0) está registrada sem ajustes presumidos. Continua sendo amostra diagnóstica, sem estilos diversos, fusions, normalização ou intervalo de confiança. Evidência `.agent/evidence/ai-mirror-matrix-v1.md`.

- Para remover decisões dependentes da ordem de atualização, ambos os agentes AI-only agora calculam aproximação/ataque usando a fotografia de posições no início do tick. Reexecutei a matriz: o JSON permanece reproduzível, mas o caso Ember Fox × Amber Beetle não mudou. `make test` passou; a causa residual segue aberta e não foi mascarada. Checkpoint `0022-ai-mirror-tick-snapshots.md`.

- Adicionada fila de intenção de ataque para os dois bots no mesmo início de tick e trace por tick do par Ember/Amber (inícios, acertos, posições, HP e hitstun). A matriz mantém o mismatch; o trace o torna reproduzível e mostra interrupções em tempos diferentes. Não ajustei atributos com base em doze partidas. `make test` e duas execuções idênticas da matriz passaram. Evidência `.agent/evidence/ai-mirror-matrix-v1.md`; checkpoint `0023-ai-attack-event-trace.md`.


- Agentes de combate iniciais agora aceitam cinco políticas determinísticas (`aggressive`, `defensive`, `opportunistic`, `beginner`, `random_controlled`) e as decisões alimentam a arena AI-only real. Sementes estáveis por agente e estado do RNG no hash permitem replay. `ai_only_smoke` cobre repetição e diversidade de decisões. `make benchmark-styles` mede os seis pares do elenco-base em ambos os lados para cada estilo: 60/60 partidas completas, zero timeouts; duas execuções produziram relatório JSON idêntico. 27/30 pares estilo × espécie passaram simetria lateral e três divergiram. É evidência diagnóstica, não balanceamento: cinco de doze estilos, só quatro espécies-base, sem classes/elementos/fusões estratificados, intervalos estatísticos ou as 100.000 simulações exigidas. Evidência `.agent/evidence/ai-style-matrix-v1.md` e `.json`; nenhum gate aprovado.


- As doze categorias de agente da especificação agora têm políticas ligadas à arena AI-only. O `combo_specialist` agenda cadeias conectadas nas janelas reais tanto para o agente azul quanto para o vermelho. Smoke cobre cada política, replay e equivalência do modo rápido. A matriz cobre 12 estilos × seis pares de quatro espécies × dois lados = 144 combates completos, sem timeout; repetida duas vezes, gera JSON idêntico. Foram invariantes 58/72 comparações laterais; vitórias: Amber 66, Ember 47, River 28 e Moss 3. O padrão confirma desequilíbrio nesta amostra, não autoriza calibração nem gate. `combat_benchmark_fast_mode` preserva o resultado/hash final e pula trace por tick, HUD, efeitos, áudio e persistência de telemetria, permitindo escalar o runner. Limites: falta estratificar classes/elementos/fusões/progressão, executar 100.000 partidas, calcular intervalos/anomalias; support ainda não controla companheiros e long_range não tem projétil. Evidência `.agent/evidence/ai-style-matrix-v1.md` e `.json`.


- Laboratório de combate v3: arenas AI-only habilitam especiais e efeitos de classe/elemento nos dois lados; telemetria inclui cura, acertos, inícios e interrupções. A amostragem cíclica cobre 12 estilos, 12 classes e 12 elementos em 144 partidas completas, 48 pares classe-elemento × seis amostras. Matriz repetida duas vezes com JSON idêntico (`6546b63a145ff68d17626e9ae241703ff38c0e7f64b0518efcef3783c91f0508`); `make test` passou. Espelhos invariantes: 57/72. Ainda sem loadouts fundidos, progressão, equipe funcional para suporte, projétil de longa distância, 100.000 partidas ou gate de balanceamento.


- Laboratório AI-only v4: o agente vermelho agora aplica loadouts fundidos com estatísticas, mecânicas e efeitos de elemento; hash de simulação e telemetria incluem os loadouts de ambos os lados. Matriz base + fusões: 288/288 completas, 66 fusões de classe e 66 elementais cobertas; 113/144 pares de espelho invariantes. Duas execuções idênticas (`ab4cf9845741569372f4b2273d01b671ded618e5262a46470df531e079d94257`), `make test` passou e replay fundido dos dois lados é determinístico. Sem progressão/equipes, suporte funcional, projétil ou 100.000 partidas; sem gate de balanceamento.


- Conformidade inicial da curva de XP: `ProfileStore` lê coeficientes de `content/progression_rules.json` com fallback validado e usa `round(75 + 25L + 8L²)`. Smoke valida os limites 1/5/99/100, subida exata e persistência individual; `make test` passou. Isso não calibra recompensas por modo nem completa progressão. Evidência `.agent/evidence/progression-xp-curve-v1.md`.


- O agente `long_range` agora usa projétil determinístico com trajetória, colisão 2D, dano/status, cooldown e feedback visual; ambos os lados compartilham a simulação e telemetria de disparos/acertos. Smoke confirma colisão azul/vermelha, replay/hash e equivalência fast-mode. Na matriz de 288 combates, o estilo registrou 419 disparos/411 acertos (n=24); 115/144 espelhos invariantes. Repetição JSON idêntica (`38d73471bfd00f722dbff63920b2d7d4ec96d3c41bb3630a90ce3f56ea3d4fe1`), `make test` passou. O hit rate é alerta com amostra curta, não balanceamento.


- `arena.team_support_agent_v1` entrega suporte autônomo real aos companheiros de equipe: o agente identifica o aliado ativo com menor vida (até 78%) ou com queimadura, lentidão, raiz, stagger ou interrupção; aproxima-se, cura até 10 HP, remove queimadura/lentidão e concede 3 s de armadura. Cooldown de 5 s, cura/ações por lado na telemetria e estado/cooldown/estado RNG no hash. O registro de telemetria também passa a iniciar já na primeira luta. `team_arena_smoke` verifica cura e proteção azul/vermelha, cooldown e hash. `make test` passou (importação, onze smokes, validadores de assets/proveniência e conteúdo). Evidência `.agent/evidence/team-support-agent-v1.md`. É uma subunidade funcional, não completa cenários de equipe no laboratório, estratificação de progressão ou as 100.000 lutas; nenhum gate de equilíbrio aprovado.


- `arena.team_support_matrix_v1` integra lutas AI-only 2v2 reais à matriz por 12 políticas × seis pares de criaturas × duas orientações: 144 partidas 2v2, combinadas a 288 duelos, resultando em 432/432 completas, zero timeout. Cobriu as 12 classes e os 12 elementos; suportes registraram 218 ações e 2.620,661884 HP curados. Duas execuções idênticas: SHA-256 `f88a71646b4837993a617ed9317514f562884887ad23aba9e2e1f87d3e55b76c`. `make test` passou. A amostra mostra 102 vitórias azuis/42 vermelhas e apenas 42/72 vencedores mudando de lado nos espelhos de equipe; isso é uma anomalia para investigação, não aprovação nem tuning de equilíbrio. Ainda faltam progressão estratificada e 100.000 lutas. Evidência `.agent/evidence/ai-style-matrix-v1.md/json`.


- `arena.ai_team_nearest_target_v1` atualiza a decisão do agente vermelho para considerar o oponente ativo mais próximo, incluindo companheiros, mantendo snapshots de tick-start quando enfrenta o primário em 1v1. A matriz repetida ficou idêntica: 432/432, zero timeout, SHA-256 `ce891e76f7d6068f98750ae139d74a97e3f24f6fe823db74ccb33203164541c9`; `make test` passou. Em 2v2, o resultado mudou de viés azul (102–42) para viés vermelho (49–95); 43/72 espelhos trocam o vencedor, 29 favorecem o mesmo lado. Isso diagnostica sensibilidade à seleção de alvo, não equilíbrio; causa raiz segue aberta e nenhum gate aprovado. Evidência atualizada `.agent/evidence/ai-style-matrix-v1.md/json`.


- `arena.team_target_trace_v1` cria `make trace-team-target`, um trace determinístico de duas lutas 2v2 espelhadas com posições, HP, estados, alvos, projéteis e eventos de telemetria. O par long-range terminou com vitórias azuis em ambas orientações; os líderes registraram 12/11 disparos/acertos azuis vs 2/2 vermelhos numa orientação e 12/12 vs 7/7 na outra. Em um trace o alvo vermelho ficou a 142,32 (abaixo do mínimo 145) no tick 270. Repetido byte-idêntico, SHA-256 `973dcda956ba3d82d6adaff835141a0c3ecd2a6b705a16e69e4e86b3e2a57333`. É indício para capturar intenção de movimento e ampliar a amostra, não causa raiz ou balanço. Evidência `.agent/evidence/ai-team-nearest-target-trace-v1.md/json`.


- `arena.ai_ranged_disengage_v1` corrige o gate de movimento da IA vermelha: o estilo `long_range` agora pode executar recuo abaixo de 145 unidades mesmo quando a hitbox corpo a corpo já intersecta o alvo. Trace de decisão, desligado por padrão, captura alvo, distância, intenção e ações; em dois espelhos validou 89 e 67 recuos e elevou os disparos vermelhos de 2 para 6 no primeiro confronto. Matriz repetida: 432/432, zero timeout, SHA-256 `bd173e66533b691fa18a07814fb0fec7d4b05b0785c140edcc279aed44928118`. O viés 2v2 global continua 48–96 vermelho, portanto nenhum gate de equilíbrio foi aprovado. `make test` passou. Evidência `.agent/evidence/ai-style-matrix-v1.md` e `.agent/evidence/ai-team-nearest-target-trace-v1.md/json`.

- `progression.pvp_level_isolation_v1` adiciona um smoke headless reproduzível: duelo-base AI-only Ember Fox × Moss Badger sob perfis individuais nível 1 e 100, mais replay nível 1. Telemetria e SHA-256 do estado final coincidem nos três jogos (`3d7481068fa9cca00c6b199084d913ee58e837bebff2eaede906384bed2d8f60`), demonstrando que o nível do perfil não escala esse combate-base atual. É diagnóstico, não implementação de normalização. O orçamento competitivo não está definido nem aplicado; evolução, equipamento, fusões, equipes e dimensões completas da especificação não foram cobertos. `make test` passou com o novo smoke. Evidência `.agent/evidence/progression-pvp-isolation-v1.md/json`.

- `arena.class_stat_runtime_v1` torna operacionais os cinco atributos de classe no combate: ataque/dano e mobilidade/velocidade permanecem ativos; defesa reduz/eleva dano recebido, controle altera duração de status e suporte altera cura. Coeficientes explícitos e limites ficam em `content/combat_tuning.json`; validator e smokes cobrem fórmulas e aplicação real. A matriz foi repetida duas vezes: 432/432 completas, JSON igual, SHA-256 `51d0b16e8d81bcda8bfdd97ed6af8f882a7457051d41abb745e586b11f0fcb76`. Ainda há vantagem vermelha (duelo 168–120; 2v2 92–52), portanto coeficientes provisórios e nenhum gate aprovado. Evidências `.agent/evidence/class-stat-runtime-v1.md` e `.agent/evidence/ai-style-matrix-v1.md/json`.

- `arena.class_capacity_normalizer_v1` aplica no laboratório uma soma fixa de 15 pontos aos ratings de classe (ataque, defesa, mobilidade, controle, suporte), por projeção bounded water-filling em [1,5]. Inclui fusões e provedores de suporte, adiciona regra ao hash, valida schema e confirma soma exata em smoke. Duas matrizes — antes/depois do cache — foram byte-idênticas: 432/432, zero timeout, SHA-256 `9ec17d755b0945055e6e12dbe9ecdcba7a8b1320cd8eb870753dd9f5428b54dc`. A amostra continua com vantagem vermelha: duelo 168–120, equipe 91–53. É normalização parcial só de classe no laboratório; não é modo competitivo nem cobre todas as capacidades da especificação. `make test` passou. Evidência `.agent/evidence/competitive-class-capacity-v1.md/json` e matriz v10.
- `arena.creature_profile_capacity_v1` amplia o laboratório de capacidade experimental: perfil de espécie (`base_damage`, `special_damage`, `speed`, `reach`) convertido a 12 pontos totais, ratings 1–5, bounded water-filling e conversão inversa para intervalos do roster. O runner aplica antes da arena e registra regra/perfis no hash; cliente segue sem modo competitivo normalizado. Smoke/validador e `make test` passaram; matriz completa repetida deu JSON idêntico (`171aa364…`), 432/432 sem timeout. Persistem viés vermelho e dimensões/custos de especificação ausentes; nenhum gate aprovado. Evidência em `.agent/evidence/competitive-creature-profile-capacity-v1.md` e `.agent/evidence/ai-style-matrix-v1.md`.
- `arena.energy_economy_v1` implementa energia para Element Burst: 100 máximo, 5/s, custo 30 com multiplicador da fusão. Player e IA vermelha AI-only pagam ao iniciar; saldo insuficiente bloqueia, HUD mostra energia/estado, telemetria soma custo e hash inclui regra e saldo. Smoke e validador cobrem custos/regen/teto. `make test` passou e a matriz repetida teve 432/432, zero timeout, SHA `e379509a…`; vitória ficou 179–109 duel/95–49 equipe para vermelho. Parâmetros provisórios, energia ainda fora do orçamento total competitivo e sem gate de balanço. Evidência `.agent/evidence/energy-economy-v1.md/json`.
- `arena.creature_health_capacity_v1` acrescenta `max_hp` ao roster e ao orçamento de perfil de criatura (15 pontos para cinco atributos). HP inicial, cura e agregados de equipe respeitam o máximo ativo; elenco normal permanece com 100 HP, laboratório aplica a versão normalizada. Runner garante soma e HP inicial azul/vermelho; validador cobre faixa. `make test` e duas matrizes passaram (432/432, SHA `dc1312de…`). Resultado misto (110 espelhos invariantes, 26 ICs marginais), sem gate de balanço. Evidência `.agent/evidence/competitive-health-capacity-v1.md` e `.agent/evidence/ai-style-matrix-v1.md`.
- `arena.creature_recovery_combo_capacity_v1`: pool de criatura ampliado a 21 pontos/7 ratings; recuperação deriva do intervalo pós-impacto e ajusta duração ativa, potencial de combo deriva de dano acumulado/janela e ajusta hits 2+. Smoke requer efeito runtime e o validator ancora faixas ao roster. `make test` e duas matrizes passaram: 432/432, zero timeout, hash `1b83db4c…`; duel red 171–117, equipe red 90–54. Sem aprovação de balanço; pool ainda não unificado com classe/energia e faltam DPS/invuln/cura/sinergias/passivos. Evidência `.agent/evidence/competitive-recovery-combo-capacity-v1.md/json`.

## Capacidade parcial: DPS e invulnerabilidade (2026-12-04)

O laboratório de perfil AI-only usa 27 pontos em nove ratings (vida, força, dano especial, velocidade, alcance, recuperação, potencial de combo, DPS e invulnerabilidade). Os ratings efetivos ficam no perfil e na assinatura de simulação. DPS usa dano base por duração do ataque mais dano especial por ciclo de energia; seu multiplicador afeta dano de player e rival. Invulnerabilidade escala dash e janelas de recuperação. Validator, smoke e runner verificam soma, bounds, aplicação runtime e repetição. `make test` passou e a matriz repetida concluiu 432/432 (288 duelos, 144 equipes), JSON idêntico SHA-256 `4e024e0d72321f46dee7b220d6df925f8a72c5765fd9c60e7516392ff7f57af0`. Duelos: 167–121 vermelho; equipes: 83–61 vermelho; 35 divergências laterais e 24 alertas Wilson. É diagnóstico com forte viés residual, não gate de balanceamento. O pool de 15 pontos de classe e o de 27 de criatura seguem separados, energia fica fora do total e cura/sinergias/passivos, modo competitivo do cliente e benchmark de 100.000 combates seguem pendentes.

## Energia no perfil parcial de capacidade (2026-12-04)

Cada espécie declara `max_energy`; o rating de energia passou a integrar o pool experimental de criatura, agora 30 pontos/10 dimensões. A normalização define reserva/teto inicial e escala regeneração e custo do especial por efeitos limitados. HUD, gasto, regen e hash usam os valores por criatura. `class_mechanics_smoke`, `validate_content.py` e `make test` passaram. Duas matrizes repetidas: 432/432 completas, SHA-256 `e3a4e30af7ac29f31ffda879f11fa932fbffb51799ce78719104739ebdababf0`; duelos 168–120 e equipe 85–59 para vermelho; 36/144 pares laterais divergiram. Resultado diagnóstico, sem gate. Pools de classe (15) e criatura (30) seguem separados; cura, sinergias, passivos, modo competitivo e 100.000 partidas seguem pendentes.

## Projeção comum para orçamento de capacidade (2026-12-04)

`CompetitiveCapacity.project` reúne a projeção bounded water-filling usada pelos normalizadores parciais de classe e criatura. `combat_tuning.json` agora descreve as 15 dimensões obrigatórias, binding de fonte, faixa, direção e efeito-alvo; o ponto neutro é 3 em cada dimensão (schema de 45 pontos). Smoke dedicado prova rating neutro, tradeoff especializado, limites e determinismo. Validador e `make test` passaram; a matriz repetida deu 432/432 completas, SHA JSON `e6ac3f28e9e5d25de4a4997fa203fd038cc4a6dbe9fd4649b484b44963bfede3`. Limite explícito: o schema unificado ainda não está conectado ao loadout; a matriz usa os pools separados de classe 15 e criatura 30. Duelos 168–120 e equipes 85–59 favorecem vermelho; nenhum gate aprovado. Próxima unidade integra fontes e efeitos para as quinze dimensões no runtime.


- **Capacidade unificada no laboratório AI-only (2026-12-04):** cada perfil de combate recebe uma projeção bounded water-filling de 45 pontos nas quinze dimensões do schema. Espécie, classe, elemento e fusões abastecem as fontes; vida, energia/economia, dano, velocidade, stats de classe, alcance, recuperação, combo, DPS, invulnerabilidade, cura, sinergias e passivos têm bindings de runtime. O laboratório desativa os dois pools parciais legados. Smokes cobrem ambos os lados, fusões, suporte e hash. `make test` passou e a matriz de 432 lutas repetiu byte a byte (SHA-256 `5dd3fb1656968b124fe8f4733ae6636d1f2b2e2391ea1f1609b0a351bbb2af0e`). Equipamento, progressão e modo competitivo cliente ainda não foram integrados. Evidência `.agent/evidence/unified-loadout-capacity-runtime-v1.md`; checkpoint 0045.


- **Trial competitivo local com loadout emprestado (2026-12-04):** o botão `COMPETE` abre seleção de criatura-base, classe e elemento; luta humano vs IA local com classe/elemento espelhados e orçamento unificado de 45 pontos nos dois lados. O ruleset v0.1.0 é protótipo não ranqueado. O fluxo não concede progresso e restaura o estado anterior ao sair. Smoke cobre draft, combate, soma/limites e isolamento; captura 1280×720 revisada. Torneio segue separado. Falta adicionar fusões, equipamentos/progressão, modalidades casual/livre/online e completar balanceamento/gates. Evidência `.agent/evidence/competitive-borrowed-loadout-local-v1.md`; checkpoint 0046.


## Fusões emprestadas no trial local (2026-12-04)

O draft `COMPETE` oferece as 66 fusões de classe e as 66 elementais junto das escolhas-base. A fusão substitui o poder-base correspondente e é aplicada igualmente ao humano e à IA. O vetor unificado continua com 15 dimensões/45 pontos por lado; evolução e progressão permanecem desligadas. Smoke, validadores e `make test` passaram. Duas matrizes terminaram 432/432 e repetiram byte a byte (SHA-256 `5cb8156f1412c036413d869c6e1b2997e8b07d2677fdc2074e0706d3e718b29c`); vantagem diagnóstica vermelha 168–120 nos duelos, 92–52 nas equipes e 32 espelhos divergentes. Nenhum gate aprovado. Checkpoint 0047.


## Fontes emprestadas de equipamento e progressão (2026-12-04)

O trial `COMPETE` agora oferece um amuleto opcional emprestado em um slot universal: seis peças com modificadores nos ratings competitivos. O nível persistido da criatura selecionada determina uma entre quatro faixas (sprout 1–10, trail 11–30, adept 31–60, elder 61–100). O mesmo amuleto e a faixa são aplicados ao oponente IA antes do projetor bounded-water-filling; ambos mantêm exatamente 45 pontos e 15 dimensões. Inputs, modificadores, regras e ratings efetivos integram o hash. XP e perfil continuam sem alteração no trial.

O laboratório amostrou sete estados de equipamento (sem item + seis itens) × quatro faixas em 432 combates; as 28 combinações tiveram 8–12 duelos e 4–6 lutas de equipe. Duas execuções foram byte-idênticas, SHA-256 `6327a081164d3f65778b91d25fb62bbb5e1b9e498f41ff05a4d768e621fe028c`; vermelho venceu 165–123 nos duelos e 91–53 nas equipes; 31/144 espelhos divergiram. É amostra curta e enviesada, sem aprovação de equilíbrio. `make test`, smoke com nível 25 e fronteiras de faixa, validador, análise derivada repetida e captura OpenGL passaram. O catálogo é somente empréstimo competitivo: inventário/economia PvE não estão implementados. Evidências `.agent/evidence/competitive-loadout-equipment-progression-v1.md/json`, matriz v21 e análise de fontes; checkpoint 0048.
## Arena Casual e Arena Livre — protótipo local (2026-12-04)

Foi adicionada seleção explícita entre Exhibition, Casual e Free. Casual escolhe um rival da faixa de experiência mais próxima e ordena candidatos por diferença de poder e ID estável; os níveis persistidos ajustam vida, dano base/especial, velocidade e alcance. Free requer confirmação com aviso de vantagem por nível, usa a mesma progressão sem normalização e mantém as recompensas locais normais de partida. Ambos têm estado distinto no hash. Exhibition restaura o roster-base; COMPETE e torneio continuam separados.

Verificação: `tests/arena_ruleset_smoke.gd` cobre seleção, rival, crescimento, hashes distintos, aviso/cancelamento, persistência de nível/XP/histórico e retorno a Exhibition. `make test` passou, incluindo validadores de conteúdo e assets. Evidência em `.agent/evidence/arena-rulesets-local-v1.{md,json}` e log `.agent/logs/arena-ruleset-smoke.log`.

Limites explícitos: matchmaking é local contra IA e usa apenas nível e poder calculado do roster atual. O perfil ainda não possui inventário ou equipamento persistente; portanto as faixas de equipamento exigidas pela especificação continuam pendentes. O coeficiente de crescimento é provisório, ainda sem calibração por laboratório. Isso não aprova gate de arena ou equilíbrio.

## Linha de base do laboratório v22 (2026-12-04)

`make benchmark-styles` foi executado duas vezes após a inclusão de inputs do ruleset no hash. Ambas as matrizes produziram JSON idêntico, SHA-256 `fad1b408318c216155f487e1d6788102213225bcfe0ee7dbdaef55ed69b50859`, com 432/432 combates completos (288 duelos, 144 equipes), cobertura de 12 estilos/classes/elementos, 66 fusões de cada catálogo, e sete equipamentos × quatro faixas de progressão no draft normalizado. Resultado: azul/vermelho 123/165 nos duelos e 53/91 em equipes; 31/144 espelhos divergiram. É a mesma semente em ambas execuções, logo valida determinismo e não aumenta n estatístico. O viés permanece e nenhum gate foi aprovado. Evidências v22. A meta obrigatória de 100.000 confrontos continua pendente.

## Runner estratificado e retomável do laboratório de combate

`tools/run_ai_combat_benchmark.py` orquestra lotes completos de 432 confrontos usando Godot headless, varia uma seed por lote, aplica limite de 180 s e valida contagens/timeouts antes de persistir agregados atômicos. O manifesto contém fontes/regras hashadas, métricas e distribuições de duração/dano, sumários por estilo/classe/elemento/fusão/equipamento/faixa, ICs Wilson e anomalias. É retomável após interrupção e recusa misturar manifestos com mudanças de regra/fonte. A matriz agora cruza 12 estilos: seis adversários por estilo/lote, pareados em orientação inversa; as seeds rotacionam classe, elemento, fusão e fontes. Smoke de dois lotes em processos distintos completou 864/864 e provou retomada; `make test` passou. Nesse smoke, vermelho venceu 492–372 (IC Wilson 0,536–0,602); equilíbrio está reprovado para investigação e nenhum gate é aprovado. O ensaio obrigatório de 100.000 ainda está pendente; `make benchmark-combat-100k` buscará 100.224 jogos.


## Trilha original do Bosque Mosslight

- `tools/generate_audio.py` produz loop local determinístico de 16 s para exploração, registrado em `assets/audio/manifest.json`; duas gerações deram o mesmo SHA-256 `963319655988ac0a7762273e8ce9e730471991ae0683651ba6901fe2e1122542`. O validador confere duração, canal e sample rate.
- A cena toca o loop em execução com janela. O primeiro teste encontrou `AudioStreamPlaybackWAV` órfão porque `OS.has_feature("headless")` não identifica este backend; a cena agora consulta `DisplayServer.get_name()` e não carrega som em headless. O smoke adicional em Xvfb confirmou `playing=true` e loop no runtime gráfico; os smokes headless de bosque, loja e fluxo de cenas e os validadores passaram sem vazamento de áudio. Xvfb emitiu avisos de driver X11/V-Sync.
- Evidência `.agent/evidence/mosslight-audio-v1.md`, checkpoint `0056-mosslight-audio.md`. Revisão auditiva subjetiva, controle de volume e mixagem entre biomas seguem pendentes; nenhum gate aprovado.


## Minigame 1/12 — Corrida terrestre

- `M` no bosque abre Sementes no Vento. A corrida 2D tem três faixas, colecionáveis, troncos/raízes, sprint com fôlego, esquiva, rival texugo, três dificuldades, tutorial, placar, fim, recorde local, replay e retorno por Escape. Vitória e participação concedem XP/moeda uma vez por dia por criatura/dificuldade, guardados pela chave idempotente da bolsa.
- Sprites animais reais e sinal de largada musical original sintetizado. Smokes de corrida, bosque, loja e fluxo completo de cenas passaram; captura 1280×720 inspecionada; validadores passaram. Evidência `.agent/evidence/ground-race-minigame-v1.md`, checkpoint 0057.
- GATE-14 está `IN_PROGRESS` (1/12); outras onze modalidades, suas artes/sons e a validação integral permanecem obrigatórias. Nenhum gate aprovado.


## Minigame 2/12 — Caça às Sementes

- `N` no bosque abre caça diária reproduzível: o animal selecionado percorre o mapa ilustrado, segue pistas de calor/direção/distância, escava caches, compete contra o temporizador e ganha pontos. Três dificuldades escolhem 3–5 caches e tempos diferentes. Há vitória/derrota, recorde local, replay e saída para o bosque.
- Recompensas diárias de participação/vitória usam claims idempotentes, XP e Grove Tokens; chime original toca ao descobrir sementes. Smokes de regras e fluxo, smokes de bosque/loja, captura OpenGL e validadores passaram. Evidência `.agent/evidence/treasure-hunt-minigame-v1.md`; checkpoint 0058.
- GATE-14 segue `IN_PROGRESS` (2/12). Dez minigames e validação global continuam pendentes; nenhum gate aprovado.


## Minigame 3/12 — Mira de Sementes

- `P` no bosque abre desafio de mouse em clareira 2D. Doze alvos-semente móveis, três níveis que ajustam velocidade/tolerância/tempo, meta de oito acertos em até 16 disparos, bônus de precisão, vitória/derrota, recorde por criatura/dificuldade e replay. Escape retorna ao bosque.
- Recompensa diária de XP/Grove Tokens é idempotente; chime original toca ao acertar. Smoke de regras, fluxo com os três minigames, smokes de exploração/loja, captura OpenGL e validadores passaram. Evidência `.agent/evidence/precision-trial-minigame-v1.md`; checkpoint 0059.
- GATE-14 segue `IN_PROGRESS` (3/12); faltam nove jogos e validação de gate. Nenhum gate aprovado.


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

- Modo local 2×2 com criatura selecionada e aliado contra dois NPCs animais. Implementa bandeiras, corrida/guarda autônomas, recuperação do aliado, dash, interação, placar melhor de três, dificuldade, empate, recordes, replay e recompensas diárias idempotentes.
- Acesso `C` no bosque; retorno `Escape`. Sinais originais para largada e ponto; captura OpenGL 1280×720 revisada.
- `make test`, smoke focal, fluxo com oito minigames, validadores e checagem de whitespace passaram. Evidência `.agent/evidence/flag-capture-minigame-v1.md`; checkpoint 0064.
- GATE-14 permanece parcial em 8/12; quatro minigames e critérios globais pendem. Nenhum gate aprovado.

## 2026-12-04 — Laboratório AI-only de combate: 100.224 lutas

- Runner retomável concluiu o alvo de 100.000 em 232 seeds, zero timeouts: 66.816 duelos e 33.408 lutas de equipe. Geral: Azul 43.613, Vermelho 56.611.
- Auditoria de estilos, 12 classes/elementos, 66 fusões de cada tipo, 28 estratos de equipamento/progressão e 144 pares de estilos está em `.agent/evidence/ai-combat-benchmark-100k-v1.md/json`. Há 41 anomalias registradas, incluindo viés estatístico de lado vermelho.
- Execução concluída não implica equilíbrio: intervalos e resultados são autocompetição AI-only; balanceamento, identificação causal, amostras independentes e gates de arena continuam pendentes. Sem tuning automático.

## 2026-12-04 — Minigame 9/12: Sobrevivência por Ondas

- Criei acesso dedicado `V` no bosque com tutorial que pausa o combate, três dificuldades, batalha na arena 2D real, dez ondas finitas e condição de vitória; falha ocorre por nocaute. A saúde persiste entre ondas e equipes inimigas crescem/ganham capacidade.
- Recorde por criatura/dificuldade, replay, XP/token diário idempotente e sons originais sintetizados. Captura OpenGL 1280×720 repetida e revisada.
- `make test` passou integralmente, junto aos smokes de regras, cena e equipe e validadores. Evidência `.agent/evidence/survival-waves-minigame-v1.md`; checkpoint 0065.
- GATE-14 permanece parcial em 9/12, sem aprovação. Restam Futebol de Criaturas, Arena Knock-out e Expedição Cooperativa Temporizada.

### Proveniência do benchmark

A execução AI-only de 100.224 jogos continua válida como baseline de sua própria versão hashada, mas `scripts/arena.gd` mudou nesta unidade para oferecer dificuldade e limite finito ao minigame. Por integridade de versão, não misturar amostras futuras; criar nova execução versionada antes de avaliar o gate de balanceamento.

## 2026-12-04 — Minigame 10/12: Futebol de Criaturas

- Criei futebol animal 2×2 acessível por `Y`, com campo e gols 2D, posse, passe, chute, goleiro, rival corredor, interceptações, física de bola, vitória ao marcar três gols e cronômetro com empate.
- Três dificuldades, vantagem de velocidade da River Otter e chute forte do Moss Badger, recorde por criatura/dificuldade, replay e prêmio diário idempotente de XP/tokens. Áudio original de apito inicial, chute e gol.
- `make test`, smoke focal, fluxo de dez minigames, captura OpenGL repetida/revisada, validadores e teste unitário passaram. Evidência `.agent/evidence/creature-football-minigame-v1.md`; checkpoint 0066.
- GATE-14 parcial em 10/12. Faltam Arena de Expulsão, Expedição Cooperativa Temporizada e pacote de aceitação integral.

## 2026-12-04 — Minigame 11/12: Arena de Expulsão

- Ring-out 2D local com quatro animais, três níveis de dificuldade, golpes que acumulam dano e impulso, dash, último sobrevivente e desempate por dano no cronômetro. River Otter tem mobilidade superior; Moss Badger tem mais força e resistência a impulso.
- Tutorial, HUD, vitória/derrota/empate, recorde por criatura/dificuldade, replay, XP e tokens diários idempotentes, entrada `K` e retorno Escape. Três efeitos sonoros originais.
- Import e áudio determinístico, smoke focal, fluxo das onze modalidades, captura OpenGL 1280×720 repetível e inspecionada, `make test` e validadores passaram. `.agent/evidence/knockout-arena-minigame-v1.md`; checkpoint 0067.
- GATE-14 continua parcial em 11/12. Falta Expedição Cooperativa Temporizada e a validação global; nenhum gate aprovado.

## 2026-12-04 — Minigame 12/12: Expedição Cooperativa Cronometrada

- Rota diária determinística de Mosslight com três santuários sequenciais, quatro tipos de objetivo, barra de trabalho conjunto, tempo limite e pontuação. O companion Moss Badger acompanha a criatura selecionada e acelera a cooperação quando está perto.
- Incluídos modo solo com parceiro IA e modo local para dois jogadores (P1 WASD/E; P2 setas/Enter), três dificuldades, vitória/retirada, recorde, replay e recompensas diárias idempotentes. Entrada `J`, retorno Escape, fundo Mosslight e três sons originais.
- Corrigida a suíte de regressão para executar os 12 smokes de minigame. `make test` passou com fluxo de doze cenas, validadores de conteúdo/assets e unit tests; captura OpenGL repetível e revisada. `.agent/evidence/cooperative-expedition-minigame-v1.md`; checkpoint 0068.
- GATE-14 agora tem 12/12 fatias com evidência. Permanece `IN_PROGRESS` até a revisão transversal de qualidade, competitividade e balanceamento; nenhum gate aprovado.

## 2026-12-04 — GATE-14 verificado

- Produzida matriz formal para as 12 modalidades da seção 33, referenciando relatórios, smokes e capturas 1280×720 com SHA-256. `make test` executa os doze smokes e passou com exit code 0; log reproduzível arquivado em `.agent/logs/gate14-minigames-make-test.log`.
- Revisão condicional de competitividade: catálogo sem partidas ranqueadas/matchmaking humano. Provas são locais contra IA, puzzles individuais ou cooperação. Registros são locais por criatura/dificuldade; não foi alegada igualdade competitiva online.
- GATE-14 marcado `VERIFIED` no pacote `.agent/reports/gate-14-minigames-acceptance-v1.md`. Auditoria v14: 1 verificado, 15 em progresso, 5 não iniciados. Limitadores (playtest subjetivo, multiplayer online e balanceamento geral) continuam associados a outros requisitos/gates.

## 2026-12-04 — Auditoria inicial de áudio

- Inventariados 27 WAVs: um tema de exploração de 16 s, uma cama de arena de 8 s e 25 efeitos curtos; manifesto com hashes/proveniência e validator passa.
- GATE-15 continua pendente: requisito de pelo menos 16 faixas compostas não atendido, sem controles separados de bus, nem catálogo completo de combate/elemento/ambiente/vocalizações. Emenda de loop e volume percebido ainda não foram revisados.
- Plano modular e lacunas em `.agent/evidence/audio-catalog-audit-v1.md`; checkpoint 0070. Próxima unidade: biblioteca de música original.

## Camas ambientais de áudio v1

- `tools/generate_audio.py` cria cinco loops de ambiente originais de 12 s: água, vento, chuva, caverna e festival. São WAV mono PCM16/22,05 kHz, síntese periódica sem samples externos, com título/tipo/duração/hash e proveniência no manifesto.
- `AudioSettings` mantém player independente no bus Ambience, troca loops sem sobreposição e deixa seleção headless silenciosa. Corrida aquática escolhe água; circuito aéreo escolhe vento. Arena, bosque e demais minigames limpam o loop contextual anterior; arena mantém sua cama local.
- `tools/validate_audio_catalog.py` valida os cinco eventos, integridade, duração, formato, teto de pico e bordas silenciosas. `make verify-audio-runtime` verifica playback, loop e substituição dos cinco loops em janela virtual. `make test` passou.
- Chuva, caverna e festival ainda não têm cenas próprias; seus assets estão produzidos e validados, mas aguardam integração por contexto. Nenhum gate foi promovido e não há aprovação auditiva subjetiva.

## Paleta de cues elementais v1

- Produzi 12 cues sintetizados distintos para os elementos já definidos e liguei o cue do impacto especial ao elemento ativo da criatura. O manifesto e o validador checam cobertura integral, proveniência, integridade e dados de áudio únicos.
- Smoke focal percorre todos os 12 roteamentos; `make test`, validadores e duas gerações determinísticas passaram. Evidência `.agent/evidence/audio-elemental-cue-palette-v1.md`; checkpoint 0076.
- GATE-15 continua pendente: mixagem e emendas precisam de revisão auditiva, três camas ainda aguardam cenas próprias e outras variações de defesa/esquiva/fusão são trabalho restante.

## Cues separados de fusão v1

- A arena diferencia fusão de classes e fusão de elementos com dois cues originais, timbres próprios e seleção nos respectivos comandos. Validador exige ambas as variantes.
- Smoke focal, geração determinística, `make test`, validadores e `git diff --check` passaram. Evidência `.agent/evidence/audio-fusion-cues-v1.md`; checkpoint 0077.
- Snapshot do Roadmap agora reflete os 16 temas, 29 SFX e cinco camadas ambientes. GATE-15 permanece pendente de variações de defesa/esquiva, integração contextual e avaliação auditiva.

## Variações de defesa e esquiva v1

- Contra-ataque temporizado tem um cue próprio; esquiva para cima/baixo seleciona sons distintos e a esquiva lateral preserva o som anterior. O manifesto e o validador cobrem os três casos.
- Smoke focal, geração determinística duas vezes, `make test`, validadores e `git diff --check` passaram. Evidência `.agent/evidence/audio-defense-dodge-variants-v1.md`; checkpoint 0078.
- GATE-15 continua pendente de contextos reais para as camas/faixas restantes e revisão auditiva de mix, espacialização e emendas.

## Entrada inicial e menu 2D v1

- Configurei `scenes/main_menu.tscn` como cena inicial, com título, cenário Mosslight, quatro retratos animais e navegação real para exploração, arena rápida, corrida terrestre, áudio e sair. A faixa `music_menu_theme.wav` toca neste contexto; Escape retorna da exploração.
- Main-menu smoke cobre os fluxos e `make test` passou. Captura OpenGL 1280×720 foi produzida e inspecionada. Evidência `.agent/evidence/main-menu-entry-v1.md`; checkpoint 0079.
- A seção 34 continua incompleta: vários destinos ainda exigem sistemas jogáveis, detalhados na evidência; GATE global não promovido.


## Hub local dos doze minigames v1

- O menu ganhou acesso a um hub com doze destinos para cenas existentes; cada rota é validada e o smoke inicia Bluecurrent Race, depois retorna ao hub e ao menu.
- Capturas OpenGL 1280×720 do menu e do hub revisadas; `main_menu_smoke`, suíte integral `make test`, validadores e `git diff --check` passaram. Evidência `.agent/evidence/minigames-hub-v1.md`, checkpoint `0080-minigames-hub.md`.
- Isto fecha a navegação local para os minigames. A seção 34 ainda está incompleta; não implica aprovação de gate adicional.


## Coleção local das criaturas v1

- O menu abre uma coleção derivada do catálogo real de quatro espécies e do `ProfileStore`: retratos, classe/elemento, nível, XP, partidas, vitórias e nível do caminho evolutivo. A escolha altera o `GameState` compartilhado.
- Smoke verifica navegação, quatro espécies, progresso, seleção, retorno e limite do botão na viewport. `make test`, validadores e captura OpenGL passaram; capturas do menu e coleção revisadas. Evidência `.agent/evidence/creature-collection-v1.md`, checkpoint `0081-creature-collection.md`.
- Escopo é o roster atual de quatro espécies. Bestiário completo e destinos restantes da seção 34 seguem pendentes.


## Núcleo determinístico do RPG por turnos v1

- Adicionado `scripts/rpg_battle.gd`, um motor de domínio headless para partidas locais de 1×1 a 4×4, lendo atributos do catálogo de espécies e regras versionadas. Inclui iniciativa determinística, ataque single-target, guarda, cura limitada, passagem, validação, nocaute, vitória e hash SHA-256 por estado.
- O smoke cobriu os quatro tamanhos, legalidade de ação/alvo, guarda/cura e replay idêntico. `make test` integral e validadores passaram. Evidência `.agent/evidence/rpg-turn-engine-core-v1.md`, checkpoint `0082-rpg-turn-engine-core.md`.
- É somente o primeiro slice: posicionamento, sinergias, estados, ações coletivas, interface e persistência seguem ausentes; GATE-10 não foi aprovado.


## Formação, proteção e troca de posições no RPG v1

- Cada equipe ocupa até quatro posições 2×2. O elenco usa a retaguarda enquanto a linha frontal estiver viva; elementalist/sharpshooter podem alcançá-la. `legal_targets()` serve regras e futura UI.
- `protect` intercepta o próximo ataque contra um aliado; `swap` troca slots. A proteção expira após a interceptação ou ativação seguinte do protetor. Ações ilegais são rejeitadas sem alterar estado/turno. Parâmetros vêm do JSON versionado.
- Smokes táticos/replay e `make test` passaram. Corrigido teardown do smoke de áudio para encerrar seus players curtos. Evidência `.agent/evidence/rpg-formation-protection-v1.md`, checkpoint `0083-rpg-formation-protection.md`. Estados, sinergias, ambiente, habilidades conjuntas e UI seguem pendentes.


## Estados e sinergias do RPG v1

- `content/rpg_synergies.json` define receitas para fogo+vento, água+vento e guardião+místico, com recursos/custos e alvos. O motor cria sinergias apenas quando há parceiro vivo e recursos disponíveis.
- Burn causa dano no início de duas ativações; dampened reduz os dois próximos golpes; a receita guardião+místico cura e concede guarda. Tick/consumo entram no histórico e no hash de replay. `rpg_battle_smoke` e `make test` integral passaram. Evidência `.agent/evidence/rpg-status-synergy-v1.md`, checkpoint `0084-rpg-status-synergy.md`.
- São três receitas demonstrativas, sem balanceamento global. Ambiente, ações conjuntas, IA, interface, persistência e GATE-10 integral seguem pendentes. O smoke de áudio ainda imprime aviso ObjectDB não fatal; a suíte retorna código 0.


## Ambientes e ações conjuntas do RPG v1

- `content/rpg_environments.json` adiciona Mosslight Grove, Ember Cairn e Floodplain; as regras de combate sobem para `0.4.0`. Cura por afinidade e modificadores de dano elemental são aplicados em campo e por ativação.
- Sinergias exigem participante e parceiro vivos, compatíveis, com recursos/carga disponíveis e slot de formação válido. Ambos pagam energia e uma carga; o histórico e o hash registram os participantes. Smoke combina sinergia/ambiente com interceptação, redução por guarda e tick de status; a vitória é conferida antes de avançar o turno.
- Smokes cobrem todos os modificadores/cura catalogados, custo dos dois aliados, participantes, ação terminal e replay de sinergia em ambiente. `make test` passou integralmente. Evidência `.agent/evidence/rpg-environment-joint-actions-v1.md`, checkpoint `0085-rpg-environment-joint-actions.md`.
- A amostra de ambientes/receitas ainda é pequena e sem balanceamento estratégico validado. IA, interface, seleção/persistência e GATE-10 completo seguem pendentes.


## Fluxo local jogável do RPG v1

- O menu abre `scenes/rpg_battle.tscn`: setup permite escolher tamanho 1×1–4×4, roster único de até quatro criaturas para cada lado e campo. A tela mostra as duas formações 2×2, HP/energia/status, iniciativa e ações/alvos legais; sinergias apontam parceiro e alvo.
- O jogador comanda Blue; Red usa política determinística de prioridade por sinergia, cura, ataque, reposicionamento, guarda e passagem. Alvos legais recebem foco navegável. Resultado tem saída para menu e novo setup.
- Ao terminar, `ProfileStore` registra partida/vitória da equipe azul e XP de quem participou; contribuidores de sinergia contam como participantes. Uma guarda impede repetição por redesenho. Smoke isolou e recarregou o perfil e verificou a recompensa de 125 XP numa vitória ativa 1×1.
- `main_menu_smoke`, `rpg_battle_ui_smoke`, `make test` e validadores passaram. Capturas do menu/setup/formação em 1280×720 foram revisadas. Evidência `.agent/evidence/rpg-playable-battle-flow-v1.md`, checkpoint `0086-rpg-playable-battle-flow.md`.
- Ainda faltam arquivo versionado de replay/histórico, avaliação de equilíbrio da IA, mais espécies/receitas e critérios restantes do GATE-10.

## Ledger de partidas táticas v1

- `scripts/rpg_battle_ledger.gd` persiste partidas encerradas em schema versionado com ID determinístico SHA-256 sobre payload canônico, seed, versões de regras/catálogos, ambiente, equipes, eventos, resultado e hash final. Carga rejeita estruturas inválidas, versões incompatíveis, campos desconhecidos e payloads cujo ID não confere; replay recompõe o resultado a partir das ações na ordem original.
- Ações preservam alvo solicitado e alvo resolvido após proteção. Eventos derivados de ticks são validados e reproduzidos como consequência das ações do motor. O ledger evita duplicação de registros idênticos.
- `ProfileStore` migra para schema 2 e persiste claims de recompensa com partidas/vitórias/XP; a mesma partida não recompensa novamente a mesma criatura após reload. A tela de resultado escreve o ledger antes de encerrar o registro local.
- Smokes de ledger/UI e `make test` passaram. Evidência `.agent/evidence/rpg-battle-ledger-v1.md`, checkpoint `0087-rpg-battle-ledger.md`.
- GATE-10 segue parcial: validação de equilíbrio, mais conteúdo e critérios restantes do RPG ainda não foram satisfeitos.

## Baseline de equilíbrio do RPG

- `scripts/rpg_balance_benchmark.gd` enumera todas as formações ordenadas do roster atual para 1×1–4×4, três ambientes e orientações pareadas de lado; `tools/benchmark_rpg_battle.gd` grava o relatório JSON com versões dos catálogos e digest SHA-256. `make benchmark-rpg-balance` executa a matriz; smoke curto verifica estratos, resultados e reprodutibilidade.
- A matriz de 3.936 partidas foi executada duas vezes com digest idêntico `4b7daedd1e67aa96de96f54b6d1e398067b7879addce04fff81fd582033b7f7d`: 0 timeout/empate; lado Azul 59,48%, Azul 63,25% em 4×4; em 192 espelhos de time idêntico, Azul venceu 186. A comparação aponta o desempate de velocidade `team_id` que põe Azul à frente como fonte estrutural de viés.
- Intervalos Wilson são somente descritivos do conjunto determinístico/exaustivo. Resultados por espécie agregam a vitória do time e não isolam causalidade da criatura, sinergia, slot ou lado. Não foram feitos ajustes de atributos.
- Evidência `.agent/evidence/rpg-battle-balance-v1.md` e checkpoint `0088-rpg-battle-balance-baseline.md`. GATE-10 segue parcial.

## Equidade determinística da iniciativa RPG

- `content/rpg_rules.json` está em `0.5.0`. Em empates de velocidade, a primeira prioridade é derivada da paridade da seed e alterna entre lados a cada rodada; slots mantêm ordem crescente. Replay inclui versão/seed e reexecuta o mesmo estado.
- A matriz de 3.936 confrontos 1×1–4×4 em três ambientes foi repetida com digest `4f399efa6cf3b6e6e6ae2c14db7caad887a59d16a9b0074ca43cbef8b02a077a`. Sem timeout/empate; taxa Azul por tamanho: 50,00%, 49,07%, 50,58%, 49,42% (triagem operacional 45–55%). O baseline anterior permanece versionado em `rpg-battle-balance-v1.json`.
- Evidência `.agent/evidence/rpg-battle-side-fairness-v1.md`, checkpoint `0089-rpg-battle-side-fairness.md`. GATE-10 segue parcial; as diferenças de species/time ainda precisam de políticas variadas e parâmetros RPG separados antes de qualquer calibração.

## Modelo isolado de atributos RPG

- `content/rpg_fighter_profiles.json` define ataque/HP/velocidade por espécie em catálogo versionado, sem mudar atributos compartilhados do roster de arena. O motor exige cobertura exata, IDs únicos e limites; o validador Python aplica os mesmos contratos.
- O estado/hash de batalha e ledger schema 2 registram a versão do perfil. O benchmark agora estratifica por espécie × tamanho × campo/slot e fixa todas as versões relevantes.
- Matriz v3 de 3.936 confrontos repetida com digest idêntico `aaa419e452bda40e46628e0018402c1b50129da5ee8bc3388d69fc0c872f4fcd`; zero timeout/empate; nenhum atributo alterado. Evidência `.agent/evidence/rpg-species-profile-model-v1.md`, checkpoint `0090-rpg-species-profile-model.md`.
- GATE-10 continua parcial. A política única não basta para calibrar espécies; próxima unidade compara políticas de IA distintas em schedules pareados.

## Matriz de políticas táticas RPG

- `scripts/rpg_balance_benchmark.gd` agora executa três políticas determinísticas distintas (`balanced_v1`, `burst_v1`, `guardian_v1`), self-play estratificado e confrontos cruzados com orientações espelhadas usando seed pareada. Cada política está versionada; o relatório fixa também regras, sinergias, ambientes, roster e perfis.
- Matriz de 792 partidas nos quatro tamanhos, três campos e quatro espécies: 0 timeout/empate; 50.113 ações; 2.947 nocautes; média 17,4 rodadas. Taxa Azul por tamanho entre 48,48% e 51,01%. Duas execuções deram digest `85a33015a5a82dd759e59a1c03f1d8887b3954214b0227c2a2902d5c608d9b7a`.
- Resultados por espécie variam entre políticas e pareamentos, e três heurísticas fixas não representam jogo humano. Nenhum atributo foi alterado; evidência insuficiente para calibrar equilíbrio global. Consulte `.agent/evidence/rpg-ai-policy-balance-v1.md`, relatório `.agent/evidence/rpg-battle-balance-v4.json` e checkpoint `0091-rpg-ai-policy-balance-matrix.md`.
- `rpg_battle_balance_smoke`, `rpg_battle_smoke` (paridade de hash normal/rápido) e `make test` passaram. GATE-10 permanece parcial.

## Menu: créditos e apoio local

- O menu abre créditos com a versão real do Godot e proveniência do conteúdo do repositório; “Support the project” salva notas de feedback sob `user://community/feedback/`, sem conexão externa.
- `main_menu_smoke` valida painel, fechamento por Escape e gravação/leitura do texto; `make test` e captura 1280×720 passaram. Evidência `.agent/evidence/menu-credits-support-v1.md`, imagem `.agent/evidence/main-menu-credits-support-1280x720.png`, checkpoint `0092-menu-credits-support.md`.
- Esta unidade não encerra a seção 34: continuar/novo mundo, arena competitiva, laboratório e multiplayer/servidores comunitários permanecem pendentes.

## Continuar e Novo mundo

- `WorldSession` autoload usa save schema 1 para guardar geração, seed procedural, área e posição atual. Continue restaura seed/posição e fica desabilitado sem save válido. New World confirma a substituição do save e cria nova geração/seed sem tocar perfil, inventário ou XP.
- A seed dirige o hash espacial de Mosslight. Smokes de menu/exploração e `make test` passaram; captura revisada em `.agent/evidence/main-menu-continue-new-world-1280x720.png`. Evidência `.agent/evidence/continue-new-world-v1.md`, checkpoint `0093-menu-continue-new-world.md`.
- Limite: só há a região Mosslight atual e o checkpoint do jogador; não registrar este sistema como mundo aberto completo, persistência de NPCs/missões ou GATE-09/12 verificado.

## Entrada da Arena Competitiva pelo menu

- “Competitive Arena” define uma solicitação transitória no `GameState`; a arena abre diretamente o rascunho local normalizado existente, sem passar pelo modo rápido/casual. O smoke inicia o trial e verifica restauração ao sair; o smoke de loadout cobre simetria/normalização e combate.
- `main_menu_smoke`, `competitive_borrowed_loadout_smoke` e `make test` passaram; captura revisada `.agent/evidence/main-menu-competitive-arena-1280x720.png`. Evidência `.agent/evidence/competitive-arena-menu-entry-v1.md`, checkpoint `0094-menu-competitive-arena-entry.md`.
- Multiplayer e servidores ainda não existem como destinos jogáveis. GATE-07 segue sem aceitação global.

## Entrada do Combat Lab

- “Combat Lab” entra diretamente no Free Training já implementado, com dummy real, recuperação e HUD de treino; sai para exploração e menu. Nenhuma recompensa é concedida e o perfil permanece inalterado.
- `main_menu_smoke`, `team_arena_smoke`, `make test` e captura OpenGL revisada passaram. Evidência `.agent/evidence/combat-lab-entry-v1.md`, imagem `.agent/evidence/main-menu-combat-lab-1280x720.png`, checkpoint `0095-menu-combat-lab-entry.md`.
- A rota pública do treino está pronta; isso não conclui a automação integral da seção 25. Multiplayer e servidores comunitários continuam ausentes.

## Multiplayer local pelo menu

- “Multiplayer · Local Co-op” inicia a expedição já existente em Local Duo; P1 usa WASD/E e P2 setas/Enter. O tutorial fica visível antes de começar, e Escape mantém o retorno por exploração/menu.
- Smokes de menu e expedição, `make test` e captura OpenGL revisada passaram. Evidência `.agent/evidence/local-multiplayer-entry-v1.md`, captura `.agent/evidence/main-menu-local-multiplayer-1280x720.png`, checkpoint `0096-main-menu-local-multiplayer.md`.
- Entrega somente local; sala privada online, endereço, matchmaking, reconexão e servidores comunitários continuam ausentes. Não aprovar GATE-07.

## Contrato binário inicial de rede — `AW` v1

- Registrei ADR-001 após confrontar as seções 36, 37 e 41 da especificação: a primeira unidade só define o framing comum. O envelope contém magic `AW`, versão, kind, sequência não nula, comprimento big-endian e payload máximo de 1024 bytes. Go e GDScript validam o mesmo vetor literal `41570102000000010003616263`.
- A página oficial do Go forneceu o arquivo Linux x86-64 1.27.4 e SHA-256 `7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840`; o arquivo baixado passou `sha256sum -c`. Toolchain instalado fora do repositório em `/home/meada/.local/share/anima-wilds/toolchains/go1.27.4`.
- Testes focais Go e Godot passaram e `make test GO=/home/meada/.local/share/anima-wilds/toolchains/go1.27.4/bin/go` passou integralmente na repetição. A primeira execução terminou no aviso de recurso do `audio_effects_smoke`; o teste isolado e a segunda suíte completa passaram.
- Ao fim da unidade 0097 não havia transporte; a unidade 0098 implementa handshake WebSocket restrito a loopback. Autenticação, TLS, rate limit remoto, validação/autoridade de combate, snapshots, reconexão e persistência online permanecem ausentes. GATE-07 permanece parcial. Ver `.agent/evidence/network-protocol-contract-v1.md`.

## Lobby de sala apenas local — unidade 0098

- Adicionei `server/cmd/lobby` e `server/internal/lobby`, com endpoint `/ws` sobre WebSocket binário, `Hello/HelloAck`, `CreateRoom/JoinRoom`, `RoomReady`, `Error` e `Ping/Pong`. IDs são estáveis na vida da instância (`room-000001`); sessões usam ID aleatório efêmero. O servidor liga somente em loopback e rejeita `0.0.0.0`/endereços públicos.
- Limites configurados: 32 conexões, 64 salas, 8 sessões por sala, mensagem WebSocket <=1034 bytes, leitura 30 s e escrita 5 s. Desconexões removem a sessão e salas vazias. Godot só inicia `ws://127.0.0.1`, `ws://localhost` ou `[::1]`, limita buffers/filas e confere sequência e schemas de resposta.
- Dependência Go fixada em `github.com/coder/websocket v1.8.15`, com `go.sum`. `network_lobby_smoke.gd` usa dois peers Godot e um servidor Go real para completar o fluxo. Testes adversariais Go cobrem ID/Hello inválidos, sequência repetida, sala desconhecida, limite de 33ª conexão e bind wildcard.
- `go test -race -count=1 ./...`, `make network-lobby-smoke` e `make test GO=...` passaram. O smoke de áudio foi ajustado para liberar imediatamente o overlay de teste e a arena ao sair, sem alterar código de áudio de produção.
- Na unidade 0098, esse lobby era somente uma prova de transporte local, sem gameplay. A unidade 0099 acrescentou um minijogo cooperativo autoritativo independente, descrito abaixo; nenhum deles é servidor comunitário, pode ser exposto à rede ou aprova GATE-07.

## Recorte cooperativo autoritativo — unidade 0099

- `AW` v2 acrescenta Start/Input/Snapshot/Result mantendo o envelope e os kinds v1 do lobby. Go e GDScript validam versões e kinds por versão. A sala de gameplay exige dois participantes e sessão vinculada aos slots; IDs de input e sequências são monotônicos, ações e payloads inválidos são rejeitados.
- O servidor Go executa `coop-seed-grove-v1` a 60 Hz em tabuleiro 8×8, com seed aleatória por partida e geração xorshift64 reprodutível. Cada slot tem no máximo um input pendente por tick; a aplicação de slot 0 e slot 1 segue ordem fixa. Snapshots saem a 10 Hz, incluem estado e hash SHA-256 canônicos; replay da sequência de comandos reproduz o hash final. Vitória coleta quatro sementes com contribuição de ambos, o limite é 90 s e desconexão aborta.
- `network_lobby_smoke.gd` usa dois clientes Godot e o servidor Go real até resultado terminal. `network_coop_lab_smoke.gd` verifica a representação 2D dos snapshots/resultados. A interface de desenvolvimento está em `scenes/network_coop_lab.tscn`; não está no menu nem inicia um servidor empacotado. Não há XP, moeda ou alteração de perfil.
- Evidência: `.agent/evidence/network-authoritative-coop-v1.md`; checkpoint `.agent/checkpoints/0099-authoritative-coop.md`. `make test GO=/home/meada/.local/share/anima-wilds/toolchains/go1.27.4/bin/go` e `go test -race -count=1 ./...` passaram.
- Escopo ainda experimental e apenas loopback: não há combate/RPG autoritativo, matchmaking, sessão remota, TLS, autenticação, rate limit, reconexão, persistência de rede, menus/launcher ou integração de recompensa. GATE-07 e o minijogo cooperativo integral permanecem parciais.

## Menu e processo local empacotado — unidade 0100

- O menu abre `Network Co-op Lab · Local`. Ao entrar, o autoload identifica Linux x86-64 ou Windows x86-64, extrai o binário Go incluído para `user://network_server/`, marca-o executável em Unix e o inicia em `127.0.0.1` numa porta livre. Prontidão exige arquivo temporário de endereço e resposta HTTP 200 em `/healthz`; erros de extração/início/timeout ficam visíveis no laboratório e o processo escreve log local.
- Para sair do laboratório, o cliente faz POST local com bearer token aleatório de 256 bits; o Go compara o token em tempo constante e encerra o HTTP server/simulação. Timeout usa encerramento forçado de contingência. Nenhum endpoint de servidor público foi introduzido. `make test` agora constrói também os executáveis do servidor para Linux/Windows x86-64; o cliente não chama Go em runtime.
- Artefatos: `server/packaged/linux-amd64/anima-wilds-lobby.bin` e `server/packaged/windows-amd64/anima-wilds-lobby.exe`. Hashes SHA-256 em `.agent/evidence/network-coop-lab-menu-packaging-v1.md`.
- Menu, start/health/stop, co-op 2D, dois clientes e `make test` passaram. `go test -race -count=1 ./...` passou. Windows foi cross-compiled e identificado como PE x86-64; execução/integração nativa Windows ainda não foi verificada.
- Esta é uma ferramenta de desenvolvimento local para o primeiro minijogo. Não implementa jornada de autenticação/conexão remota/reconexão, arena ou RPG online, hospedagem comunitária, matchmaking, métricas de capacidade, SQLite, distribuição final do cliente ou GATE-07.

## Harness de falhas e reinício cooperativo — unidade 0101

- Um proxy WebSocket exclusivo dos testes injeta atrasos/jitter reproduzíveis derivados da sequência dos frames de input; um tick omite deliberadamente novas ações. O servidor aplica tick manualmente, e ambos os clientes observam tick 6, IDs `[2,2]` e o hash fixo `7fd1a834afb203a74ca32e1445aa00017d4ca291017f93d7755cb9c697b97463`.
- O caso fecha abruptamente o host e valida que o jogador restante recebe `Result(aborted)` com o hash terminal do servidor. Cada slot recebe no `Start` um token aleatório de uso único. Uma nova conexão pode recuperar o mesmo resultado terminal enquanto a sala ainda estiver viva; o replay do frame com sequência repetida encerra a conexão, e o replay do token numa sessão válida nova é rejeitado. Duas sessões novas criam sala e recebem o mesmo estado inicial de uma partida reiniciada.
- Dez repetições com seed e agenda fixas passaram. `go test ./...`, `go test -race ./...`, protocolo Godot e importação do projeto passaram. Os executáveis locais Linux/Windows foram reconstruídos; Windows segue sem teste nativo. A suíte integral `make test` passou depois da unidade 0102 e validou o estado combinado.
- Limite da prova: isto recupera somente o resultado terminal de aborto; não retoma partida ativa, estado/input em trânsito nem a identidade da mesma sessão. Atraso/jitter é aplicado a frames WebSocket no relay de teste; a ação omitida é uma perda no nível do input. TCP/WebSocket continua confiável e este teste não injeta perda de pacote IP, oscilação real de RTT, NAT ou competição em rede aberta. Não aprova GATE-07.

## Rate limit por sessão — unidade 0102

- Cada cliente de lobby/game tem token bucket isolado com burst de 180 mensagens e reposição de 120/s; input atual de até 60 Hz cabe no orçamento. Excesso recebe `Error(rate_limited)` e encerra a conexão. O timeout de leitura ociosa permanece em 30 s. O bind segue loopback-only.
- Testes determinísticos verificam burst, refill, limite máximo, isolamento, erro explícito/fechamento no WebSocket; o smoke de dois clientes confirma que lobby e partida normal continuam operacionais. `go test ./...`, `go test -race ./...`, rate-limit smoke repetido 10×, smoke Godot de dois clientes e reconstrução dos binários Linux/Windows passaram. Windows não foi executado nativamente.
- Após a integração do limitador, `make test GO=<Go 1.27.4> GODOT=<Godot 4.6.1>` passou integralmente: testes de rede, smokes do jogo, fluxo de cenas, validadores de assets/áudio/conteúdo e benchmark unit. Este limite protege o protótipo de loops/rajadas acidentais, sem autenticação de conta, TLS, quota global por IP, defesa contra distribuição de origem ou segurança de host público. Não aprova GATE-07. Evidência `.agent/evidence/network-session-rate-limits-v1.md`.

## Orientação de alvo do AI-only — unidade 0103

- O AI azul agora orienta o corpo pelo alvo ativo antes de avaliar hitbox/ataque; isso evita que a orientação de movimento anterior fique obsoleta depois de os atores se cruzarem. Smoke testa o alvo à esquerda e à direita.
- A matriz AI-only de seis pares × duas orientações foi refeita duas vezes com hash idêntico: 12/12 concluídas, sem timeout, 3 pares espelhados e 3 ainda com vitória vermelha em ambos os lados. A mesma matriz depois da correção teve JSON e resultados idênticos; portanto a orientação antiga não era a causa da assimetria principal.
- `ai_only_smoke` e `make test` integral passaram. Evidências `.agent/evidence/ai-mirror-matrix-v2.md` e `.agent/evidence/ai-mirror-matrix-v2.json`. O diagnóstico não aprova GATE-05; próximo passo é comparar o primeiro tick divergente por criatura e por fase de ataque antes de qualquer ajuste de atributos.

## Trace de divergência AI-only espelhada — unidade 0104

- A primeira coleta revelou que a IA vermelha aplicava o custo do especial antes da regeneração/atualização de cooldown daquele tick, enquanto o comando azul era aplicado depois. Em AI-only, o rival agora agenda esse especial e resolve a intenção no estágio pós-recursos/cooldowns.
- O novo trace roda três pares base espelhados lado a lado até o fim, compara estado canônico por criatura a cada tick e registra decisões/eventos em torno da primeira divergência. Duas execuções foram idênticas, SHA-256 `75c58dc858b0990d2c5b166877066f73c96cfa23fbe70527a546415218a7026f`.
- Primeiro estado divergente: Ember/River no tick 25 durante impacto/interrupção de especiais; Ember/Amber no tick 21 junto a especial de Amber e início do especial de Ember; River/Amber no tick 20 junto a especial de Amber e interrupção de River. `ai_only_smoke` passou.
- `make test GO=/tmp/anima-go/go/bin/go GODOT=/home/meada/.local/bin/godot` passou com saída 0 após a alteração. Nas três lutas pareadas, Red ainda vence ambas as orientações. O trace localiza a divergência, mas não demonstra a causa terminal nem equilíbrio. Sem ajuste de atributos e sem aprovação de GATE-05. Evidência `.agent/evidence/ai-mirror-divergence-trace-v1.md/json`; checkpoint `.agent/checkpoints/0104-ai-mirror-divergence-trace.md`.

## Paridade de efeitos especiais AI-only — unidade 0105

- Corrigi duas diferenças concretas entre os caminhos de especial por equipe: o status Vento `push` vermelho usava sinal oposto ao azul, e o azul excluía o limite exato de alcance enquanto o vermelho o incluía. Smokes agora comparam o deslocamento canônico de Ember Fox como alvo do especial de Amber Beetle e acertam o limite de alcance nos dois lados.
- A intenção do especial vermelho AI-only agora ativa após o consumo da intenção azul e antes do avanço das fases especiais. O custo/cooldown também usa os recursos já atualizados naquele tick.
- `ai_only_smoke` e `make test GO=/tmp/anima-go/go/bin/go GODOT=/home/meada/.local/bin/godot` passaram. Trace e matriz completa foram repetidos duas vezes. A matriz fechou 12/12 (zero unresolved), mas ainda tem três pares invariantes e três Red/Red; quantidade inalterada. SHA JSON `4df2d478b0987a5ebb5291de65f13d9fc33ca40880888c512c485f90ecbc7b08`.
- Em Ember/Amber e River/Amber, a primeira divergência de posição foi eliminada e resta divergência no estado de especial no tick de interrupção; Ember/River ainda diverge em múltiplos estados no impacto. O resultado terminal segue sem causa isolada e sem ajuste de atributos. Sem aprovação de GATE-05. Evidência `.agent/evidence/ai-special-mirror-parity-v1.md`, trace `.agent/evidence/ai-mirror-divergence-trace-v2.json`, matriz `.agent/evidence/ai-mirror-matrix-v3.json`, checkpoint `.agent/checkpoints/0105-ai-special-mirror-parity.md`.

## Ordem de interrupção simultânea AI-only — unidade 0106

- Trace temporal confirmou que o avanço Blue → Red permitia que o primeiro impacto cancelasse o especial adversário que também cruzava o impacto naquele tick. Isso retirava contato de uma das criaturas, portanto era uma diferença de resultado, não apenas de fase serializada.
- O caminho AI-only agora avança ambos os relógios e resolve ambos os impactos prontos no mesmo tick; esses impactos simultâneos não se interrompem entre si. Smokes testam as duas orientações Amber/Ember e ambos os acertos.
- `ai_only_smoke`, trace de três pares × duas repetições e matriz × duas repetições passaram com saídas idênticas. Matriz: 12/12 concluídas, 0 unresolved, 3 pares side-invariant e 3 ainda Red/Red. Não aprova equilíbrio nem GATE-05.
- A suíte `make test` integral não foi executada nesta unidade devido a processos Godot preexistentes de RPG balance e cliente de rede ainda ativos no workspace. Evidência `.agent/evidence/ai-mirror-special-interrupt-order-v1.md`, trace v3, matriz v4 e checkpoint 0106.

## HP primário autoritativo por combatente — unidade 0107

- O HP dos lutadores primários passou a ser armazenado no registro do combatente nas equipes. `player_hp` e `rival_hp` são propriedades de compatibilidade sincronizadas com esse registro; a consulta genérica `_combatant_hp` não distingue ator por nó Blue/Red.
- `team_arena_smoke`, `ai_only_smoke` e `arena_smoke` passaram via verificador Godot. Cobertura inclui sincronização bidirecional, reset, tamanhos locais e eliminação/rematch.
- A suíte completa não foi executada nesta unidade por processos Godot preexistentes ainda ativos. Esta alteração é parcial: outros estados seguem em aliases, e GATE-08 permanece aberto. Evidência `.agent/evidence/primary-health-team-state-v1.md`; checkpoint 0107.

## Energia primária autoritativa por combatente — unidade 0108

- As reservas dos combatentes primários agora são armazenadas nos registros de equipe; `player_energy`/`rival_energy` seguem como propriedades de compatibilidade. O hash canônico de equipe inclui energia por ator.
- `team_arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram via `tools/run-godot-check.sh` em Godot 4.6.1.
- `make test` integral permanece sem execução nesta unidade devido aos processos Godot RPG balance e network client que continuam ativos. Ataques, cooldowns e estados restantes ainda dependem de aliases; GATE-08 aberto. Evidência `.agent/evidence/primary-energy-team-state-v1.md`; checkpoint 0108.

## Cooldown de ataque primário em estado de equipe — unidade 0109

- O cooldown de ataque de cada primário agora é armazenado no registro do combatente (`attack_cooldown`); `player_attack_cd` e `rival_attack_cd` mantêm compatibilidade. O hash por equipe já cobre esse campo.
- Smokes de equipes, determinismo e AI-only passaram via verificador Godot 4.6.1, com logs preservados.
- Estados de fase de ataque e outros aliases continuam pendentes. `make test` integral não foi executado nesta unidade devido a processos Godot preexistentes; GATE-08 não aprovado. Evidência `.agent/evidence/primary-attack-cooldown-team-state-v1.md`; checkpoint 0109.

## Temporização primária de ataque em estado de equipe — unidade 0110

- Elapsed/duration dos ataques primários e startup/active azul agora vivem nos registros de combatente; aliases de compatibilidade preservam o acesso atual. A assinatura determinística por equipe contém os valores novos.
- Smokes de equipe, arena central, replay fixo e AI-only passaram via verificador Godot 4.6.1. Timings e fórmulas de combate foram preservados.
- Estados de ataque restantes ainda usam aliases por lado. A suíte integral não foi executada por processos Godot preexistentes ativos; GATE-08 continua aberto. Evidência `.agent/evidence/primary-attack-timing-team-state-v1.md`; checkpoint 0110.

## Flags, tipo e combo do ataque primário em estado de equipe — unidade 0111

- Flags `pending/resolved/connected`, tipo pesado e direção azul, escala de dano e passo de combo dos dois lados agora são gravados nos registros primários; aliases legados mantêm a interface de combate. A assinatura determinística inclui todos esses campos.
- `team_arena_smoke` comprovou escrita via alias e leitura via registro, leitura após escrita direta no registro, mudança no hash e valores após reset. Também passaram `arena_smoke`, `combat_determinism_smoke` (replays fixos 1v1/equipe/FFA/sobrevivência/boss/treino/co-op) e `ai_only_smoke` em Godot 4.6.1.
- Logs e hashes estão em `.agent/evidence/primary-attack-flags-*-smoke-v1.txt`. A suíte integral `make test` não foi executada enquanto processos Godot preexistentes permanecem ativos. Defesa/estados ainda não foram migrados; GATE-08 permanece aberto. Checkpoint `.agent/checkpoints/0111-primary-attack-flags-team-state.md`.

## Defesa, status e recuperação primários em estado de equipe — unidade 0112

- Guarda azul, dicionários de status dos dois primários, stagger, hitstun, knockdown e invulnerabilidade de recuperação agora são campos dos registros de combatente, acessíveis pelos aliases existentes. A assinatura da equipe registra guarda e stagger; os demais campos e statuses já eram representados e continuam cobertos.
- `team_arena_smoke` passou com sincronização nos dois sentidos, alteração de hash e reset. Também passaram `impact_state_smoke`, `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` em Godot 4.6.1.
- Uma tentativa inicial do smoke focal detectou indentação incorreta nos setters de status; a execução foi interrompida, o parse corrigido e o smoke repetido com PASS. A suíte integral `make test` não foi executada devido a processos Godot preexistentes. GATE-08 permanece aberto. Evidência `.agent/evidence/primary-defense-status-team-state-v1.md`; checkpoint `.agent/checkpoints/0112-primary-defense-status-team-state.md`.

## Fases e cooldown de especial primário em estado de equipe — unidade 0113

- Cooldown, elapsed/duration, janela azul de startup/active, pending e flash visual do especial azul, além de cooldown/fase/duration/pending do especial vermelho, agora são campos dos registros primários. Aliases existentes preservam chamadas de gameplay. A assinatura determinística inclui esses campos.
- `team_arena_smoke` verificou sincronização nos dois sentidos, hash e reset; `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram, incluindo resolução/interrupção dos especiais e lutas espelhadas.
- O primeiro smoke focal encontrou que o reset não zerava startup/active do especial; acrescentei os resets e a execução repetida passou. `make test` integral não executado enquanto há processos Godot preexistentes ativos. GATE-08 permanece aberto. Evidência `.agent/evidence/primary-special-team-state-v1.md`; checkpoint 0113.

## Dash e cooldown de projétil primários em estado de equipe — unidade 0114

- Cooldown/invulnerabilidade/elapsed/duração visual/direção/pêndencia do dash azul e cooldown de projétil dos dois lados agora vivem nos registros primários com aliases de compatibilidade. Estado vetorial e timers foram incluídos na assinatura de cada combatente; a lista dinâmica de projéteis continua na assinatura global já existente.
- `team_arena_smoke`, `arena_smoke` e `class_mechanics_smoke` passaram para estado/reset, deslocamento de dash e esquiva; `ai_only_smoke` passou com colisões reais de projéteis azuis/vermelhos; `combat_determinism_smoke` passou com replays fixos.
- A suíte `make test` integral não foi executada enquanto processos Godot preexistentes estão ativos. GATE-08 permanece aberto. Evidência `.agent/evidence/primary-movement-projectile-team-state-v1.md`; checkpoint 0114.

## Locomoção, salto e contra-ataque primários em estado de equipe — unidade 0115

- Estado ativo de corrida, altura/velocidade/gravidade de salto, aterrissagem, janela de contra e flash de contra agora vive no registro azul. Aliases preservam controles e HUD. A assinatura de equipe cobre esses valores.
- `team_arena_smoke` comprovou sincronização bidirecional, alteração do hash e reset; `arena_smoke` validou corrida, salto, ataques aéreos e counters; `combat_determinism_smoke` e `ai_only_smoke` passaram.
- `make test` integral não executado por processos Godot preexistentes ativos. GATE-08 permanece aberto. Evidência `.agent/evidence/primary-locomotion-team-state-v1.md`; checkpoint 0115.

## Orientação e animação dos primários em estado de equipe — unidade 0116

- Facing azul/vermelho, ataque restante, hit-flash/elapsed e estado/tempo de animação agora são aliases de campos primários. A assinatura inclui orientação, estado de animação e timers de combate/apresentação; `animation_time` fica no registro mas fora do hash simulado por avançar no relógio de renderização.
- `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram. O primeiro replay multirrate revelou dependência do frame rate ao hashear `animation_time`; removi esse campo do hash sem removê-lo do registro e as repetições 60/144 Hz passaram.
- `make test` integral não executado por processos Godot preexistentes. GATE-08 aberto. Evidência `.agent/evidence/primary-orientation-animation-team-state-v1.md`; checkpoint 0116.

## Relógios de dano contínuo primários em estado de equipe — unidade 0117

- Os acumuladores de tick de burn azul/vermelho agora pertencem aos registros primários; aliases e cadência/dano existentes foram mantidos. A assinatura de equipe já cobre `burn_tick`, agora preenchido para os primários.
- `team_arena_smoke` verificou sincronização/hash/reset e dano de 2 HP por lado ao acumular um segundo; `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` também passaram.
- A primeira execução do smoke encontrou variáveis de HP sem tipo explícito no teste; a anotação foi corrigida e a repetição passou. `make test` integral não executado por processos Godot preexistentes; GATE-08 aberto. Evidência `.agent/evidence/primary-status-damage-ticks-team-state-v1.md`; checkpoint 0117.

## Stacks de classe primárias em estado de equipe — unidade 0118

- Stacks de Berserker azul/vermelho agora são campos dos registros primários, com aliases compatíveis e inclusão na assinatura por equipe.
- `team_arena_smoke` verificou sincronização bidirecional, mudança de hash e reset; `class_mechanics_smoke` passou para as 12 classes e ganho de stack em impacto especial; arena, replay fixo e AI-only também passaram.
- `make test` integral continua sem execução devido a processos Godot preexistentes ativos. GATE-08 aberto. Evidência `.agent/evidence/primary-class-stacks-team-state-v1.md`; checkpoint 0118.

## Evolução e fusões primárias em estado de equipe — unidade 0119

- Flags `evolved` azul, `class_fused` e `element_fused` dos lados azul/vermelho agora são campos primários; aliases antigos e regras de fusão permanecem. A assinatura de equipe inclui a forma e fusões por combatente.
- `team_arena_smoke` verificou sync bidirecional/hash/reset; `arena_smoke`, `class_mechanics_smoke`, `combat_determinism_smoke` e `ai_only_smoke` passaram, cobrindo evolução e uso real de fusões.
- `make test` integral não executado por processos Godot preexistentes ativos. GATE-08 aberto. Evidência `.agent/evidence/primary-loadout-flags-team-state-v1.md`; checkpoint 0119.

## Espécie ativa e participação do primário em estado de equipe — unidade 0120

- `player_species_index` agora é um alias para `fighter_index` do combatente primário azul, com fallback durante o setup antes da criação da equipe. `player_has_engaged` agora é um alias para `engaged` no mesmo registro. A seleção e a participação entram na assinatura determinística.
- `team_arena_smoke` verificou fallback, sync nos dois sentidos, hash e reset. Também passaram `arena_smoke` (seleção/evolução, XP e registro de vitória), `combat_determinism_smoke`, `class_mechanics_smoke` e `ai_only_smoke` em Godot 4.6.1.
- O primeiro parse do smoke falhou por inferência de tipo no novo teste; o índice foi tipado explicitamente e a repetição passou. `make test` integral não executado com processos Godot preexistentes ativos. GATE-08 permanece aberto. Evidência `.agent/evidence/primary-species-engagement-team-state-v1.md`; checkpoint `.agent/checkpoints/0120-primary-species-engagement-team-state.md`.

## Inventário do estado de arena — unidade 0121

- Auditoria estática separou campos canônicos dos combatentes, entradas registradas por tick, simulação global compartilhada, sistemas de modo/orquestração e estado de apresentação/derivado.
- Candidato residual identificado: `guard_input_held` é uma trava persistente para detectar início de defesa e abrir contra; é atualizada antes do retorno por hitstop, limpa no reset e ainda não aparece na assinatura nem no registro do primário. A próxima unidade migra somente essa trava, mantendo a ordem existente.
- Sem alteração de gameplay ou aprovação de gate. Evidência `.agent/evidence/primary-runtime-state-inventory-v1.md`; checkpoint `.agent/checkpoints/0121-primary-runtime-state-inventory.md`. GATE-08 aberto.

## Latch de entrada de defesa primário em estado de equipe — unidade 0122

- `guard_input_held` agora é alias de campo do primário azul e integra a assinatura determinística; fallback anterior à equipe e reset foram preservados. A latch ainda é atualizada antes da saída antecipada durante hitstop.
- `team_arena_smoke` verificou sincronização bidirecional, hash e reset. `arena_smoke` cobriu hold durante hitstop sem contra duplicado, release e novo press; replay determinístico, classes e AI-only também passaram.
- `make test` integral não executado enquanto há processos Godot preexistentes ativos. GATE-08 permanece aberto. Evidência `.agent/evidence/primary-guard-input-latch-team-state-v1.md`; checkpoint `.agent/checkpoints/0122-primary-guard-input-latch-team-state.md`.

## Duelo de arena local P1/P2 — unidade 0123

- Novo botão `LOCAL 2P` inicia duelo offline 1x1. O P2 controla o lado vermelho por setas/J/K/L/I/U; P1 mantém as ações de arena e usa WASD para não compartilhar as setas. Movimento, defesa, ataques leve/pesado, especial e dash P2 passam pela simulação. O log de replay registra entrada/comandos P2 e o hash contém modo/estado local.
- O modo produz resultado Player 1/2 sem gravar XP single-player. Rematch mantém o modo. Defesa frontal reduz dano e bloqueia status/aplicações especiais.
- PASS: `team_arena_smoke`, `arena_smoke`, `combat_determinism_smoke` (replay local P1/P2 duas vezes), `class_mechanics_smoke` e `ai_only_smoke`. Captura 1280×720 inspecionada. Evidência `.agent/evidence/local-two-player-arena-v1.md`; checkpoint `.agent/checkpoints/0123-local-two-player-arena.md`.
- Limitações: teclado físico e gamepad P2 não validados; remapeamento conflitante não coberto. `make test` integral adiado por processo Godot de balanceamento preexistente. Multiplayer online, equipes mistas e o restante da matriz de modalidades continuam em aberto. GATE-08 permanece aberto.

## Equipes locais mistas P1/P2 + bots — unidade 0124

- O botão local agora percorre 1v1 humano, 2v2 local (P1 + bot contra P2 + bot) e saída para arena padrão. As ações humanas continuam independentes; os dois suportes usam agentes autônomos e permanecem parte do estado determinístico.
- `team_arena_smoke` cobriu a transição, entradas, atuação dos suportes, reset/rematch e ausência de recompensa single-player. `combat_determinism_smoke` repetiu o replay misto e comparou logs por tick/hash final. Ambos passaram. Captura OpenGL 1280×720 inspecionada.
- Ainda não há seleção arbitrária de vagas humanas/bots nem partida online mista. `make test` integral adiado por processo Godot preexistente PID 273373. GATE-08 continua aberto. Evidência `.agent/evidence/local-mixed-player-bot-teams-v1.md`; checkpoint `.agent/checkpoints/0124-local-mixed-player-bot-teams.md`.

## Núcleo autoritativo de arena no servidor — unidade 0125

- Novo pacote Go `server/internal/simulation/arena` implementa um ruleset 1v1 server-owned de 60 Hz com roster aprovado, sequência por sessão, um input por tick, movimento, ataques leves/pesados/especiais, guarda, dash, KO/timeout, snapshots hasheados e replay.
- O smoke verifica os perfis contra `content/arena_roster.json`; suíte Go completa, teste com race detector e `go vet` passaram.
- Trata-se de engine sem transporte: protocolo, lobby, integração Godot, desconexão/reconexão, regras avançadas e equipes ainda não estão ligados. Arena online não está entregue; GATE-08/GATE-09 abertos. Evidência `.agent/evidence/network-authoritative-arena-sim-v1.md`; checkpoint `.agent/checkpoints/0125-authoritative-arena-simulation.md`.

## Contrato AW v3 para arena — unidade 0126

- Adicionados framing/kinds AW v3 (13–16) e schemas de start, input, snapshot e resultado. Go e GDScript compartilham vetor golden; payloads de input rejeitam atributos enviados pelo cliente. `NetworkClient` tem métodos base para start e input de arena.
- PASS: suíte Go, `go vet`, `network_protocol_smoke` e smoke de regressão v2 com dois clientes.
- O lobby ainda não integra v3; a arena continua indisponível online e GATE-09 permanece aberto. Evidência `.agent/evidence/network-authoritative-arena-protocol-v3-v1.md`; checkpoint `.agent/checkpoints/0126-authoritative-arena-protocol-v3.md`.


## Arena online autoritativa — integração de sala v1

- O servidor Go liga AW v3 às salas locais: somente o host inicia uma partida 1v1, cada slot aceita inputs sequenciados do participante dono, o loop fixo de 60 Hz publica snapshots autoritativos e resultados, e a desconexão aborta explicitamente a luta. O host recebe agora uma atualização de lotação quando o segundo participante entra.
- `NetworkClient` envia Start/Input, reconhece IDs pelo snapshot, e valida eventos v3. O schema Godot aceita números JSON apenas quando representam valores integrais; os dois clientes reais do smoke loopback recebem o mesmo hash. A cooperação v2 manteve snapshot a cada seis ticks.
- `make network-arena-smoke` executa a regressão Go focada e dois clientes Godot contra lobby temporário em loopback. Go `test ./... -count=1 -v`, `test -race ./... -count=1`, `vet ./...`, `network_protocol_smoke`, arena v3 de dois clientes e lobby v2 passaram. Evidências em `.agent/evidence/network-authoritative-arena-lobby-*`.
- Limites: não existe ainda uma cena visual jogável para a arena online, conexão pública/Internet, identidade persistente, reconexão durante partida, modos mistos ou integração do moveset completo da arena local. GATE-08/GATE-09 não estão aprovados. A segurança de 1.0 foi ajustada por instrução do proprietário para um nível prático e proporcional a jogo de PC; proteções básicas continuam obrigatórias, sem auditoria independente/hardening empresarial.


## Cena de arena online 2D e ambiência Mosslight — unidade 0128

- Criada `scenes/network_arena.tscn` com lobby integrado, endereço local, criar/entrar em sala, host-start, controles WASD/setas + J/K/L/Shift/Space, status de conexão/erro, resultado autoritativo e interpolação visual entre snapshots. Ao iniciar, o foco sai dos controles de texto para que os comandos de luta funcionem. A rede permanece loopback-only nesta fatia.
- `scripts/network_arena_visual.gd` reutiliza o roster aprovado e as tiras de idle originais; a cena mostra Ember Fox/Moss Badger, arena florestal desenhada em 2D, HP/energia, facing e marcador do slot local. Captura OpenGL 1280×720 revisada; o snapshot da captura é sintético e serve só à composição visual.
- A rota `Network Arena · Local` está no menu principal. `make network-arena-smoke` valida a simulação/lobby, dois clientes Godot AW v3 (Start não-host rejeitado, inputs ACK, hash compartilhado, aborto por desconexão) e uma segunda vez com o servidor Linux empacotado iniciado automaticamente. Os binários Linux/Windows foram reconstruídos e a modalidade funciona com o servidor distribuído embutido.
- Em uma linha independente, foi gerada uma ambiência original Mosslight de 12 s por `tools/generate_audio.py --only`, registrada no manifesto e selecionada pela exploração através do bus Ambience. Hash repetido do WAV: `6608b1e20c6161260401658be6efdb057e09c02735e29cda9c2e62569233a848`. Validação do catálogo e smokes de entrada/saída/playback passaram; a unidade completa de áudio continua aberta para chuva/caverna/festival, mixagem e outras exigências da seção 42.
- Limites: cliente ainda aceita apenas loopback; faltam Internet/dedicado/comunitário, reconexão durante partida, matchmaking, bots, equipes, espectadores, replay e os demais requisitos da seção 36. O núcleo v1 de arena não contém ainda todo o moveset local. GATE-08/GATE-09/GATE-15 permanecem abertos. A suíte integral `make test` não foi executada porque PID 273373 (benchmark Godot preexistente) continua ativo.

## Arena local mista 3v3 e 4v4 — unidade 0129

- O fluxo local de P1/P2 agora avança de 1v1 para 2v2, 3v3 e 4v4; P1 e P2 controlam os combatentes primários e as vagas adicionais são preenchidas pelos agentes determinísticos de suporte já usados pela arena. Os rótulos acompanham o tamanho atual e o próximo tamanho.
- `team_arena_smoke` PASS cobre transições, quatro vagas por equipe, atribuição de IA a todos os suportes, controle independente P1/P2 em 4v4 e retorno ao modo padrão. `combat_determinism_smoke` PASS reproduz logs SHA-256 por tick e estado final em 3v3 e 4v4.
- Evidências: `.agent/evidence/local-mixed-player-bot-teams-3v3-4v4-smoke-v2.txt` e `.agent/evidence/local-mixed-player-bot-teams-3v3-4v4-determinism-v3.txt`.
- Escopo ainda parcial: dois jogadores humanos locais, com slots de suporte de IA; seleção arbitrária de slots e jogador local adicional não foram implementados. Arena online e a matriz completa da seção 14 seguem pendentes; GATE-08/GATE-09 continuam abertos. `make test` integral segue adiado enquanto PID preexistente 273373 executa o benchmark RPG.

## Regras Casual/Free com equipamento persistente — unidade 0130

- Arena agora carrega o inventário persistente. Casual compara a banda real de experiência, depois a raridade do equipamento equipado, a diferença de poder incluindo o modificador do item e o ID estável da criatura. Raridades e peso de poder são declarativos em `content/arena_matchmaking_rules.json`.
- Casual e Free aplicam os modificadores equipados aos atributos e efeitos de combate usando a diferença de capacidade da fonte, sem a projeção/pool de pontos do modo Competitivo. Isso cobre vida, energia/economia, força, velocidade, mobilidade, defesa, alcance, controle, recuperação, DPS, combo, invulnerabilidade, suporte, sinergias e passivas. A IA rival também usa seu perfil real nesses dois modos.
- HUD mostra a banda de equipamento no Casual e os charms de ambos os lados no Free. O aviso Free informa vantagem de progressão/equipamento não normalizados. Identidade, raridade, modificadores e loadout participam do hash determinístico. Inventário permanece salvo pelo sistema existente.
- Smokes PASS: `arena_ruleset_smoke`, `combat_determinism_smoke`, `arena_smoke`, `competitive_borrowed_loadout_smoke`, `equipment_inventory_smoke` e `tools/validate_content.py`. Evidência composta: `.agent/evidence/arena-casual-free-equipment-v1.md` e logs citados nela.
- Limites: o teste funcional usa uma composição de roster/charm e não constitui validação global de equilíbrio, matchmaking online ou conclusão da matriz. Suíte integral `make test` adiada pois PID 273373 preexistente continua ativo. `arena.competitive_casual_free_modes`, `equipment.pve_inventory_economy_v1` e GATE-08 seguem em andamento.

## Diagnóstico Casual/Free por progressão e charms — unidade 0131

- `tools/run_arena_pve_balance_matrix.gd` executa uma amostra 60 Hz com crescimento real e modificadores persistentes sem normalização competitiva. O alvo `make benchmark-arena-pve-balance` também gera a análise por estratos.
- Godot 4.6.1 concluiu 1.512/1.512 lutas (756 Casual, 756 Free), zero timeouts, em 174,84 s. A coleta inclui seis pares de espécies, níveis 1/31/61, seis charms em pares equipados-vs-vazio, três confrontos de estilos e lados espelhados. Smoke curto de oito partidas repetiu o SHA de registros.
- A amostra encontrou 948 vitórias vermelhas e 564 azuis (62,7% vermelho), consistente com alerta do benchmark AI-only de 100k. A análise não conclui equilíbrio humano nem justifica alteração de stats; investigar primeiro orientação/estado do simulador. Evidência `.agent/evidence/arena-pve-balance-matrix-v1.md` e checkpoint `.agent/checkpoints/0131-arena-pve-balance-matrix.md`.
- A auditoria dos 756 pares espelhados encontrou o mesmo lado vencedor em 208 pares (27,5%) e forte diferença por estilo. A IA azul e a vermelha ainda passam por métodos distintos de captura/ação/movimento; esse é o próximo alvo para replay de causa-raiz, sem presumir defeito.
- Unidade diagnóstica encerrada; `arena.competitive_casual_free_modes`, GATE-08 e o laboratório global permanecem abertos. A suíte `make test` integral foi adiada pois o processo preexistente PID 273373 segue ativo.

## Auditoria de viés lateral na IA da arena — unidade 0132

- Trace pareado agora aceita espécie, estilo, regra Casual/Free, nível, equipamento e seed, preservando a configuração competitiva padrão. O estado canônico inclui perfil/progressão, decisões por tick, RNG, eventos e combo.
- A reprodução revelou ataque AI-only vermelho iniciado um tick antes do equivalente azul. O comando agora entra na fila e começa após redução de cooldown. O rival para durante animações de ataque, impactos AI-only simultâneos resolvem por ID estável, e alcance de follow-up é compartilhado pelos dois lados.
- Smokes focados v2 de AI-only/combo, determinismo, ruleset, loadout Competitivo e arena passaram (`arena-pve-side-fix-*-smoke-v2.txt`). O hitstun do tick 46 foi isolado e corrigido na unidade 0133; ainda havia divergência residual de posição no tick 80.
- Matriz repetida: 1.512/1.512 concluídas, 0 timeouts, 182,32 s. Azul 800, vermelho 712 (47,1%), contra 948 vermelhas (62,7%) na v1. Mesmo lado vencedor em 188/756 pares espelhados (24,9%), contra 208/756 (27,5%) na v1. Diagnóstico AI-only, sem aprovação de equilíbrio humano/global ou do GATE-08. Evidências: `.agent/evidence/arena-pve-balance-analysis-v2.md` e `.agent/evidence/arena-pve-mirror-trace-casual-v5.json`.
- PID 273373 e demais processos preexistentes foram preservados. `make test` integral segue adiado; `arena.competitive_casual_free_modes` e GATE-08 continuam abertos.

## Paridade de hitstun no combo AI-only — unidade 0133

- O trace v5 isolou que o River Otter aplicava hitstun de combo pela escala de ataque no caminho azul, mas não no vermelho: segundo golpe com fator 0,72 resultava em 0,1152 s contra 0,160 s.
- `_resolve_rival_melee_impact` agora multiplica o hitstun por `rival_attack_damage_scale`, igualando `_resolve_player_melee_impact`. O trace canônico registra a escala. Trace v6 confirmou hitstun igual e deslocou a primeira diferença para posição no tick 80; a paridade integral de movimento ainda não foi demonstrada.
- `ai_only_smoke`, `combat_determinism_smoke`, `arena_ruleset_smoke` e `arena_smoke` passaram. Matriz v3: 1.512/1.512, 0 timeouts, 178,90 s; vermelho 46,8%, azul 53,2%; pares espelhados no mesmo lado 156/756 (20,6%). Diagnóstico AI-only, sem aprovação de equilíbrio global/humano.
- Ajustada interpretação direcional do analisador; relatórios v1-v3 regenerados. GATE-08 continua aberto e `make test` integral segue adiado pelo PID 273373.

## Experimento de follow-ups AI-only encerrado — unidade 0134

- Traces adicionais mostraram estados residuais de combo e falta de recuperação automática do rival. As alterações de gameplay experimentais provocaram falha no smoke de dano bilateral (no primeiro caso: azul 99,08, vermelho 0; três inícios de ataque vermelho sem hit) e foram revertidas.
- O baseline voltou ao SHA da arena registrado na matriz v3; confronto isolado baseline mediu 10/5 hits e 99,28/48,64 dano. Aumentar regras de recuperação e reset sem teste mais delimitado não foi vantajoso. A instrumentação de trace foi mantida, sem mudar gameplay.
- A falha, as variantes e a decisão estão em `.agent/evidence/arena-ai-mirror-followup-experiment-v1.md`. Unidade encerrada como experimento revertido; nenhuma correção ou aprovação de balanceamento é alegada. GATE-08 continua aberto.

## Benchmark AI-only no baseline atual — unidade 0135 (em andamento)

- O resultado de 100.224 partidas v1 foi produzido com um SHA antigo de `scripts/arena.gd` e não verifica as correções atuais. Foi iniciado um benchmark separado de 100.000 partidas sob `.agent/evidence/ai-combat-benchmark-100k-v2-progress.json`, preservando integralmente v1.
- Primeiro lote seed 2026: 432/432 partidas concluídas em 57,3 s. Processo segue ativo e o manifesto grava resultados por seed. A unidade está em andamento; não há gate/balanceamento aprovado.
- Enquanto roda, não modificar arquivos de entrada hashados pelo runner. PID 273373 e outras tarefas preexistentes permanecem preservados.
- Varredura parcial `.agent/reports/ai-combat-benchmark-v2-interim-anomaly-scan.md`: ao chegar a 4.752 jogos (11 lotes), lado azul/vermelho estava quase simétrico, mas algumas classes e elementos exibiam sinais marginais grandes. São hipóteses parciais, sem correção por comparações múltiplas e sem calibração; revisar os estratos e matchups após a coleta de 100k.

## Destinos do menu visíveis em 1280×720 — unidade 0136

- A captura antiga mostrava somente sete destinos porque o cartão organizava quinze ações em uma coluna. Reorganizei os mesmos botões em duas colunas, sem remover nem renomear rotas.
- `main_menu_smoke.gd` agora verifica duas colunas e que todos os quinze destinos estão contidos no cartão. Smoke passou em 1,3 s. A captura OpenGL 1280×720 foi inspecionada: todos os botões aparecem legíveis; a coleção permanece acessível. Captura atual `.agent/evidence/main-menu-1280x720.png`; versão anterior preservada como `main-menu-1280x720-v1.png`.
- O uso de `--headless` não serve para essa captura: o renderizador dummy retorna textura nula. A ferramenta concluiu corretamente com OpenGL; não foi necessário alterar o código do capturador.
- A tarefa ampla de acesso ao menu continua aberta por destinos/serviços ainda ausentes, incluindo servidores comunitários; esta unidade valida visibilidade e layout, não aprova a seção 34.

## Folha de ataque da Ember Fox — unidade 0137

- Criada uma mordida animal de quatro quadros em PNG RGBA, registrada em `assets/art/animation-provenance.json` com origem, layout e hash. Foi importada pelo pipeline oficial do Godot. Um primeiro refinamento opaco foi descartado antes de integrar.
- Novo adaptador exclusivamente visual na cena da arena seleciona antecipação, lançamento, impacto e recuperação durante o golpe e volta à tira idle depois. Não escreve dados de combate. As demais espécies preservam seus recursos atuais.
- Smoke focado passou verificando as quatro fases, restauração, fallback de não-raposa e hash de simulação idêntico. Captura OpenGL inspecionada; `tools/validate_assets.py` passou com validação genérica de grid, alpha genuíno e quadro não vazio.
- Implementação artística de uma espécie concluída; `arena.vertical_slice` continua aberta para as outras espécies e estados, qualidade geral e verificação integral. Checkpoint `.agent/checkpoints/0137-ember-fox-bite-animation.md`.
- Nota de recuperação operacional do benchmark: o teste headless de asset foi iniciado antes da importação do PNG, fazendo o seed 2045 falhar. Após `godot --headless --path . --import`, o mesmo seed e manifesto foram retomados e completados sem perder os 8.208 jogos anteriores. Processo completo retomado; `.agent/evidence/ai-combat-benchmark-v2-recovery-v1.md`.

## Ataque básico autoral para quatro espécies — unidade 0138

- Adicionadas folhas de investida do texugo, varrida d'água da lontra e estocada de chifres do besouro. `arena_attack_visuals.gd` agora seleciona cada folha por espécie e mapeia os quatro momentos do golpe; idle original restaura no fim. Não toca `scripts/arena.gd` nem qualquer regra/estado de simulação.
- Smoke cobre 4 espécies × 4 quadros, recuperação idle, uso no rival e hash de simulação inalterado. Capturas OpenGL de impacto de cada espécie foram inspecionadas. Validador de arte passa para oito folhas transparentes integradas e checagem genérica de grade.
- Primeiro foram importados os três novos PNGs em um lote Godot e só depois referenciados pelo renderer; isso evita repetir a falha de preload da unidade anterior. Evidências e limites no checkpoint `.agent/checkpoints/0138-roster-attack-animations.md`.
- Ainda faltam visuais próprios para outros golpes/estados/arquétipos, áudio e revisão audiovisual final; fatia da arena e gates continuam abertos.


## Endereço remoto TLS para arena — unidade 0139

- A cena online pode receber endpoint `wss://` remoto; `ws://` fica restrito a loopback. URLs com credenciais embutidas são recusadas. O cliente local continua funcionando pelo wrapper anterior.
- PASS: smoke de política e `tools/run_network_arena_smoke.sh` (lobby temporário, duas cenas, servidor local empacotado). Comandos e limites em `.agent/evidence/network-arena-remote-endpoint-v1.md`; checkpoint `.agent/checkpoints/0139-remote-arena-endpoint.md`.
- Nenhum servidor externo foi contatado. O bind loopback, ausência de diretório comunitário e falta de validação de deployment deixam a tarefa de multiplayer remoto e GATE-09 abertos.

## Fuga adaptativa na borda — unidade 0141

- Corrigida a oscilação da IA adaptativa junto à borda: quando fugir está bloqueado durante o ataque rival, ela segura posição em vez de alternar um passo de avanço e outro de fuga. Com espaço disponível, mantém o recuo; no bloqueio, pode contra-atacar.
- `make ai-adaptive-boundary-smoke` passou em dois confrontos reproduzidos. A matriz diagnóstica do seed 2056 completou 432/432 com zero empates e cobertura de 72 pareamentos de estilo, 48 pares classe/elemento e 66 fusões de classe e elemento.
- Coleta oficial foi reiniciada em manifesto separado v4, com os hashes atuais. Primeiro lote: seed 2026, 432/432, zero timeout, 60,48 s. Execução rumo a 100.000 partidas permanece em andamento; GATE-07 aberto.
- Reproduzido oficialmente o antigo seed travado: seed 2056 concluiu 432/432 em 62,875 s sem timeout. V4 alcançou 13.392/100.000 partidas; ainda não fecha a cobertura de 100k nem GATE-07.
- Detalhes, limites e evidências: `.agent/checkpoints/0141-adaptive-retreat-edge-stall.md`. A matriz seed 2056 e os dois smokes não substituem a coleta e revisão completas.

## Cobertura nominal de cues de minigame e chefe — unidade de áudio

- O manifesto agora declara `category`, `event` e `context` para os cues estáticos dos doze minigames e para `warning`/`impact` do Rootback. O gerador preserva esses campos quando reconstrói o manifesto; não houve regeneração de WAVs.
- O validador e o smoke focal verificam contexto, caminho exato, SHA-256 e formato PCM16 mono 22.050 Hz. PASS: 16 faixas, 32 SFX, 6 loops de ambiente, 12 contextos de minigame e 2 cues de chefe; os 80 WAVs mantiveram seus hashes.
- Esta unidade não prova mixagem, audição ou playback em cena; chuva/caverna/festival aguardam seus contextos de bioma/evento. GATE-15 e `audio.full_catalog_v1` continuam abertos. Evidências `.agent/checkpoints/audio-scene-cue-manifest-coverage-v1.md` e `.agent/evidence/audio-scene-cue-manifest-coverage-v1.txt`.

## Diretório manual de servidores comunitários — menu

- Adicionada a rota **Community Servers** ao menu principal. A lista salva até 24 endereços locais e permite abrir a arena com o endereço escolhido preenchido; o jogador ainda clica Connect.
- O armazenamento reutiliza a política atual de endpoints (`ws://` somente em loopback; remoto via `wss://`) e impede URL com credenciais, duplicata e entradas inválidas. Testes de persistência e fluxo de menu passaram; nenhum servidor externo foi contatado.
- `scene_flow_smoke` agora exige que a exploração restaure `ambience_mosslight.wav` após a corrida aquática. O diretório cobre acesso manual por endereço, não descoberta ou matchmaking. Seção 34 e GATE-09 seguem em andamento. Evidências `.agent/checkpoints/community-server-directory-manual-v1.md` e `.agent/evidence/community-server-directory-manual-v1.txt`.

## Descoberta local de salas públicas — AW v1

`CreateRoom` continua criando sala privada quando o cliente envia `{}`; o campo opcional `visibility:"public"` permite entrada na descoberta local. Kinds 8/9 consultam e retornam até 16 salas públicas com vaga no servidor conectado, em ordem por ID. A cena da arena expõe o toggle Public, Browse e seleção antes de Join. Não lista salas privadas, cheias ou com partida iniciada. `network.public_room_discovery_v1` tem evidência de teste Go, cliente de dois jogadores e smoke visual com servidor Linux empacotado em `.agent/evidence/network-public-room-discovery-v1.txt`. Limite: descoberta somente no servidor conectado; nenhum matchmaking global/automático ou servidor remoto foi verificado; GATE-09 continua aberto.

## Reconexão de partida ativa — arena AW v3

Cada slot recebe token aleatório de reconexão no ArenaStart. Se um jogador cair, a arena pausa por até 30 segundos; o peer recebe aviso. Kind 18 retoma a sessão e kind 19 devolve snapshot/slot com token rotacionado e atualiza o estado do peer. A biblioteca Go reatribui o ID de sessão ao mesmo fighter, preservando tick e sequência; após expiração o servidor aborta a partida e rejeita o token. O cliente oferece Reconnect e retoma automaticamente após Hello. `network.active_arena_reconnect_v1` passou testes de estado, sequência, replay, expiração, dois clientes e cena com servidor Linux empacotado; evidência `.agent/evidence/network-active-match-reconnect-v1.txt`. Escopo ainda volátil/loopback: reconexão de coop v2, persistência pós-restart e GATE-09 continuam em aberto.

## Reconexão de co-op ativo — AW v2

A unidade `network.active_coop_reconnect_v1` implementa retomada da partida cooperativa em memória. A desconexão mantém o slot, pausa a simulação por até 30 s, avisa o peer e permite rebind da sessão preservando tick, estado e sequência aceita de inputs. O kind 13 solicita a retomada e o kind 14 retorna snapshot e token rotacionado; o peer recebe o snapshot autoritativo. Expiração aborta com snapshot/resultado terminal, preservando a recuperação terminal de kind 12.

Verificações focadas: Go protocol/simulation e testes de lobby co-op passaram; o smoke Godot de protocolo passou; dois clientes Godot retomaram a sessão, continuaram a partida e receberam hash terminal igual. Um `go test` amplo do lobby falhou uma vez por timeout de input numa prova de arena preexistente sob contenção do benchmark; a execução focada das provas co-op passou. Evidência `.agent/checkpoints/network-coop-active-reconnect-v1.md` e `.agent/evidence/network-coop-active-reconnect-v1.txt`. GATE-09 permanece aberto para demais modalidades, hosting e critérios da seção 36.

## Matchmaking FIFO de arena — AW v1

A cena da arena agora oferece Quick Match. O cliente entra numa fila FIFO do lobby local; o primeiro jogador vira host, o segundo recebe o mesmo identificador de sala privada, e ambos seguem pelo fluxo de arena autoritativa AW v3 já existente. O host inicia a partida. Kind 12 cancela enquanto ainda está na fila; desconexão remove a entrada pendente. O matchmaking não usa rating, fila cross-server ou bots.

Verificação: protocolo Go completo, testes Go de pareamento/cancelamento/desconexão repetidos 10 vezes, smoke Godot de protocolo, smoke E2E de duas cenas da arena, smoke da arena empacotada e smoke do co-op com retomada passaram. Os pacotes Linux/Windows foram reconstruídos; o ciclo de vida Linux passou, Windows não foi executado. GATE-09 permanece aberto para bot fill, equipes, espectadores, replay, matchmaking completo, hosting remoto e demais critérios.


## Matchmaking com bot de preenchimento

Após 15 segundos sem par humano, o primeiro jogador FIFO recebe uma sala privada de arena 1v1 contra `moss_badger`; o AW v3 inicia automaticamente e recebe inputs do bot pelo mesmo caminho autoritativo dos jogadores. A heurística usa distância, dash/cooldown, energia e ataques; não é balanceada. `network.arena_matchmaking_bot_fill_v1` passou testes Go repetidos 10 vezes, E2E Godot de duas cenas, reconstrução do servidor Linux/Windows e smoke de processo Linux empacotado. Evidências `.agent/checkpoints/network-arena-bot-fill-v1.md` e `.agent/evidence/network-arena-bot-fill-v1.txt`. O atraso de 15 s é coberto deterministamente no Go com relógio de teste em zero; Windows foi só cross-compiled. Times, espectadores, replay, cross-server e hosting remoto seguem pendentes; GATE-09 não foi aprovado.


## Espectadores de arenas online

O protocolo AW v1 aceita `JoinActiveSpectator` (kind 13) por ID de sala; a arena ativa responde com papel de espectador e entrega o snapshot AW v3 atual e seguintes. Até seis observadores por sala recebem snapshots, aviso de pausa/reconexão e resultado terminal. Eles não ocupam slots de lutador, não recebem token de reconexão e inputs são rejeitados; a UI Watch exibe os dois animais sem permitir comandos. `network.spectator_smoke` cobre três cenas, tick/hash compartilhado, tentativa de input e remoção sem abortar a partida; Go repete testes 10 vezes, incluindo resultado de abort da arena. Protocolo Godot, smokes online, arena empacotada Linux, ciclo de vida Linux e builds do servidor Linux/Windows passaram. Windows permanece cross-compiled, não runtime. Evidências `.agent/checkpoints/network-live-arena-spectators-v1.md` e `.agent/evidence/network-live-arena-spectators-v1.txt`. Este recorte é espectador ao vivo de arena 1v1 no servidor conectado. Replay básico AW v3 foi adicionado na unidade seguinte; espectadores de times/RPG, hosting remoto e aceitação integral de GATE-09 seguem pendentes.

## Replay online de arena AW v3 — recorte verificado

- Arena concluída armazena snapshots no tick 0, a cada seis ticks (10 Hz) e no terminal; comandos aceitos são reexecutados no servidor e o artefato só é liberado se snapshot e resultado finais coincidirem, inclusive abortos.
- AW v1 kinds 15–18 oferecem manifesto e páginas dinâmicas de frames/comandos, cada payload sob 1 KiB. O cliente Godot consome páginas ordenadas (smoke de paginação usa transporte simulado; `network_replay_download_smoke.gd` verifica o download real), apresenta playback com seek e 0,5×/1×/2×, e exporta JSON local.
- `make network-replay-smoke` passou em Go/protocolo, paginação/seek/playback Godot e E2E real de dois clientes Godot baixando replay pelo lobby WebSocket. `network-arena-smoke` também passou após correção de validação por versão/kind. O smoke atual de reconexão e cena empacotada passou. Evidência `.agent/evidence/network-online-arena-replay-v1.txt`.
- Replay é apenas 1v1 AW v3, membro-only e volátil com a sala. GATE-09 continua `IN_PROGRESS`; times, hosting remoto e replay persistente permanecem obrigatórios.


## Guia de hospedagem comunitária — documentação

- `NETWORK_HOSTING.md` agora fornece o procedimento com binário standalone, bind loopback, proxy Caddy/TLS para WSS, health check e endpoint do diretório comunitário. Mantém claros os limites: salas/replays voláteis e ausência de catálogo global, operação externa, NAT traversal ou runtime Windows verificados.
- `local-lobby-server-smoke` passou no binário Linux empacotado (health/readiness, lifecycle). Isto prova o artefato local, não hosting externo nem GATE-09. Evidência `.agent/checkpoints/community-hosting-guide-v1.md`.

## Núcleo autoritativo de equipe online — simulação v1

`server/internal/simulation/arena/team.go` adiciona um ruleset separado `arena-team-authority-v1`: quatro slots fixos, um dono por sessão, times 0–1/2–3, inputs por slot com sequência estrita, resolução simultânea, alvo estável, KO/timeout por equipe e replay determinístico com hash. O duelo AW v3 continua em suas estruturas anteriores. `go test -count=1 ./internal/simulation/arena` passou; logs e critérios em `.agent/checkpoints/network-team-arena-sim-v1.md`. Esta é somente a camada de simulação: protocolo, lobby, clientes Godot e E2E 2v2 ainda não existem; GATE-09 segue aberto.

## Envelope AW v4 de equipes — contrato inicial

Go `protocol.Frame` agora aceita a versão 4 apenas com kinds 20–26, reservados a start/start result/input/snapshot/result/resume/error do ruleset `arena-team-authority-v1`. AW v1/v2/v3 permanecem com seus intervalos; testes de fronteira e colisões de par versão-kind passaram. `NETWORK_SPEC.md` deixa claro que os schemas payload, lobby e cliente Godot ainda não foram integrados. Evidência `.agent/checkpoints/network-team-arena-protocol-v1.md`; não há claim E2E nem aprovação de GATE-09.

## Contrato cliente Godot da arena em equipe v1

`NetworkProtocol` aceita AW v4 e valida schemas estritos de quatro lutadores/equipes; `NetworkClient` expõe start, input e retomada tipados e recebe eventos v4 com slot/equipe/token. `make network-protocol-smoke` passou em Godot 4.6.1 mantendo cobertura v1–v3. O lobby ainda não roteia versão 4 nem oferece sala 2v2 real. Checkpoint `.agent/checkpoints/network-team-arena-godot-contract-v1.md`; GATE-09 continua aberto.


## Arena online 2v2 AW v4 — slice integrado

- O lobby Go agora roteia a simulação `arena-team-authority-v1` por AW v4. Quatro participantes recebem slots estáveis pela ordem de entrada; cada um só envia comandos para seu lutador. O host inicia, o servidor valida sequência/slot, simula e emite snapshots/resultados com hash. AW v3 1v1 e os fluxos AW v1/v2 existentes passaram regressão.
- Retomada AW v4 pausa até 30 s e gira token ao restaurar o mesmo slot. Espectadores AW v1 recebem o stream de snapshots/resultados v4. Reexecução e verificação do replay terminal são feitas pelo servidor; a transferência/playback de replay de equipe ainda não está implementada.
- Cliente e cena Godot renderizam quatro criaturas, indicam equipe/slot local, iniciam 2v2 pelo host e permitem espectar. `make network-team-arena-smoke` passou: Go focado, quatro clientes NetworkClient sobre WebSocket, quatro cenas de arena mais espectador e resultado/hash terminal comum. `go test ./...`, regressão `make network-arena-smoke`, `make local-lobby-server-smoke` e importação do projeto passaram. Linux empacotado foi executado; Windows apenas cross-compiled.
- Evidências reproduzíveis e limites em `.agent/checkpoints/network-online-team-arena-v1.md` e `.agent/evidence/network-online-team-arena-v1.txt`. Isto conclui a fatia de 2v2, não a seção 36 nem GATE-09: hospedagem remota, replay v4 transferível, balanceamento/persistência de loadout e outras exigências online continuam abertas.


## Especiais animados para as quatro espécies-base

- Quatro strips especiais 4×1 foram criadas a partir das referências animais existentes: Ember Fox (fireburst), Moss Badger (rootwave), River Otter (water ring) e Amber Beetle (amber pulse). O adaptador visual troca para a tira do especial durante a sequência de carga/lançamento/impacto/recuperação, tanto no lado do jogador quanto no rival, depois restaura a idle. A camada é de apresentação: smoke compara o hash autoritativo antes/depois de cada escolha de frame.
- `make arena-special-visual-smoke`, `make capture-special-visuals`, regressão `arena_attack_visual_smoke` e `python3 tools/validate_assets.py` passaram. As quatro capturas de impacto foram inspecionadas; proveniência, alpha, grid e hashes em `assets/art/animation-provenance.json`. Evidência `.agent/checkpoints/0142-authored-special-attack-roster.md`.
- Lacunas restantes: evoluções e demais criaturas/estados, mistura classe/elemento/fusão, revisão de animação em combate completo e aceitação global de arte/arena. GATE-02/03/08 seguem abertos.

## Reações visuais de impacto para o roster-base

Quatro strips 4×1 RGBA adicionam respostas próprias de Ember Fox, Moss Badger, River Otter e Amber Beetle. `arena_attack_visuals.gd` usa a janela de hit existente para selecionar quatro quadros com prioridade temporária sobre ataque/especial e restaurar a apresentação anterior. O adapter não altera o estado de combate. Smokes focal de hit, especiais e ataques, quatro capturas OpenGL revistas e `tools/validate_assets.py` passaram; agora 16 tiras estão integradas e com proveniência/hash válidos. Checkpoint `.agent/checkpoints/0143-authored-hit-reactions-roster.md`; evidência `.agent/evidence/arena-authored-hit-reactions-roster-v1.txt`. A verificação não cobre evoluções nem fecha GATE-02/03/08.

## Configurações do menu principal — som e controles

A entrada `Settings · Sound + Controls` abre um hub no menu principal. Dali, o jogador abre o mixer independente de som existente ou a lista completa dos 17 bindings de teclado/gamepad. É possível solicitar remapeamento, cancelar com Escape, ver colisões rejeitadas e retornar; defaults ficam acessíveis. `main_menu_smoke` passou junto das rotas já cobertas, sem alterar os bindings persistidos do usuário. Capturas OpenGL de entrada/hub/controles foram revistas em 1280×720; veja `.agent/checkpoints/0144-main-menu-settings-controls.md`. Acessibilidade global e outras interfaces da seção 34 continuam pendentes.

## Contact sheet de auditoria do roster animado

`tools/build_animation_contact_sheet.py` gera um painel reproduzível lendo `animation-provenance.json` e exige cobertura exata de quatro animais-base por quatro estados já integrados: idle, ataque básico, especial e hit reaction. A imagem inclui fundo contrastante e é acompanhada de sidecar com os 16 hashes de origem e hash do resultado. `make animation-contact-sheet` foi repetido com saída byte-idêntica; inspectei a grade visualmente. É panorama de QA parcial, não aceitação da seção 12. Evidência `.agent/checkpoints/0145-animation-roster-contact-sheet.md`.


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

## Ambiente Codex Cloud e compilação no GitHub Actions

- `tools/setup_godot_4_6_1.sh` instala de forma idempotente o editor Godot 4.6.1 stable e o template Linux/X11 x86_64 do preset existente. `.codex/CLOUD_ENVIRONMENT.md` especifica o Install script, o Start skill e os domínios necessários para preparar/publicar um ambiente reutilizável na interface Codex Cloud.
- `.github/workflows/build-linux-debug.yml` compila e executa o binário empacotado por 120 frames headless e via Xvfb/OpenGL em cada push a `main`, pull request ou execução manual. O executável, checksum e manifesto ficam nos artefatos da execução por 30 dias.
- A implementação local foi validada por parse YAML, `bash -n`, execução idempotente do instalador, `git diff --check` e smoke do executável. A execução Actions `47558923128` passou e publicou um artefato verificável; a publicação do ambiente Codex Cloud segue pendente na interface da conta. O artefato não é release público nem aprovação global do jogo. Checkpoint `.agent/checkpoints/0151-cloud-and-github-actions-build.md`.

## Migração do repositório GitHub

- Conta `rfsolucoesfamiliares-tech`; `main` migrada para `rfsolucoesfamiliares-tech/wild`, com histórico completo.
- GitHub Actions run `47561856506` passou e publicou o artefato de build Linux. O ambiente Codex Cloud está publicado e conectado. O proprietário autorizou enviar o próximo commit compilável e produzir o artefato Actions.

## 2026-12-05 — Salto local do jogador 2

- P2 salta com `O` nos duelos e equipes locais. A trajetória fixa lê o perfil da espécie, registra o estado no combatente vermelho primário, participa do hash do replay e inclui subida, queda, aterrissagem, hitstop, altura de hurtbox e reset.
- `team_arena_smoke` e a suíte completa `make test` passaram. O teste local de lobby foi estabilizado para esperar o `input_count` autoritativo antes de enviar outra ação e passou em três execuções consecutivas.
- A IA continua sem ação de salto. Capturas gráficas específicas de P2 e a validação audiovisual completa seguem pendentes. Evidência `.agent/evidence/local-p2-jump-v1.md`; checkpoint `.agent/checkpoints/0153-local-p2-jump.md`. `arena.multifighter_modes`, a arena vertical slice e GATE-08 continuam em progresso.

## 2026-12-05 — Salto defensivo da IA local

- A IA adversária salta ao detectar um ataque próximo prestes a impactar nos duelos locais de exibição/Casual/Free. A trajetória fixa usa o perfil aéreo da espécie; cooldown, altura, velocidade e aterrissagem entram no estado/hashes. Hurtbox, animação e sombra acompanham o voo.
- AI-only e Competitive Trial preservam a política atual. `team_arena_smoke` e a suíte `make test` passaram. A unidade não fecha `arena.multifighter_modes` nem GATE-08. Checkpoint `0154-local-ai-jump.md`; evidência `.agent/evidence/local-ai-jump-v1.md`.

## 2026-12-05 — Build Actions da unidade 0154

- GitHub Actions run `47566889699` exportou a build Linux/X11, executou smokes headless e Xvfb/OpenGL e publicou o artefato. O download passou em SHA-256: `2b4aa136374432784b762bd2036146d7ae2279eef295e5743af3004197e1d90a` (101.580.544 bytes). É uma build de depuração, não release nem versão 1.0. Ver `.agent/evidence/github-actions-build-0155.md`.


## 2026-12-05 — Salto defensivo da IA de apoio local

- Aliados controlados por IA em equipes locais mistas 2v2–4v4 saltam diante de ataques primários próximos prestes a atingir. O salto usa física por espécie, cooldown, estado determinístico, hurtbox elevada, animação e sombra.
- `team_arena_smoke`, `make test` e `make smoke-linux-debug` passaram. A build local tem 101584800 bytes e SHA-256 `0b78790d0125957b5adeee6dff20604624bbc8a9d9e0fad2e424fd7b6c912c2c`; evidência `.agent/evidence/local-support-ai-jump-v1.md`.
- A matriz completa de modos, GATE-08 e o Goal permanecem abertos. Checkpoint `.agent/checkpoints/0156-local-support-ai-jump.md`; build Actions publicado e SHA-256 verificado no run 47569425110.


## 2026-12-05 — Build Actions da unidade 0156

- GitHub Actions run `47569425110` compilou o commit `e44a6cf653e946729f649a85b2afcb6a67ccae09` e passou na exportação Linux/X11 e nos smokes empacotados headless/OpenGL. O artefato `101584800` bytes foi baixado e conferido por SHA-256 `30cfb025b91dd5770928d7289d1ad762b0d9e1c8a1d6e6aeda4728e0ffb3a7e6`.
- Artefato de depuração com retenção de 30 dias; não é release nem versão 1.0. Evidência `.agent/evidence/github-actions-build-0156.md`; Goal e matriz da arena continuam abertos.


## 2026-12-05 — Reset de salto dos aliados IA

- Rematch agora limpa altura, velocidade, recuperação e cooldown de salto dos apoios em ambas as equipes locais, restaurando a pose no spawn.
- Smoke bilateral e `make test` integral passaram. `.agent/evidence/local-support-ai-jump-reset-v1.md`; checkpoint `.agent/checkpoints/0158-local-support-jump-reset.md`. Matriz da arena e GATE-08 seguem abertos.


## 2026-12-05 — Build Actions da correção de reset

- Actions run `47570439975` compilou `48321be0fec55bd6f6e461d84cdc214de2e23ca5` e passou nos smokes Linux/X11 empacotados e no upload. Artefato verificado: 101585168 bytes, SHA-256 `edd1301055dff79ee34d366f8708d2a8f4962049d8d59cbdeba72262aadeb30d`.
- Build debug de 30 dias; `arena.multifighter_modes`, GATE-08 e Goal permanecem abertos. `.agent/evidence/github-actions-build-0158.md`.

## 2026-12-05 — Evasão aérea da IA contra melee no chão

- Corrigido o conflito entre salto e colisão: a decisão de evasão aceita até 0,32 s de aviso e a hurtbox aérea compacta acompanha a posição elevada, permitindo que um melee no chão erre durante o arco.
- `team_arena_smoke`, `make test` integral e `git diff --check` passaram. Evidência `.agent/evidence/local-ai-jump-melee-evasion-v1.md`; checkpoint 0160. GATE-08 e Goal continuam abertos.

## 2026-12-05 — Build Actions da evasão local

- Actions run `47572085557` compilou `871f0a1f00264cd163bde194928edd8fb3412e1e` em Linux/X11 x86_64; smokes empacotados headless/OpenGL, checksum, manifesto e upload passaram.
- Binário baixado: 101586016 bytes; SHA-256 `0c1d2cf65026a920df89df12df1697744f1d283e391f366dd2f0ccdfd519d077`. Cópia para teste em `build/anima-wilds-linux-debug.x86_64`; evidência `.agent/evidence/github-actions-build-0160.md`. Ainda é build debug, não release nem versão 1.0.

## 2026-12-05 — Matriz de ordenação do matchmaking Casual

- O smoke agora isola cinco regras do seletor local: prioridade da faixa de nível, prioridade da faixa de equipamento, proximidade de poder dentro do limite, desempate estável por criatura e fallback para candidato mais próximo. Cada cenário foi repetido e produziu a mesma escolha.
- `arena_ruleset_smoke`, `make test` integral e `git diff --check` passaram. Resultado: `.agent/evidence/casual-matchmaking-order-matrix-v1.json`; relatório `.agent/evidence/casual-matchmaking-order-matrix-v1.md`; checkpoint 0162. Não é evidência de equilíbrio global nem fecha GATE-08.

## 2026-12-05 — Build Actions da matriz Casual

- Commit `53b411100854b1a2ea97019d6c20a55b70e3b60e` compilado pelo Actions run `47573504076`; export Linux/X11, smokes empacotados headless/OpenGL, checksum, manifesto e upload passaram.
- Artefato verificado: 101588512 bytes, SHA-256 `bed9b63db91f42d9ce12dec695aa624baab9d6b95bff1c2d271f958634fb80d1`. Build debug de teste em `build/anima-wilds-linux-debug.x86_64`; evidência `.agent/evidence/github-actions-build-0162.md`. Nenhum gate global aprovado.

## 2026-12-05 — Isolamento de Casual/Free no duelo local

- Os handlers internos agora rejeitam mudanças para Casual/Free durante o duelo P1/P2, mesmo quando chamados sem passar pela interface desativada. O smoke confirma que a seleção retorna a Exhibition, não abre o aviso Free e o ciclo local sai corretamente.
- `arena_ruleset_smoke`, `make test` integral e `git diff --check` passaram. Evidência `.agent/evidence/casual-local-duel-transition-v1.md`; checkpoint 0164. Equilíbrio global e GATE-08 continuam pendentes.

## 2026-12-05 — Build Actions do guard local

- Actions run `47574883238` compilou `e01584adaa2d1cebbe41f90c73fff9617cd6148e`; export Linux/X11, smokes empacotados headless/OpenGL, checksum, manifesto e upload passaram.
- Artefato baixado e verificado: 101589424 bytes; SHA-256 `08ec36a74ff74991227f768a2511fec373d90653f106da039179907cdfdd9d39`. Cópia local em `build/anima-wilds-linux-debug.x86_64`; evidência `.agent/evidence/github-actions-build-0164.md`. É build debug; não fecha a matriz nem GATE-08.

## 2026-12-05 — Matriz de entradas Casual/Free

- O smoke testa handlers e starters de torneio/Competitive Trial quando Casual e Free estão ativos. As quatro chamadas diretas deixam o hash de simulação e o modo intactos, não iniciam torneio/Trial, não selecionam caminho de registro e não abrem popup.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/casual-free-entrypoint-transition-matrix-v1.md`; checkpoint 0170. É uma verificação de isolamento de transições locais; aceitação Casual/Free, matriz de modos, equilíbrio global e GATE-08 permanecem abertos.

## 2026-12-05 — Build Actions da matriz Casual/Free

- A matriz de entradas diretas para torneio e Competitive Trial em Casual/Free passou no smoke focado e na suíte integral `make test`. Actions run `47577989981` compilou o commit `6477faa225a982fc36694d6c2b02d9a87eaf892f` e aprovou export Linux/X11, runtime empacotado, checksum e upload.
- Binário: 101589872 bytes, SHA-256 `78fc4d0e3b200c2ce05cb8fee228b920e587f308337f84a36c6542d1bc12f566`. Evidência `.agent/evidence/github-actions-build-0170.md`, checkpoint 0171; não é aprovação global de modos nem GATE-08.

## 2026-12-05 — Guards dos setters de modo Casual/Free

- Setters de equipe, FFA, sobrevivência, chefe solo/co-op, treinamento livre e AI-only agora rejeitam entradas diretas enquanto Casual/Free estão ativos. O smoke cobre todas as transições em ambos os regrasets e confirma flags, tamanho de equipe e hash inalterados.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/casual-free-alternative-mode-starter-guards-v1.md`, checkpoint 0172. A matriz global de modos e GATE-08 seguem abertos.

## 2026-12-05 — Build Actions dos guards de modo Casual/Free

- Os setters alternativos protegidos passaram no smoke local e na suíte integral. Actions run `47578799196` compilou o commit `45d127f502b8c936179c62f693cc48a36df8f326`; export Linux/X11, runtime empacotado, checksum e upload passaram.
- Binário: 101590624 bytes, SHA-256 `2ac3fa0d7ee3ab579a3f11ecc3e9b7086f490fe67300279f784fc3c615daa3c3`. Evidência `.agent/evidence/github-actions-build-0172.md`; checkpoint 0173. Não fecha a matriz global nem GATE-08.

## 2026-12-05 — Confirmação obrigatória antes da Arena Free

- A entrada em Free agora usa uma concessão de confirmação de uso único ligada ao prompt pendente. Início direto, confirmação sem prompt e repetição pós-entrada não contornam o aviso; confirmação explícita segue funcional.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/free-arena-confirmation-entry-guard-v1.md`, checkpoint 0174. Não demonstra equilíbrio global nem fecha GATE-08.

## 2026-12-05 — Build Actions da confirmação obrigatória Free

- A concessão de entrada Free de uso único está compilada no run Actions `47579533450`; export Linux/X11, smokes empacotados, checksum, manifesto e upload passaram.
- Binário local: 101591408 bytes, SHA-256 `16d79863206f5b414075640df03ee33ac68effaafaf569669d8f3f0dc7273dd4`. Evidência `.agent/evidence/github-actions-build-0174.md`; checkpoint 0175. A matriz global e GATE-08 continuam abertos.

## 2026-12-05 — Saída Exhibition acessível em Casual/Free

- O seletor de regraset permanece habilitado ao entrar em Casual ou Free; o jogador pode sair para Exhibition pela interface e restaurar o roster canônico. O smoke verifica o estado real do controle sem reativação manual.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/casual-free-exhibition-ui-exit-v1.md`, checkpoint 0176. A aceitação global e GATE-08 permanecem abertos.

## 2026-12-05 — Build Actions da saída Exhibition Casual/Free

- O seletor de regraset permanece utilizável nos dois modos para restaurar Exhibition; smoke focal e `make test` integral passaram. Actions run `47580267244` exportou e smoke-testou o commit `a90cec077879ee6baf938bd390a4fa4f80a8be24`.
- Binário: 101591408 bytes, SHA-256 `2cd8c4847e4fb1f6e96342b80c59ac517a7d9623af04cec349ea955dc74bd891`. Evidência `.agent/evidence/github-actions-build-0176.md`; checkpoint 0177. A matriz global e GATE-08 continuam abertos.

## 2026-12-05 — Recompensa da Arena Casual

- `arena_ruleset_smoke` agora confere que vitória Casual engajada salva `matches +1`, `wins +1` e `125 XP`; reentrada confirma o nível persistido. Smoke focal e `make test` integral passaram.
- Evidência `.agent/evidence/casual-match-reward-persistence-v1.md`, checkpoint 0178. É cobertura da política local de recompensa, sem alegar balanceamento global; GATE-08 segue aberto.

## 2026-12-05 — Build Actions da persistência Casual

- Run `47581282535` compilou `938b0eaddec713a15d477f353ea4a0f5750eaab4` e aprovou export, runtime empacotado, checksum, manifesto e upload. Binário de 101592000 bytes, SHA-256 `0f4a7b25514a09cbb69111425ed176ba2bfb815bd1b606f2f1d323d0e25f2fa7`.
- Evidência `.agent/evidence/github-actions-build-0178.md`, checkpoint 0179. Uma build local em `build/`; gates e Goal seguem abertos.

## 2026-12-05 — Entrada do jogador em Casual e Free

- Smoke focado percorre `Input` para `move_right` e o handler normal de `light` em ambos os modos, confirmando movimento e ataque real. Reiniciar Casual restaura a posição inicial e limpa ataque pendente.
- `arena_ruleset_smoke` e `make test` integral passaram. Evidência `.agent/evidence/casual-free-player-input-routing-v1.md`, checkpoint 0180. Sem alegação de latência/balanceamento; GATE-08 aberto.

## 2026-12-05 — Build Actions da entrada Casual/Free

- Actions run `47582456560` compilou `2cf7bd0` e aprovou export Linux/X11, runtime empacotado, checksum/manifesto e upload. Binário 101593056 bytes, SHA-256 `43393319d6d45ebb9d6ba7ee078c17865dcdc294d280a470b7420b5ba7b54355`.
- Evidência `.agent/evidence/github-actions-build-0180.md`, checkpoint 0181. GATE-08 e aceitação global continuam abertos.

## 2026-12-06 — Amostragem v5 do laboratório de combate

A análise dos confrontos v4 detectou que seis pares fixos de classe e seis de elemento eram usados repetidamente; as diferenças marginais não sustentavam análise causal. O script agora percorre 4.356 células de confronto entre pares não ordenados de classe e elemento, além dos 2.145 pares possíveis de cada catálogo de fusões. O runner agrega exposições por loadout classe×elemento e valida cobertura no relatório v5. A sequência cobre todos os 144 loadouts, com contagens desiguais (177–242); o relatório deve manter essas exposições visíveis.

Smoke real de dois seeds: 864/864 completas, zero timeouts; testes do agregador/schedule passaram. A coleta de 100k em 232 seeds está ativa. Evidência `.agent/evidence/ai-combat-benchmark-v5-sampler-smoke.md`; checkpoint 0182. GATE-07 e o Goal permanecem abertos.

### Build Actions do amostrador v5 — checkpoint 0183

Run `47585556118`, commit `db5f113c788693e3fad5b3696a7f98942eaf7b8b`: export Linux/X11, smokes empacotados, checksum e upload passaram. Executável de 101593712 bytes baixado, SHA-256 `eb77741404253fd9748ba23b3cd0b540b5ff314573d08f5b260e66262872c7ae`. Evidência `.agent/evidence/github-actions-build-0182.md`; a coleta extensa permanece ativa.

## 2026-12-06 — Acesso aos destinos da seção 34

O `main_menu_smoke` percorre os destinos funcionais do menu e passa na suíte integral registrada em `.agent/logs/main-menu-smoke.log`. O estado salvo habilita Continue; substituir mundo pede confirmação. Todas as rotas obrigatórias foram testadas e a mesma revisão foi compilada pelo Actions run `47585556118`. Unidade `phase1.main_menu_full_access` fechada apenas quanto ao acesso; interfaces específicas continuam nos respectivos gates. Evidência `.agent/evidence/main-menu-section34-access-v1.md`; checkpoint 0184.

## 2026-12-06 — Exportação Android e pre-release solicitados

Foi adicionado um preset de exportação Android arm64 para APK de teste `0.1.0-alpha.1`, com job Actions que instala SDK/JDK e template Android, assina com chave debug efêmera, valida pacote/assinatura, calcula checksum e carrega artefato de curta retenção. A etapa seguinte, ainda pendente, é validar o APK gerado e publicá-lo como `v0.1.0-alpha.1` pre-release. A versão 1.0 distribuível não foi declarada.

### Diagnóstico do primeiro Android Actions run

Linux export passou; Android parou com keystore debug incompleto. O log mostrou que Godot 4.6.1 lê `GODOT_ANDROID_KEYSTORE_DEBUG_PASSWORD`; corrigido o nome que o job gravava no ambiente. Checkpoint 0186; executar novo Actions antes de publicar qualquer APK.

### Diagnóstico Android — variante ETC2/ASTC

Na segunda tentativa (`47589258485`), o keystore deixou de falhar; o export do Godot 4.6.1 ainda marcava o projeto como não exportável sem explicar o motivo. A leitura de `platform/android/export/export_plugin.cpp` e `ResourceImporterTextureSettings` mostrou a condição: Android requer assets importados em ETC2/ASTC. Ativado `rendering/textures/vram_compression/import_etc2_astc=true`; nova execução do Actions em andamento.

### Ícone do aplicativo Android

Run `47589595788` gerou e assinou o APK, mas o check de erro bloqueou o upload pois o projeto não definia ícone. Reaproveitado o portrait original de Ember Fox em `assets/creatures/ember_fox.png` como ícone do app. Nova validação Actions pendente; checkpoint 0188.

## 2026-12-06 — Release Android `v0.1.0-alpha.1`

A Action `47590418923` gerou build Linux testada e APK arm64; validou package ID, assinatura e ZIP, calculou SHA-256 e publicou APK/checksum/manifesto no [release Android](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.1). O fluxo de release exige execução manual, sucesso de ambos builds e concede `contents:write` somente ao job publicador. A APK usa chave debug efêmera e não foi executada em dispositivo; não é release final nem Play Store. Evidência `.agent/evidence/android-release-v0.1.0-alpha.1.md`. A coleta v5 e GATE-07 permanecem abertos.

## 2026-12-06 — Prioridade Android

O Goal único ativo passou a priorizar exclusivamente Android. O jogo já configura orientação paisagem no projeto; isso não comprova adequação de menus, controles de toque ou haptics. Foram registradas as prioridades de menus legíveis em viewports pequenos, direcional virtual inferior direito, botões inferiores esquerdos e vibração curta/sutil em `.agent/OPERATING_ADDENDUM.md`. Benchmark fora do foco Android pausado no último lote completo (56.160/100.000), com manifesto preservado. Próxima unidade de implementação: `.agent/tasks.json`, `android.landscape_small_screen_ui_v1`.

## 2026-12-06 — Android landscape e controles táteis alpha2

- `window/handheld/orientation=0` corresponde a `DisplayServer.SCREEN_LANDSCAPE`; `window/stretch/aspect="expand"` permite adaptação do layout. A auditoria alpha43 encontrou e corrigiu uma afirmação anterior incorreta: o valor `1` mapeia para retrato. Main menu, minigames hub e coleção centralizam conteúdo em landscape de 800×360 e usam alvos/fontes maiores. Capturas e smoke dedicado passam.
- Overlay reutilizável oferece direcional inferior direito, seis botões inferiores esquerdos, movimento diagonal, multitouch, limpeza de ações e vibração curta/sutil por toque em Android compatível. Preset pede permissão VIBRATE.
- `make test`, UI smoke 800×360 e touch smoke passaram. Actions run `47595248898` publicou APK `v0.1.0-alpha.2`; Actions verificou pacote, ZIP, assinatura e SHA-256. Sem alegação de teste físico. Evidência `.agent/evidence/android-release-v0.1.0-alpha.2.md`, checkpoint 0191.

## 2026-12-06 — Cobertura Android em landscape pequeno

- Painel de som agora se centraliza no viewport, torna seus quatro controles deslizantes roláveis e inclui botão de fechamento na tela. GUI usa explicitamente o caminho touch-to-button do Godot. Botões de menu, remapeamento e arena ampliados; modal de controles da arena responde à altura disponível e permanece acessível via rolagem.
- Novo smoke cobre settings/audio/remap/support/community/new-world, minigames, coleção, arena e áreas de toque safe-area em 800×360 e 720×320. `make test` passou antes do último ajuste de resize da arena; smokes específicos Godot 4.6.1 passaram depois.
- Actions `47597984198` publicou `v0.1.0-alpha.3`, APK arm64, SHA-256 `7299b8c0be0500126db2cc6523090fb917f3c0d43a1bdeea159c09ce8cd63ae5`. Dispositivo real não testado. Checkpoint 0192.
- Próxima tarefa: criar pausa/retorno touch-first Android; atualmente não há pause menu em jogo.

## 2026-12-06 — Pausa e navegação de gameplay Android

- Overlay Android agora permanece ativo durante pause e oferece botão superior direito, painel central com Retomar/Som/Voltar ao menu e intercepta Escape/Back Android. O mixer permanece tocável sem despausar a partida. Virtual input é limpo antes de congelar a partida; ao sair, a árvore é reativada antes da navegação. Multiplayer `Network*` fica fora de pause local para não congelar simulação remota.
- Smoke focal cobre arena, exploração, minigame, retorno e retomada, alvo seguro em 800×360/720×320 e progressão salva inalterada. Controle tátil e cobertura de telas existentes passaram; Actions/APK alpha4 pendente.
- Evidência local `.agent/evidence/android-pause-navigation-v1.md`; checkpoint 0193. Próxima unidade: auditar e melhorar quadros de sprites/texturas na vertical slice Android, conforme nova prioridade visual do proprietário e requisitos já descritos nas seções 7, 9 e 12 da especificação.

- Actions `47599463778` e release run `47599611134` passaram; `v0.1.0-alpha.4` publicado em https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.4. APK 57.828.541 bytes, SHA-256 `9c90e82ed848e6feaaeb287b2a75413e009cc96883ceb5fd7075bf706ebcdffe`; download conferido por checksum e ZIP. Artefato debug de teste, sem validação em aparelho.

## 2026-12-06 — Quadros distintos de corrida na arena Android (em validação)

- Auditoria do runtime confirmou locomoção MOVE/RUN em frame 0 com apenas transformações de posição/escala; estados de ataque existentes já selecionavam faixas de quatro quadros. Um ciclo Ember Fox novo usa quatro poses ilustradas distintas (RGBA, 543×724 por frame), vinculado ao source image e registrado em `assets/art/animation-provenance.json`.
- Adapter de apresentação seleciona MOVE/RUN frames sem mutar simulação, preserva prioridade de ataque/hit/especial e restaura idle ao parar. `arena_attack_visual_smoke`, `arena_smoke` e regressões Android pequenas passaram. Captura real do jogo a 800×360 revisada: `.agent/evidence/android-ember-fox-run-cycle-800x360.png`.
- Primeira fatia, ainda não cobre outros animais/estados. Actions build e release Android alpha5 seguem pendentes; checkpoint 0195.

## Android visual priority update (2026-12-06)

Goal addendum explicitly prioritizes Android landscape, readable compact menus, lower-right virtual direction, lower-left commands and touch haptics. Visual acceptance now requires distinct sprite frames for actual gameplay animation and stronger player-visible procedural textures. The Ember Fox MOVE/RUN four-pose cycle is a reviewed vertical slice in alpha5, not full visual acceptance. Continue with `android.creature_sprite_frame_roster_v1` across remaining species/states and phone-scale texture review; keep the overall Goal active.

## 2026-12-06 — Locomoção por quadros para as quatro espécies Android

Os quatro animais jogáveis agora têm spritesheets de corrida com poses anatômicas distintas, integradas à apresentação da arena. `MOVE` e `RUN` escolhem os mesmos quatro quadros em cadências diferentes; a tarefa entrega base de locomoção para o roster e não implica cobertura das demais ações nem de exploração/minigames. A auditoria a 800×360 e a matriz de lacunas estão em `.agent/evidence/android-creature-run-cycle-roster-v1.md`. Smokes de animação, arena, controles, navegação e telas Android passaram. Actions `47604907678` e `47605041678` publicaram `v0.1.0-alpha.6`; APK baixado passou SHA-256/ZIP e Actions validou pacote/assinatura. Próxima unidade: `android.creature_animation_action_states_v1`.


As quatro espécies agora também percorrem seus quatro quadros de repouso durante gameplay; antes, o runtime permanecia no frame 0, embora os strips tivessem outros desenhos. Os ciclos de raposa, texugo, lontra e besouro mostram variação específica de anatomia. Capturas de jogo 800×360 por quadro, smoke de isolamento determinístico e hashes/proveniência estão em `.agent/evidence/android-idle-animation-quality-alpha12.md`; validação de assets passou. Esta unidade não cobre todas as ações/espécies da §12, nem o audit completo de texturas. Alpha12 ainda aguardando Actions e publicação.


Cada espécie-base agora tem um strip próprio de ataque pesado com quatro quadros desenhados de carga, avanço, impacto e recuperação. A apresentação seleciona essas poses para jogador e rival sem alterar simulação ou hitboxes; o smoke verifica cada fase das quatro espécies. Contato de 48 estados e capturas 800×360 estão em `.agent/evidence/android-heavy-attack-animation-alpha13.md`. Validação local de assets e smoke passaram; Actions/release alpha13 aguardando. Outros estados, famílias e texturas ainda não atendem a §12.


## 2026-12-06 — Alpha14 visual: aterrissagem em quadros

Adicionados strips LAND de quatro frames transparentes para raposa, texugo, lontra e besouro. Seleção sequencial a 30 ms por quadro percorre impacto, compressão, recuperação e estabilização sem mudar hitboxes ou simulação. Smoke focal, validador de assets e contato com 13 estados/52 combinações passaram; revisão visual baseada em capturas 800×360. A arte de aterrissagem fecha uma lacuna de estado, não a qualidade global prevista em `PROJECT_SPEC.md`: texturas procedurais e conteúdo de outras telas/famílias permanecem pendentes. Capturas, verificações e auditoria: `.agent/evidence/android-landing-animation-alpha14.md`.


## 2026-12-06 — Android alpha14 publicado

GitHub Actions exportou e publicou `v0.1.0-alpha.14` após os smokes Android, verificações do pacote arm64 e assinatura. APK baixado do release e conferido por SHA-256/ZIP, preservado em `build/` local sem rastrear build/cache. Evidência completa: `.agent/evidence/android-release-v0.1.0-alpha.14.md`. A cobertura de aterrissagem é um incremento; a revisão abrangente de texturas, famílias/modos e aparelho real permanece pendente.


## 2026-12-06 — Textura artística na arena Android

A composição processual do cenário de combate foi substituída por textura de fundo original Rootstone, otimizada por pipeline reproduzível para 640×360 e 128 cores. Tela OpenGL de 800×360 demonstra visibilidade do HUD e criaturas sobre piso mais rico; orçamento RGB bruto ~0,66 MiB. Source, prompt, hash, processador e smoke estão documentados em `.agent/evidence/android-arena-texture-alpha15.md`. Revisão de texturas fora da arena e teste físico seguem abertos.


## 2026-12-06 — Android alpha15 publicado

GitHub Actions compilou e publicou `v0.1.0-alpha.15`; verificação pós-download de checksum e ZIP passou. O APK arm64 de 94.618.367 bytes foi mantido em `build/` local ignorado. Fundo Rootstone e capturas LAND foram revisados na dimensão real 800×360. Registro: `.agent/evidence/android-release-v0.1.0-alpha.15.md`. A prioridade visual permanece pendente em cenários/telas e famílias adicionais.

## 2026-12-06 — Quadros de corrida na exploração Android (alpha16 em validação)

O personagem da exploração agora percorre strips de idle e corrida específicos das quatro espécies-base. O movimento seleciona quatro desenhos reais por strip; ao parar, restaura o idle. Espécies evoluídas mantêm sua própria arte estática em vez de usar incorretamente o strip da forma-base. `exploration_smoke` passou em Godot 4.6.1 e cobre seleção das quatro espécies, ciclo e retorno ao repouso. Capturas OpenGL com quatro quadros por espécie foram revisadas a 800×360 por quadro. Elas confirmam poses desenhadas variadas, mas a figura ainda ocupa poucos pixels no frame completo, limitando a percepção das diferenças; melhorar a leitura em tela pequena segue pendente. Formas evoluídas, minigames, estados restantes, outras famílias e auditoria ampla de texturas permanecem abertos. Evidência: `.agent/evidence/android-exploration-run-frames-alpha16.md`.


## 2026-12-06 — Android alpha16 publicado

GitHub Actions push `47624757746` e release `47624924137`/publish job `146004529460` passaram. `v0.1.0-alpha.16` foi publicado; APK baixado, SHA-256 e integridade ZIP conferidos e salvo em `build/`. Registro: `.agent/evidence/android-release-v0.1.0-alpha.16.md`. A integração de corrida da exploração é uma fatia; a prioridade de frames/texturas e validação física permanece aberta.


## 2026-12-06 — Corrida do Bosque com quadros e cenário Android (alpha17 em validação)

A corrida deixou os sprites estáticos e passou a usar quatro quadros de corrida e idle das quatro espécies-base no jogador e no texugo rival. Um cenário original de pista Mosslight substitui as formas geométricas por detalhe de terra, rochas e vegetação, com três faixas legíveis e preenchimento landscape completo. O jogador e o rival agora aparecem separados na largada. Smoke de corrida, validador de assets/proveniência e capturas OpenGL em 800×360 passaram. A leitura das figuras pequenas continua em revisão; ataque/dano/queda/resultados, formas evoluídas, outros modos e aparelho real permanecem pendentes. Evidência: `.agent/evidence/android-ground-race-visual-alpha17.md`; próximo: publicar APK alpha17 pelo Actions.


## 2026-12-06 — Android alpha17 publicado

`v0.1.0-alpha.17` foi compilado e publicado pelo GitHub Actions (run `47627440420`; jobs de export `146012011868` e release `146012446561`). O APK arm64 tem 97.519.372 bytes, SHA-256 `10dc04a6a57a17df3ba270986704592b1b817507cd7cd9fb232a720a71bac8e7`; checksum e integridade ZIP foram verificados. UI Android, viewport, toque, pausa/navegação, animações de exploração/corrida/criatura e arena passaram em CI. Evidência: `.agent/evidence/android-release-v0.1.0-alpha.17.md`. A auditoria visual geral continua aberta para estados, espécies evoluídas, outros modos, texturas e leitura em tela física.

## 2026-12-06 — Fundo texturizado da Corrida Aquática (alpha18 em validação)

A auditoria encontrou água em faixas/gradientes planos e vegetação desenhada por linhas na corrida aquática. Integrei uma cena original de caverna submersa texturizada, reduzida a RGB 640×360, paleta de 192 cores (285 KB comprimidos; 0,66 MiB brutos), com proveniência e gerador verificáveis. O fundo se adapta à proporção landscape sem esticar a arte; indicadores de faixa seguem discretos. HUD, corredores, itens e lógica permanecem. Smokes e validator passam; captura OpenGL runtime a 800×360 revisada em `.agent/evidence/android-aquatic-race-texture-alpha18.md`. As poses de nado ainda precisam de quadros reais por espécie. Próximo: publicar APK Android alpha18 por GitHub Actions.

## 2026-12-06 — Quadros de nado da Corrida Aquática (alpha19 em Actions)

Adicionei quatro quadros desenhados por espécie-base (Ember Fox, Moss Badger, River Otter e Amber Beetle) e usei o strip da espécie selecionada para o jogador; o rival lontra usa o mesmo ciclo com fase oposta e faixa separada. A escala de render aumentou para leitura no viewport completo de 800×360. Quatro capturas OpenGL runtime foram revistas. Raposa, lontra e besouro variam membros/cauda claramente; a variação do texugo é perceptível, mas mais discreta e segue aberta para refinamento. O smoke assegura quatro quadros únicos por espécie e isolamento da distância, oxigênio, pontuação e colisões. Smokes aquáticos e validator passam; folhas brutas não entram no APK. Ver `.agent/evidence/android-aquatic-swim-animation-alpha19.md`. `v0.1.0-alpha.19` foi publicado e verificado; release registrado em `.agent/evidence/android-release-v0.1.0-alpha.19.md`.

## 2026-12-06 — Moss Badger nado v2 (alpha20 em preparação)

As quatro poses do texugo agora separam melhor os movimentos das patas na escala de captura 800×360. O arquivo v1 continua arquivado com hash/proveniência, e o runtime aponta para um strip v2 de mesmas dimensões. Capturas reais, frame smoke, gameplay smoke e validator passam; total de 57 strips na provenance, sendo 56 ativos em runtime, pois o v1 texugo está supersedido. Evidência: `.agent/evidence/android-moss-badger-swim-frames-alpha20.md`. Export e pre-release `v0.1.0-alpha.20` estão pendentes pelo Actions.

`v0.1.0-alpha.20` foi publicado e conferido: `.agent/evidence/android-release-v0.1.0-alpha.20.md`. O APK contém a textura do texugo v2 e exclui as folhas brutas de origem.

## 2026-12-06 — Ciclos de voo Android (alpha21)

A corrida aérea agora seleciona quatro poses desenhadas de voo por espécie-base (raposa, texugo, lontra e besouro), com um fundo ilustrado texturizado de vale. A escala e distância dos corredores foram ajustadas depois de revisar renderizações OpenGL a 800×360. A simulação, hitboxes, curso e recompensas não mudam com os frames. `aerial_circuit_smoke.gd` verifica as poses, o fundo, o frame timer e isolamento da simulação; `tools/validate_assets.py` valida transparência, unicidade e hashes. Ainda é uma fatia do escopo visual geral; outros estados/modos e consistência pixel-art seguem abertos. Ver `.agent/evidence/android-aerial-flight-animation-alpha21.md`. Release `v0.1.0-alpha.21` passou pelo GitHub Actions; checksum/ZIP e inclusão de recursos foram conferidos em `.agent/evidence/android-release-v0.1.0-alpha.21.md`. Auditoria global ativa.

## Android obstacle course — alpha22

- A trilha de obstáculos escolhe strips existentes de quatro quadros (idle, run, airborne, dodge, landing, match outcome, knockout) para raposa, texugo, lontra e besouro. O estado visual segue timers existentes e não altera hitboxes, progressão, RNG ou regras de colisão.
- Background ilustrado 640×360 e ilustrações específicas de tronco, galho, rocha e frutas foram integrados ao desenho do percurso. A cava usa polígonos/contornos procedurais. Faixas/rival receberam melhor separação e o HUD aumentou para caber legível em tela pequena.
- Evidência renderizada na viewport Android real e lacunas: `.agent/evidence/android-obstacle-course-animation-alpha22.md`. Smoke e validador de assets passam. Este slice não cobre evoluções nem os restantes estados de combate da §12.
- Release Android alpha22 publicada e verificada em `.agent/evidence/android-release-v0.1.0-alpha.22.md`; o gate global de animação/textura permanece em andamento.

## 2026-12-06 — Ataques básicos evoluídos Android (alpha24 em publicação)

Cindercrest recebeu quatro poses de mordida e Bramblefort quatro poses de investida, com tiras específicas por forma e sem reaproveitar sprites da espécie-base. A captura OpenGL a 640×360 foi gerada e revisada para ambas; poses, silhueta e HUD permanecem legíveis. O smoke confirma seleção dos quatro frames, restauração visual e hash de simulação intacto; `tools/validate_assets.py` confirma 65 tiras e hashes de proveniência. Evidência `.agent/evidence/android-evolved-basic-attacks-alpha24.md`. §12 continua aberta para ataques pesados/especiais, defesa, dano, recuperação/resultados evoluídos, demais famílias/estados, texturas em outros modos e teste físico.

## Alpha24 publicada

`v0.1.0-alpha.24` publicada e baixada para validação; Actions push `47643593969` e build/release `47643785450` passaram. APK arm64 de 101.916.787 bytes, SHA-256 `203cf050dc5c61efe6242eb5e40c9e537596147891f6c0b0e83aa5e7c7fba228`; checksum, ZIP, package/signature da CI, strips incluídas e folhas fonte excluídas confirmados. Evidência `.agent/evidence/android-release-v0.1.0-alpha.24.md`.

## 2026-12-06 — Ataques pesados das formas evoluídas Android (alpha25 em publicação)

Cindercrest ganhou quatro quadros de varredura flamejante com a cauda; Bramblefort ganhou quatro quadros de investida pesada com o manto de pedra. Ambos são arte específica da forma evoluída, com poses distintas de preparação, impulso, impacto e recuperação. Capturas do jogo foram inspecionadas no viewport landscape 640×360. O smoke confirma seleção temporal e hash da simulação preservado; o validador confirma 67 strips, incluindo 66 integrados, e proveniência. Evidência `.agent/evidence/android-evolved-heavy-attacks-alpha25.md`. O gate §12 continua aberto.

## Alpha25 publicada

`v0.1.0-alpha.25` foi publicada. Actions push `47645060560` e build/release `47645229945` passaram, incluindo os smokes Android e verificação de pacote/assinatura. APK arm64 de 104.039.272 bytes, SHA-256 `9208f08e7aa084ec412e6c50f92a0335783324d7e94d3552f3d69777b185fe28`; checksum/ZIP locais conferidos. As duas tiras pesadas evoluídas estão no bundle e as folhas fonte foram excluídas. Registro `.agent/evidence/android-release-v0.1.0-alpha.25.md`.

## 2026-12-06 — Ataques especiais das formas evoluídas Android (alpha26 em preparação)

Cindercrest recebeu quatro poses do estouro de fogo; Bramblefort, quatro poses da onda de raízes. Os frames foram integrados à timeline existente, são diferentes por quadro e forma, e a seleção não muda a simulação. Smoke, validator de proveniência e capturas runtime em 640×360 passaram. Evidência `.agent/evidence/android-evolved-special-attacks-alpha26.md`. Defesa, dano, recuperação/resultados evoluídos e restante da matriz §12 permanecem abertos.

## Alpha26 publicada — Android

GitHub Actions `47646347892` passou nos smokes Android, export arm64 e publicação de `v0.1.0-alpha.26`. O APK baixado tem 106.313.321 bytes e SHA-256 `85799d23382126850b7553a4a19080f2d51ea33c98e7fe70c675314298c09a65`; checksum/ZIP conferidos. As duas strips especiais evoluídas estão empacotadas e as folhas fonte foram excluídas. Evidência `.agent/evidence/android-release-v0.1.0-alpha.26.md`. A auditoria §12 continua em andamento.

## 2026-12-06 — Defesa e reação a dano evoluídas Android (alpha27 em preparação)

Cindercrest recebeu quatro poses de guarda com proteção da cauda flamejante e quatro reações de impacto/recuo/recuperação. Bramblefort recebeu quadros próprios com bloqueio pela armadura pétrea e perda/retomada de equilíbrio. As capturas 640×360 foram revisadas em runtime. Smoke preserva hash de combate; validator confirma 73 tiras com proveniência. Evidência `.agent/evidence/android-evolved-defense-hit-reaction-alpha27.md`. A validação em handset e restante da matriz §12 continuam pendentes.

## Alpha27 publicada — Android

Actions `47648515364` passou nos smokes, export arm64 e publicação de `v0.1.0-alpha.27`. APK baixado: 110.541.670 bytes, SHA-256 `39cd3b8e35acda75fb615ab9291df6cc56e07b5740fe6d685f53dc22aa0f33aa`; checksum/ZIP passaram. CI verificou package/assinatura, e o bundle inclui as quatro tiras de guarda/dano sem folhas brutas. Evidência `.agent/evidence/android-release-v0.1.0-alpha.27.md`. §12 permanece em andamento.

## Android alpha28 — recuperação e resultados de formas evoluídas

O adaptador visual seleciona strips próprios de Cindercrest/Bramblefort para knockdown/recovery e resultado final; a derrota usa os dois primeiros quadros e a vitória os dois últimos, com KO/recuperação e celebração visivelmente distintos. Os quatro casos e seus hashes de simulação são verificados no smoke. Capturas viewport Android landscape 640×360 e lacunas estão em `.agent/evidence/android-evolved-recovery-outcome-alpha28.md`. Isso não fecha a seção 12: outras espécies/formas/modos, salto/queda/aterrissagem, famílias de textura procedural e teste físico continuam pendentes.


## Sprites de salto/queda/aterrissagem evoluídos — alpha29

`arena_attack_visuals.gd` resolve strips próprios para Cindercrest/Bramblefort nos estados airborne e landing, incluindo restauração da textura evoluída após recuperação do estado. Foram adicionadas quatro folhas-fonte e quatro tiras processadas com proveniência. Smoke comprova seleção dos 4 quadros por evolução e hash de simulação inalterado; validator relata 81 tiras e 80 integradas. Capturas de runtime OpenGL 640×360 inspecionadas e anotadas em `.agent/evidence/android-evolved-airborne-landing-alpha29.md`. Não aprova o gate visual completo: restantes espécies/formas/modos/texturas e testes físicos Android continuam pendentes.


## Formas evoluídas Tidecrest/Auricrystal e corrida — alpha30

Foram criadas ilustrações RGBA e ciclos RUN de quatro poses para River Otter evoluída Tidecrest e Amber Beetle evoluída Auricrystal. Conteúdo da evolução agora referencia texturas válidas, tornando disponíveis suas transformações que antes não tinham imagem. A integração de movimento restaura a textura evoluída estática após a corrida. Smokes validam MOVE/RUN nas quatro evoluções e hashes inalterados; validadores aceitam 83 tiras (82 runtime) e catálogo. Capturas OpenGL runtime 640×360: `.agent/evidence/android-evolved-tidecrest-auricrystal-run-alpha30.md`. Ataques, defesa, impacto e demais estados dessas duas formas ainda são lacunas.


## Ataques básicos Tidecrest/Auricrystal — alpha31

Tidecrest agora executa uma varredura lateral com a cauda e água; Auricrystal executa uma estocada com o chifre cristalino e suas seis pernas articuladas. Ambas as formas usam quatro quadros próprios de preparação, impacto e recuperação, com textura evoluída restaurada após o ataque. Smoke focado preserva determinismo; validators reportam 85 tiras/84 integradas e conteúdo válido. Capturas runtime 640×360: `.agent/evidence/android-evolved-tidecrest-auricrystal-basic-attacks-alpha31.md`. Restantes estados evoluídos continuam abertos.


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

## Android alpha34 — defesa das formas Tidecrest/Auricrystal

`EVOLVED_GUARD_STRIPS` agora resolve as quatro poses originais por forma. O pipeline `tools/process_evolved_guard_art.py` normaliza as folhas 2×2 em strips transparentes de quatro quadros de 543×724; a proveniência guarda hash da fonte, da referência e da saída. A seleção é de apresentação e o smoke verifica frame selection e hash da simulação para as quatro fases em cada forma. GitHub Actions publicou a APK debug de teste `v0.1.0-alpha.34`. Capturas de quatro estados por forma em 640×360 foram revisadas e registradas; ainda faltam validação em aparelho Android físico e auditoria das demais espécies/estados/texturas da §12.

## Android alpha35 — reação a dano para Tidecrest e Auricrystal

- Incluídos quatro quadros próprios de reação/recuperação por forma evoluída, com poses que variam apoio, inclinação, cabeça/chifre e cauda de acordo com a anatomia. A apresentação seleciona as tiras em runtime; física, hitboxes e determinismo continuam intactos.
- Arte validada e renderizada em viewport Android landscape 640×360 por quadro. A captura de contato tem 1280×720 e foi revisada em escala de telefone. Sem recorte visível; rótulos HUD ainda pequenos e precisam de nova auditoria em tela real. Evidências: `.agent/evidence/android-evolved-hit-reaction-tidecrest-auricrystal-alpha35.md` e capturas PNG associadas.
- Smokes focados, validadores e exportação Android Actions passaram; release `v0.1.0-alpha.35` publicada. A auditoria global de `PROJECT_SPEC.md` §12 segue em progresso, incluindo outras espécies/estados/modos, texturas procedurais ricas e teste em aparelho físico.

## Android alpha36 — derrubada/recuperação evoluída

- Tidecrest/Auricrystal receberam quatro poses próprias de knockdown/recovery; o mapeamento está ligado aos estados existentes e não altera hitboxes ou determinismo. Captura e smoke conferiram quatro seleções e retorno à ilustração evoluída.
- Godot import, `arena_attack_visual_smoke`, validação de assets (95 strips/94 no runtime), conteúdo e Actions Android passaram. Release de teste `v0.1.0-alpha.36` publicada, APK conferida por SHA-256/ZIP.
- Capturas de jogo landscape em escala 640×360 revisadas. Poses legíveis e sem corte; o texto de energia cruza as poses no chão e os rótulos ainda são pequenos, deixando uma lacuna visual/UI. Evidência `.agent/evidence/android-evolved-knockdown-recovery-tidecrest-auricrystal-alpha36.md`.
- A auditoria da §12 permanece aberta para resultados próprios destas duas formas, demais espécies/estados/modos e texturas procedurais. Teste em aparelho físico ainda pendente.


## Android alpha37 — resultados e revisão mobile

- Frames de resultado específicos para Tidecrest/Auricrystal evoluídos foram integrados. As quatro formas evoluídas foram revistas em capturas runtime landscape 640×360 nos ciclos de queda/recuperação e resultados. A HUD inferior fica oculta nas poses baixas/derrota e reaparece no estado ativo; smoke também verificou o estado de derrota fixo e hashes de simulação inalterados.
- `validate_assets.py` passou (97 tiras, 96 integradas), assim como `validate_content.py`, os smokes Android e o workflow Actions. `v0.1.0-alpha.37` está publicada; APK arm64, SHA-256 e ZIP foram conferidos localmente.
- A escala simulada registra melhora no cruzamento do HUD, mas menus e rótulos ainda são pequenos. Sem aparelho físico, a legibilidade tátil não está atestada. A auditoria `PROJECT_SPEC.md` §12 segue aberta para toda a matriz de espécies/estados e a qualidade das texturas procedurais.

## Android alpha38 — quadros aéreos/aterrissagem evoluídos

- Integradas tiras específicas de quatro quadros para voo e aterrissagem de Tidecrest/Auricrystal evoluídos, com articulação, inclinação e patas/cauda variadas. O estado visual não altera hitboxes, gameplay determinístico ou desempenho da simulação.
- Godot 4.7.2 clean import, `arena_attack_visual_smoke`, `validate_assets.py` (101 strips/100 runtime) e `validate_content.py` passaram. Capturas runtime landscape em 640×360 revisadas; documentação e imagens em `.agent/evidence/android-evolved-airborne-landing-tidecrest-auricrystal-alpha38.md`.
- A entrega expande apenas dois tipos de animação para as duas formas evoluídas. A matriz restante de espécies/estados/modos, texturas procedurais, navegação em handset e qualidade Android continua sob auditoria de `PROJECT_SPEC.md`.

### Release Android alpha38

O GitHub Actions `47674439738` importou e validou o projeto, passou pelos smokes Android e publicou `v0.1.0-alpha.38` (jobs `146160844872` e `146161634191`). APK arm64 debug 135.855.542 bytes, SHA-256 `32a043ba0f7954990ab1586d0a089fa5789c731a050ef81880cf94733882d5a9`, checksum e ZIP conferidos localmente. Registro: `.agent/evidence/android-release-v0.1.0-alpha.38.md`. Escopo visual e testes em aparelho seguem abertos.

## Android alpha41 — transição da forma evoluída

A alternância de evolução agora mostra a arte da forma de origem, quatro quadros anatômicos por espécie e a sequência inversa ao reverter. O adaptador visual é apresentação apenas; o smoke confirma hash de simulação estável. Fontes, folhas e capturas OpenGL 640×360 estão registradas em `.agent/evidence/android-evolution-transitions-alpha41.md`. Bramblefort ainda tem fases intermediárias sutis e as escalas de Tidecrest/Auricrystal variam, então essa revisão não fecha a qualidade visual §12. APK Actions alpha41 publicada e verificada em `.agent/evidence/android-release-v0.1.0-alpha.41.md`.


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
## Android alpha45 candidate — Moss Badger swim strip

Moss Badger aquatic swim runtime now uses the provenance-recorded v3 four-frame strip. Asset validation and the focused Godot 4.6.1 frame-selection/simulation-isolation smoke pass. Phone-scale runtime capture was unavailable under the local dummy renderer. Actions Android export, landscape manifest assertion and pre-release publication remain the required release gate. See `.agent/evidence/android-moss-badger-swim-frames-alpha45.md`.

## Android alpha45 — animação aquática do Moss Badger

A tira v3 com quatro silhuetas anatômicas foi integrada e passou proveniência e smoke de seleção/isolamento da simulação. Release Android alpha45 publicada pelo Actions com manifesto landscape e APK validado. Captura runtime/handset permanecem abertos. Detalhes em `.agent/evidence/android-moss-badger-swim-frames-alpha45.md` e `.agent/evidence/android-release-v0.1.0-alpha.45.md`.

## Capturas runtime Android alpha45

Capturas gráficas dos quatro ciclos aquáticos revisadas a 800×360 por viewport, Godot 4.7.2/Mesa. O v3 do Moss Badger lê os quatro gestos das patas; o HUD e escala de criatura ainda têm lacunas de leitura em telefone. Essas capturas complementam, sem substituir, a validação de export Actions/Godot 4.6.1.

## Android phone HUD follow-up

The aquatic race HUD now expands to the landscape viewport, uses 15/13 px text and wraps long instructions. A focused smoke covers intro, race and result states at 800×360 and 720×320; local Godot 4.7.2 passed. Official Actions/Godot 4.6.1 and the next compiled APK manifest gate remain pending.

## Android alpha46 release

GitHub Actions validated and published alpha46 with the aquatic phone HUD change. The downloaded APK checksum and ZIP integrity passed, and the exported manifest explicitly forces landscape. Release details: `.agent/evidence/android-release-v0.1.0-alpha.46.md`. Physical Android validation and the full §12 animation/texture audit remain open.

## Android aquatic swimmer phone scale — alpha47 candidate

Aquatic swim sprites now render 30% larger. Four 800×360 runtime sheets were captured and reviewed using desktop Godot 4.7.2/Mesa; the official Actions build, smoke and landscape APK release remain pending. Evidence: `.agent/evidence/android-aquatic-phone-swimmer-scale-alpha47.md`.

## Android alpha47 — aquatic swimmer scale

The four aquatic swim sprite cycles render 30% larger and passed the Godot 4.6.1 Actions frame-selection/scale smoke. Four 800×360 Godot 4.7.2/Mesa runtime sheets were reviewed. Release alpha47 APK and compiled landscape manifest were verified. See `.agent/evidence/android-aquatic-phone-swimmer-scale-alpha47.md` and `.agent/evidence/android-release-v0.1.0-alpha.47.md`. The full §12 art audit remains open.


## Android alpha49 — clear low-pose HUD

The Android-landscape runtime sheets for alpha48 exposed the class/element loadout line crossing a losing fighter in low poses. `scripts/arena.gd` now hides the bottom-row label during knockdown/recovery and defeat; dense team layouts retain the label in the upper HUD row. `tests/arena_attack_visual_smoke.gd` checks normal, low-pose, loss, victory and dense-team visibility. Local smoke and both Actions validation/release runs passed. Release evidence is `.agent/evidence/android-release-v0.1.0-alpha.49.md`. The generated alpha48 sheets were reviewed in the isolated graphical desktop but not transferred into the repository; Bramblefort/Tidecrest/Auricrystal final-pose similarity remains open.


## 2026-12-06 — correção do preset Android e revisão de nocaute

A queixa de que versões recentes não iniciavam em paisagem motivou endurecer o preset Android, que não declarava orientação explicitamente. `export_presets.cfg` agora usa `screen/orientation=0` além da configuração `SCREEN_LANDSCAPE`; `android_mobile_screen_coverage_smoke.gd` exige ambas. O gate no workflow continua lendo o manifesto Android compilado com `aapt`. Nova revisão com quatro poses por evolução está integrada para Cindercrest, Bramblefort, Tidecrest e Auricrystal, com registros v2 e v1 marcados como substituídos no runtime. Validações locais: arena visual PASS; tela móvel PASS (800×360/720×320); validador de assets PASS (126 strips, 117 integradas). Capturas OpenGL/Mesa runtime foram revisadas em 640×360; Actions 47709719948/47710014544 passaram os smokes, a inspeção do manifesto compilado e a publicação; APK baixado, SHA e ZIP verificados. PNGs da captura estavam no clone desktop temporário e não foram mantidos. Evidências `.agent/evidence/android-landscape-preset-alpha50.md` e `.agent/evidence/android-evolved-knockout-frames-alpha50.md`. Auditoria §12 e teste físico continuam abertos.


## Android alpha53 - low-profile evolved forms at phone scale

Exploration now renders evolved Tidecrest and Auricrystal at 1.3x visual scale to improve recognition in the 800x360 Android landscape viewport. The adjustment is sprite-only; simulation, hitboxes, progression, movement and landscape export settings are unchanged. Godot 4.7.2/Mesa captures of idle and run for both forms were visually reviewed; anatomy-specific poses remain distinct and do not overlap the HUD. Physical handset review and the full PROJECT_SPEC.md section 12 audit remain open.

Godot exploration smoke passed exact scale and idle/run frame assertions. Actions run 47721669012 passed the evidence commit; release run 47722035056 exported and published [v0.1.0-alpha.53](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.53). The compiled APK manifest gate confirmed landscape. Downloaded arm64 APK: 155,794,504 bytes; SHA-256 e376b5fae2b41ee65c52b3e8afa87f593e8fcf3ba2f1898216646d3ea65e302b. Published checksum matched and unzip integrity passed. Evidence: .agent/evidence/android-evolved-phone-scale-alpha53.md and checkpoint 0257.


## Android alpha54 — landscape export gate

The latest Android APK `v0.1.0-alpha.54` is verified as landscape. Both `project.godot` and the Android export preset select landscape, and GitHub Actions inspects the compiled APK manifest before publishing. Actions release `47723717880` passed export job `146317041262` and publish job `146318067846`. The downloaded APK matched SHA-256 `61525ff98224eaf1088f16814a881c92d7fa310d42fc665915ac90d3038c72ef` and passed ZIP integrity. An 800×360 runtime capture of the exploration HUD was reviewed; see `.agent/evidence/android-exploration-hud-alpha54.md`. Physical handset validation and the full §12 visual audit remain open.

## Android alpha55 — textured Mossball field

The Mossball football background now uses a detailed woodland pitch texture with grass, clover, leaves and a textured perimeter, replacing the flat field and repeated stripes. Tracked source art, deterministic processor, provenance hashes, runtime smoke and an exact 800×360 capture were added. Actions run 47726855250 passed validation; release run 47727223966 published [alpha55](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.55). The downloaded APK checksum and ZIP integrity passed, and the compiled manifest reports landscape. See `.agent/evidence/android-mossball-pitch-alpha55.md`. The full §12 roster audit and physical handset review remain open.

## Android alpha56 — Ember Fox swim animation

Replaced Ember Fox's visually repetitive aquatic cycle with four substantial poses: glide, reach/kick, power stroke and recovery. The runtime selects the source-tracked v2 strip; the existing smoke proves four unique frames and simulation isolation. A 2×2 OpenGL/Mesa runtime contact sheet was reviewed at 800×360 per frame. Actions validation run 47730775010 passed the Android smoke suite and compiled APK landscape gate; release run 47731114194 published [alpha56](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.56). Downloaded APK checksum and ZIP integrity passed. See `.agent/evidence/android-ember-fox-swim-frames-alpha56.md`; global §12 coverage and physical handset review remain open.

## Android alpha57 — Amber Beetle swim frames

Replaced the Amber Beetle aquatic cycle that read as two poses with a source-tracked four-phase six-leg paddle animation. The runtime selects v2; local Godot 4.6.1 smoke, deterministic processor, generated-asset validation and 800×360 runtime review passed. Actions validation `47733938088` passed, and release run `47734350462` published [v0.1.0-alpha.57](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.57). The 157,421,850-byte Android arm64 APK passed published SHA-256 `c1e4ac7b424989535f8b7fec3f325187312bebebb0c90382208f8be50c614ddd`, ZIP integrity, and the compiled manifest landscape gate. Evidence: `.agent/evidence/android-amber-beetle-swim-frames-alpha57.md`, checkpoint 0261. Full §12 audit and physical handset review remain open.

## Android alpha59 — reassert landscape after resume

After the report that recent versions still appeared in portrait, the existing startup orientation request was extended to Android resume notifications. The project, export preset and APK manifest remain explicitly landscape; the mobile smoke now checks startup and resume enforcement. Godot 4.6.1 small-screen coverage passed at 800×360/720×320, exploration animation smoke and asset provenance validation passed, and Actions validation `47739940407` succeeded. Actions release `47740330036` published [v0.1.0-alpha.59](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.59); compiled manifest gate confirmed landscape. Downloaded 157,421,850-byte arm64 APK SHA-256 `de0b42363b4f623cf56f0d5764d7b61c92cf2f0b3135712bfc41e0a152aa4ce0` matched the release checksum and ZIP integrity passed. Physical handset remains unverified; the full §12 audit remains open. See `.agent/evidence/android-landscape-resume-alpha59.md` and checkpoint 0263.

## Android alpha60 — animate the Moss Badger merchant

The grove merchant now uses four authored species-specific running frames while wandering and four idle frames during shop interaction. It pauses while the player shops, then resumes deterministic movement. Increasing its sprite scale from 0.14 to 0.20 improves phone-scale readability without changing hitboxes or simulation. Exploration smoke checks both cycles and every selected frame; both 800×360 runtime contact sheets were reviewed. Godot 4.6.1 smoke and asset provenance validation passed. Actions validation `47742535732` passed; release `47742893975` exported and published [v0.1.0-alpha.60](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.60), with compiled manifest landscape gate. Downloaded APK SHA-256 `71ca27929ca63c9b872c084b734b309336dea1a5f0fba6734272f0fb23ae5620` and ZIP integrity passed. See `.agent/evidence/android-exploration-npc-animation-alpha60.md`, contact sheets and checkpoint 0264. Continue the global §12 audit; handset review remains open.


## Android alpha61 — paisagem reforçada e nado do River Otter

- `SCREEN_SENSOR_LANDSCAPE` mantém a orientação horizontal e o Godot 4.6.1 o exporta para o manifesto Android como `userLandscape` (`0xb`). A Actions confere o valor compilado e a configuração é reaplicada após início, retorno e foco.
- River Otter usa o ciclo de nado v2 para ambos os nadadores. O smoke confirma quatro imagens e mudança de silhueta entre quadros; o contato runtime foi revisado a 800×360.
- Actions validação `47746496101` passou; release `v0.1.0-alpha.61` foi publicado em `47746945541`. APK validado por checksum e ZIP. Evidência `.agent/evidence/android-landscape-river-otter-swim-alpha61.md`; checkpoint 0265.

## Android alpha62 — orientar sempre em paisagem

O alpha61 mudou o preset de `SCREEN_LANDSCAPE` (`0`) para `SCREEN_SENSOR_LANDSCAPE` (`4`), que o exportador 4.6.1 registra como `userLandscape`. O pedido respeita a preferência de rotação e pode não forçar a apresentação horizontal desejada. Projeto, preset e autoload agora usam `SCREEN_LANDSCAPE`; o gate do Actions exige `landscape` fixo no manifesto compilado. O smoke do telefone encontrou também sobreposição entre `ArenaRulesetOption` e `CompetitiveTrialButton`; a linha foi espaçada para manter alvos táteis separados. Smokes locais do menu pequeno (800×360), cobertura móvel (800×360/720×320), controles por toque e pausa/retorno passaram em Godot 4.7.2. Actions validação `47749531252` e release `47749879558` passaram; o job de exportação `146400027344` exigiu orientação `landscape` fixa no APK e o publish `146401031812` publicou [v0.1.0-alpha.62](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.62). APK baixado: 158.028.525 bytes, SHA-256 `910a072ea84c933fff053e682488b48f8791c5cb7db4532c574da254115c7ac7`; checksum e ZIP passaram. `build/` mantém somente APK, checksum e manifesto alpha62. Evidências `.agent/evidence/android-landscape-fixed-alpha62.md` e checkpoint 0266. Validação em aparelho Android, outros estados e auditoria global da §12 permanecem abertas.

## §12 Android — evidência dos nocautes evoluídos

Os quatro nocautes v2 de Cindercrest, Bramblefort, Tidecrest e Auricrystal foram capturados pelo runtime Godot 4.6.1/Mesa em paisagem Android, 800×360 por quadro. Actions `47751116150` passou no capturador, verificando a forma, a seleção de todos os quadros e hash de simulação inalterado, e disponibilizou os PNGs. As quatro folhas de contato foram revisadas com HUD e oponente presentes e retidas em `.agent/evidence/android-*-knockout-alpha62-800x360.png`; a proveniência foi atualizada. As poses permanecem anatômicas e distinguíveis em escala de telefone. Isso fecha a lacuna de retenção desses quatro ciclos, não a auditoria global da §12 ou teste em handset. `validate_assets.py` passou: 129 tiras, 120 integradas. Checkpoint 0267.

## §12 Android — corrida das quatro espécies base

A proveniência agora marca explicitamente as tiras de corrida base das quatro espécies como integradas e revisadas. Actions `47752200450` capturou cada ciclo em arena no Godot 4.6.1/Mesa a 800×360 por quadro e passou nos smokes de captura, Android e export de paisagem. Revisei as quatro folhas com HUD/rival: cada espécie preserva anatomia legível ao variar as fases do galope. PNGs em `.agent/evidence/android-run-cycle-*-800x360.png`; proveniência em `assets/art/animation-provenance.json`. `validate_assets.py` passou (129 tiras, 120 marcadas/runtime-integradas). O catálogo global de estados e modos §12 e teste físico Android continuam pendentes. Checkpoint 0268.
