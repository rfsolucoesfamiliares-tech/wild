# Checkpoint 0152 — migração para rfsolucoesfamiliares-tech/wild

- A conta GitHub nova autenticou por SSH através do alias local `github-rfsolucoesfamiliares`, usando a chave dedicada criada nesta sessão. Nenhuma chave privada foi copiada para o repositório.
- Novo destino: `git@github.com:rfsolucoesfamiliares-tech/wild.git`. O histórico local completo de `main` foi enviado e a branch agora acompanha `origin/main`.
- O roteiro do Codex Cloud aponta agora para `rfsolucoesfamiliares-tech/wild`. O ambiente deve ser criado/publicado pela UI da conta nova, com acesso dessa conta ao repositório.
- O workflow `.github/workflows/build-linux-debug.yml` permanece ativado para pushes em `main`, pull requests e execução manual. Run `47561856506` passou em todos os passos no repositório novo, incluindo upload do artefato: https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47561856506.
- O Goal de Anima Wilds continua pausado; esta unidade migra apenas a integração GitHub/Cloud e não inicia gameplay.
