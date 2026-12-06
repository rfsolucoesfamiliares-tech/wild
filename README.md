# Anima Wilds

RPG original de criaturas animais, exclusivamente 2D. O escopo obrigatório está em [`PROJECT_SPEC.md`](PROJECT_SPEC.md).

## Estado atual

A cena inicial agora é um menu 2D em pixel art, com acesso funcional à exploração de Mosslight, arena rápida, corrida terrestre, hub com os doze minigames, coleção das quatro espécies do elenco e configurações de áudio. A coleção mostra progresso local por criatura e permite escolher a ativa. O jogo ainda é uma fatia inicial, não a versão 1.0; o Goal único Anima Wilds 1.0 está ativo e segue em desenvolvimento.

## Executar

Com Godot 4.6.1 instalado, execute `godot --path .` ou `make run`. A primeira execução importa os recursos.

No menu, escolha Explorar Mosslight, Quick Arena, Ground Race, Mini-games, Open Creature Collection ou Sound Settings. O hub lista os doze minigames implementados. A coleção exibe nível, XP, partidas, vitórias e caminho evolutivo; “Use This Creature” muda a seleção compartilhada da sessão. Na exploração, WASD/setas movem a criatura; Enter abre o portal da arena; T abre arena rápida; M inicia corrida terrestre; Escape retorna ao menu. Na arena, Espaço golpeia, Shift esquiva, E usa Element Burst, Q alterna criaturas, F/G ativam fusões de classe/elemento e V alterna uma evolução desbloqueada. XP e resultados ficam no perfil local `user://anima_wilds_profile.json`.

## Desenvolvimento e validação

Requisitos de ferramenta: Godot 4.6.1 e Python 3.12; Pillow 10.2.0 é usado somente nos scripts de arte.

- `make test` importa o projeto, executa smoke tests de menu, arena/exploração/transição, minigames e valida recursos, proveniência e conteúdo.
- `make regenerate-art` separa as criaturas do PNG-base preservado.
- `make regenerate-audio` reproduz os efeitos e ambiência com síntese local determinística.
- `make regenerate-content` reconstrói as 66 fusões de classe e as 66 elementais.
- `make regenerate-evolution-art` reconstrói os dois sprites evoluídos a partir das fontes preservadas.

Consulte [`AGENTS.md`](AGENTS.md), [`ROADMAP.md`](ROADMAP.md) e [`RESUME.md`](RESUME.md). Ainda não há release distribuível da versão 1.0.

Para gerar uma build local de depuração Linux/X11, execute `make export-linux-debug`; o arquivo sai em `build/anima-wilds-linux-debug.x86_64` (diretório ignorado pelo Git). `make smoke-linux-debug` exporta e abre o executável em modo headless por 120 frames. Essa build confirma compilação e inicialização do runtime, não é release nem distribuição final.

Por prioridade do proprietário, o trabalho e o workflow GitHub Actions estão focados exclusivamente em Android. Cada push valida menus landscape em telas pequenas e exporta `anima-wilds-android-debug.apk` para arm64; artefatos de teste expiram após 7 dias. A alpha inclui direcional virtual no canto inferior direito, seis botões de comando no esquerdo, multitouch e vibração breve em dispositivos compatíveis. As validações locais automatizadas passaram; a publicação Actions da próxima alpha está pendente. O pre-release `v0.1.0-alpha.1` está em [GitHub Releases](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.1). APKs de depuração usam chave efêmera, exigem instalação limpa quando a chave muda e não são pacotes de produção/Play Store. A versão distribuível 1.0 continua pendente.

Para preparar o [ambiente reutilizável do Codex Cloud](.codex/CLOUD_ENVIRONMENT.md) para `rfsolucoesfamiliares-tech/wild`, use `bash tools/setup_godot_4_6_1.sh` como Install script e copie a instrução de Start skill indicada no arquivo.

O menu principal oferece todas as rotas obrigatórias da seção 34; várias interfaces internas e critérios de outras seções ainda estão pendentes. Consulte `RESUME.md` para o estado global e a próxima unidade.
