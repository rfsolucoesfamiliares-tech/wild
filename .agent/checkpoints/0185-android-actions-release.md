# Checkpoint 0185 — build Android via Actions

- Pedido do proprietário: exportar o APK Android no GitHub Actions e publicar como novo Release.
- Criados preset Godot Android arm64, instalador isolado do template Android 4.6.1 e job Actions com SDK/JDK, assinatura debug efêmera, validação `aapt`/`apksigner`, checksum e upload curto.
- Candidato de teste: `0.1.0-alpha.1` (`v0.1.0-alpha.1`), explicitamente pre-release; não é distribuição final 1.0 nem certificado Play Store.
- YAML e shell validados localmente. Build Actions, validação do APK e publicação do Release ainda pendentes.
- A coleta do benchmark de combate v5 continua em paralelo no manifesto; nenhum arquivo incluído em seus hashes foi alterado.
