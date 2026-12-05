# Evidência — build Linux pela GitHub Actions

- Commit do código: `b3dff5e2b9ced7dda1b08105aa6b2162e740ab1e`.
- Run: https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47566889699
- Resultado: SUCCESS. Godot 4.6.1 exportou o preset Linux/X11 x86_64; `make smoke-linux-debug` executou o runtime empacotado headless e com Xvfb/OpenGL; checksum e manifesto foram criados; o artefato foi anexado.
- Nome: `anima-wilds-linux-debug-b3dff5e2b9ced7dda1b08105aa6b2162e740ab1e`.
- Executável: 101.580.544 bytes; SHA-256 `2b4aa136374432784b762bd2036146d7ae2279eef295e5743af3004197e1d90a`.
- Verificação local do download: `sha256sum -c SHA256SUMS` → `anima-wilds-linux-debug.x86_64: OK`.
- O pacote é uma build de depuração para testes; não é uma release pública nem conclui Anima Wilds 1.0.
