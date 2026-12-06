# Android alpha23 — evolução no ciclo de corrida

## Lacuna auditada

A seção 12 de `PROJECT_SPEC.md` exige quadros de animação específicos da anatomia. As evoluções Cindercrest e Bramblefort tinham apenas um PNG estático, enquanto o adaptador de arena selecionava os strips da espécie-base durante movimento. Isso fazia a forma evoluída perder sua identidade visual ao correr.

## Alteração

- Criados quatro quadros desenhados para Cindercrest e quatro para Bramblefort, a partir das respectivas imagens evoluídas existentes.
- Cada tira contém quatro poses de corrida em RGBA, alinhadas a uma linha de base comum e processadas deterministicamente por `tools/process_evolved_run_art.py`.
- O adaptador seleciona os strips evoluídos em `MOVE` e `RUN` para o jogador e restaura a ilustração evoluída estática ao parar. Rival e formas sem arte evoluída não recebem esses strips.
- Seleção de quadro permanece apresentação apenas; hashes de estado de combate permanecem iguais.

## Verificações concluídas

- `tests/arena_attack_visual_smoke.gd`: PASS. Verifica os oito quadros evoluídos, seleção nos estados MOVE/RUN, restauração da forma evoluída e hashes de simulação preservados.
- `tools/validate_assets.py`: PASS. 63 tiras de criaturas reconhecidas, 62 integradas em runtime; hashes, alpha e quatro quadros distintos conferidos.
- Revisão visual direta das duas tiras normalizadas confirma silhuetas específicas e poses variáveis: `assets/art/animation_sources/cindercrest-run-strip-v1.png` e `assets/art/animation_sources/bramblefort-run-strip-v1.png`.

## Limite da revisão Android

A captura runtime em 640×360 não foi obtida neste executor. O headless Godot usa o backend `dummy`, sem textura de viewport; a sessão gráfica compartilhada apontou para outro checkout e, ao receber os arquivos, retornou `BadShmSeg` repetidamente. Assim, ainda não há captura de runtime em escala de celular para confirmar recorte e leitura final dessas evoluções. O script de captura foi preparado em `tools/capture_android_evolved_run_cycles.gd` para a próxima sessão gráfica disponível.

## Lacunas globais abertas

Esta fatia cobre somente corrida de Cindercrest e Bramblefort. Ações de combate dessas formas, Tidecrest e Auricrystal sem ilustração evoluída, e os outros estados/espécies/modos de `PROJECT_SPEC.md` continuam sem cobertura suficiente. A captura em telefone físico, a revisão mobile dessas poses e o gate artístico global permanecem abertos. Não considerar a introdução prova da qualidade das demais telas.
