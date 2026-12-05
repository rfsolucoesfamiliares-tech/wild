# Checkpoint 0156 — salto defensivo de aliados locais

- Salto defensivo adicionado aos combatentes de apoio nos modos locais mistos 2v2–4v4. A regra detecta a iminência do ataque de P1 ou P2, usa física por espécie, contabiliza trajetória e cooldown no estado/hash e desenha sombra/altura. AI-only e Competitive Trial continuam isolados.
- `team_arena_smoke` e `make test` passaram; smoke cobriu entrada real 2v2, início do salto, hash, pico, aterrissagem e saída. Build local Linux/X11 exportada e executada por 120 frames headless e OpenGL/Xvfb; `make smoke-linux-debug` passou após fornecer Xvfb/Xauth em diretório temporário.
- Executável local: 101584800 bytes, SHA-256 `0b78790d0125957b5adeee6dff20604624bbc8a9d9e0fad2e424fd7b6c912c2c`. Detalhes e hashes de entradas em `.agent/evidence/local-support-ai-jump-v1.md`.
- Próxima etapa autorizada: enviar o próximo commit compilável para `rfsolucoesfamiliares-tech/wild` `main`, deixar o GitHub Actions construir e publicar o artefato com checksum/manifesto; corrigir falhas e repetir. Goal segue ativo/incompleto; não fechar a matriz de modos nem GATE-08.
