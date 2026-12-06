# Checkpoint 0245 — voo e aterrissagem evoluídos

- Tidecrest e Auricrystal evoluídos receberam quatro quadros de voo e quatro de aterrissagem com articulação e silhuetas específicas. As quatro formas evoluídas têm agora seleção própria nesses estados.
- `arena_attack_visual_smoke.gd`: PASS; verifica quadros aéreos/landing distintos, seleções dos estados, strips transparentes 543×724 e os hashes de simulação inalterados.
- `tools/validate_assets.py`: PASS; 101 strips, 100 integradas em runtime. `tools/validate_content.py`: PASS.
- Importação limpa do Godot 4.7.2: PASS. Captura OpenGL em paisagem 640×360: PASS para as quatro formas; revisão registrada em `.agent/evidence/android-evolved-airborne-landing-tidecrest-auricrystal-alpha38.md` e oito imagens associadas.
- Source sheets, strips e provenance ficam em `assets/art/`; folhas-fonte PNG não são necessárias em runtime Android. Arte preserva gameplay, colisões e determinismo.
- Próximo: Actions deve compilar/publicar `v0.1.0-alpha.38`; conferir APK e limpar caches. O gate completo de arte permanece aberto: outras espécies/estados/modos, texturas procedurais ricas, legibilidade completa e teste em aparelho físico ainda precisam de cobertura.
