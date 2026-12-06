# Checkpoint 0187 — importação de texturas Android

- Run `47589258485`: Linux passou; Android keystore agora foi aceito, mas Godot recusou preset sem mensagem detalhada.
- Fonte Godot 4.6.1 confirmou que a falha vinha de `ResourceImporterTextureSettings::should_import_etc2_astc()` retornar falso; Android exige essa variante.
- Ativado `rendering/textures/vram_compression/import_etc2_astc=true` para importar ETC2/ASTC além das texturas S3TC desktop.
- Reexecutar Actions; verificar export, assinatura, package ID e APK antes de criar Release.
