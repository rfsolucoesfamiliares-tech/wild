# Android — ciclos de locomoção por espécie

## Entrega

Quatro ciclos de quatro quadros distintos agora são selecionados durante `MOVE` e `RUN` na arena: Ember Fox, Moss Badger, River Otter e Amber Beetle. A cadência é 0,12 s por quadro em `MOVE` e 0,085 s em `RUN`; a pose muda pelo frame da spritesheet, não só por deslocamento, rotação ou escala. Ao parar, o adaptador restaura o idle original da espécie. As hitboxes e a simulação não foram alteradas.

Cada asset mede 2172×724 RGBA, dividido em quatro células 543×724 transparentes. Foram preservadas as anatomias: fox quadrúpede com cauda flamejante; badger baixo com quatro patas e manta foliar; lontra quadrúpede de pés palmados e cauda com nadadeira; besouro baixo com seis pernas, casco facetado e chifre. Proveniência, referências e SHA-256 constam em `assets/art/animation-provenance.json`.

## Revisão visual e runtime

- Contato dos quatro assets à escala reduzida: `.agent/evidence/android-run-strip-roster-contact.png`.
- Capturas runtime da arena a 800×360, quatro poses por espécie: `android-run-cycle-ember_fox-800x360.png`, `android-run-cycle-moss_badger-800x360.png`, `android-run-cycle-river_otter-800x360.png` e `android-run-cycle-amber_beetle-800x360.png`.
- Captura desktop OpenGL do viewport 800×360. Não é uma execução em aparelho Android.
- Smoke de animação: `.agent/logs/android-run-sprite-roster-smoke.log` PASS. Confirma 4 frames distintos em cada espécie e em MOVE/RUN, transparência, restauração de idle e hash de combate imutável.
- Smoke da arena: `.agent/logs/android-run-sprite-arena-smoke.log` PASS, incluindo combate, saltos, hitboxes e rematch.

A fonte dos quatro strips soma 5.331.883 bytes compactados; a representação RGBA sem compressão totaliza 25.160.448 bytes (limite de memória de pixels antes de considerar a compressão Android). O delta de APK e o estado do import Android serão registrados depois do Actions/release alpha6.

## Cobertura visual ainda em aberto

| Estados da seção 12 | Situação observada para as quatro espécies |
| --- | --- |
| Idle, locomoção básica, ataque básico, ataque especial, reação de dano | Há strips de 4 quadros; a locomoção foi ampliada nesta unidade. MOVE e RUN compartilham o ciclo com cadências diferentes. |
| Pesado, salto, queda, aterrissagem, defesa e esquiva | Perfis de pose/transformação ou strips reaproveitados; faltam sequências próprias de quadros para cada fase. |
| Atordoamento, derrubada, recuperação e nocaute | Sem cobertura própria completa por espécie. |
| Vitória, derrota, canalização, transformação, evolução, interação e descanso | Sem cobertura própria completa por espécie/estado. |
| Natação/voo e locomoção fora da arena | Sem ciclos específicos completos; a sequência atual é aplicada somente na arena. Exploração e minigames ainda precisam de auditoria/integracão. |
| Famílias/arquetipos além das quatro espécies jogáveis desta fatia | Cobertura não feita; permanecem os requisitos integrais de 12 famílias e 120 arquétipos do spec. |

As spritesheets detalhadas substituem o movimento posicional sem novos quadros na arena para as quatro espécies, avançando a prioridade de textura/arte por etapa. Outros elementos procedurais e texturas do jogo ainda exigem auditoria. A validação em aparelho Android continua pendente.

## Distribuição

GitHub Actions build/push e novo pre-release `v0.1.0-alpha.6` pendentes. Após a publicação, registrar checksum, tamanho APK, delta de tamanho e validação do pacote nesta evidência.
