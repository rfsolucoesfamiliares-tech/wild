# Checkpoint 0152 — migração para rfsolucoesfamiliares-tech/wild

- A conta GitHub nova autenticou por SSH através do alias local `github-rfsolucoesfamiliares`, usando a chave dedicada criada nesta sessão. Nenhuma chave privada foi copiada para o repositório.
- Novo destino: `git@github-rfsolucoesfamiliares:rfsolucoesfamiliares-tech/wild.git`. O repositório remoto estava vazio na verificação inicial; o histórico local de `main` será enviado integralmente.
- O roteiro do Codex Cloud aponta agora para `rfsolucoesfamiliares-tech/wild`. O ambiente deve ser criado/publicado pela UI da conta nova, com acesso dessa conta ao repositório.
- O workflow `.github/workflows/build-linux-debug.yml` permanece ativado para pushes em `main`, pull requests e execução manual. Seu primeiro run no novo repositório será registrado após o push.
- O Goal de Anima Wilds continua pausado; esta unidade migra apenas a integração GitHub/Cloud e não inicia gameplay.
