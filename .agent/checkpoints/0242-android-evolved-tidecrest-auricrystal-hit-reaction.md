# Checkpoint 0242 — reações a dano das formas evoluídas

- Data: 2026-12-06.
- Tidecrest e Auricrystal ganharam tiras de hit reaction com quatro quadros próprios, com alterações visíveis de postura e anatomia; a escolha do quadro continua sendo apenas visual.
- Atualizados o mapeamento de animações, processamento/proveniência da arte e o smoke de combate. O smoke confirmou quatro quadros distintos, seleção em runtime e hash da simulação inalterado. Importação Godot, `validate_assets.py` (93 strips/92 integradas), `validate_content.py` e o workflow completo de Android passaram.
- Capturas OpenGL revisadas em viewport landscape 640×360 por quadro: `.agent/evidence/android-tidecrest-hit-reaction-640x360.png` e `.agent/evidence/android-auricrystal-hit-reaction-640x360.png`. Posturas: recuo/bracing para Tidecrest; apoio das seis patas, inclinação da carapaça e chifre para Auricrystal. Não há corte visível. A captura também registra os rótulos de interface pequenos; a legibilidade em telefone continua aberta.
- Release `v0.1.0-alpha.35` compilada e publicada por Actions. O pacote de teste arm64 foi verificado por SHA-256 e ZIP. Detalhes em `.agent/evidence/android-release-v0.1.0-alpha.35.md`.
- O goal segue ativo: completar a auditoria visual da §12 de `PROJECT_SPEC.md`, com quadros realmente variados e texturas específicas para todos os estados, espécies, formas e modos; testar em aparelho Android físico e revisar a legibilidade dos menus em telas pequenas.
