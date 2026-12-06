# Checkpoint 0186 — correção da assinatura Android no Actions

- Primeira execução: Linux passou, Android falhou antes da exportação por assinatura incompleta.
- Diagnóstico do Godot 4.6.1: a variável correta é `GODOT_ANDROID_KEYSTORE_DEBUG_PASSWORD`; a workflow usava o nome `..._PASS`.
- Variável corrigida. Repetir no Actions e validar package ID, integridade ZIP, assinatura, checksum e APK antes de publicar.
- O benchmark v5 de combate continua em paralelo; nenhuma das 11 entradas congeladas foi alterada.
