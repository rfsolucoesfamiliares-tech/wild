# Checkpoint 0198 — Android alpha6

- Publicado `v0.1.0-alpha.6` em https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.6.
- Código dos quatro ciclos MOVE/RUN em `4d26d10`; workflow separando smokes, com timeout de 120s por teste, em `62742fb`.
- Push Actions run 47604907678 passou todos os smokes Android em 1m07s. Build/release run 47605041678 passou import, export arm64, validação de pacote/assinatura e publicação.
- A primeira execução 47603714783 ficou na etapa de smokes agrupados por aproximadamente 15 min; foi cancelada depois da melhoria de observabilidade/timeout e retentada com sucesso. Nenhuma falha de teste foi extraída da execução cancelada.
- APK baixado: `build/anima-wilds-android-debug.apk`, 61.737.515 bytes; SHA-256 `e5bdd93459a0a2f72f8a59ab0808aefe7eed6071f9ad5b43a87bdb704b6f00ea`. Verificações SHA-256 e ZIP passaram; Actions validou assinatura/pacote.
- Delta sobre alpha5: +2.868.157 bytes. Os quatro ciclos de corrida comprimidos totalizam 5.331.883 bytes; pixels RGBA sem compressão estimados em 25.160.448 bytes.
- Tarefa concluída: cobertura base MOVE/RUN quadro a quadro nas quatro espécies jogáveis da arena. Próxima: `android.creature_animation_action_states_v1`. Estados secundários, outras telas, teste em dispositivo, texturas procedurais gerais e 12 famílias/120 arquétipos permanecem abertos. Goal Android-only continua ativo.
