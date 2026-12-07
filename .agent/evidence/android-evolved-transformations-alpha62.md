# Evoluções no runtime Android em escala de telefone — alpha62

- Actions `47758929562`, export job `146428600363`: Godot 4.6.1/Mesa/Xvfb, capturas, smokes Android/mobile, proveniência, exportação APK e gate do manifesto fixo `landscape` passaram.
- Quatro folhas de contato foram capturadas no runtime a 800×360 por quadro, cinco fases por forma, com HUD e rival. O capturador chama o mesmo adaptador visual da transformação diretamente para não iniciar áudio durante a captura; a navegação de ida e volta pelo fluxo real segue coberta por `arena_evolution_transition_smoke.gd`.
- Evidências: `android-evolution-transition-v2-{cindercrest,bramblefort,tidecrest,auricrystal}-alpha62-800x360.png`.
- Revisão visual: Cindercrest amplia juba e cauda flamejantes; Bramblefort desenvolve manto vegetal e placas, preservando postura baixa; Tidecrest adiciona crista/nadadeiras e mudanças na cauda segmentada; Auricrystal forma casco facetado e articulações cristalinas. As poses intermediárias são legíveis em escala de telefone; quadros-base e evoluídos mantêm identidade própria.
- `arena_evolution_transition_smoke.gd` verifica os quatro quadros desenhados, a transição e reversão, e que animação não altera o hash determinístico do combate. `python tools/validate_assets.py` passou.
- Proveniência histórica v1 aponta para a tira v2 correspondente; as quatro entradas v2 registram integração e revisão com capturas atualizadas.
- A auditoria global de estados/modos da §12 e validação em aparelho Android físico permanecem abertas.
