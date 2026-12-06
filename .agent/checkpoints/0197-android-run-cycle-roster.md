# Checkpoint 0197 — ciclos de locomoção das quatro espécies

- Integrados strips de quatro frames para Ember Fox, Moss Badger, River Otter e Amber Beetle na arena Android landscape. `MOVE` e `RUN` percorrem os quatro quadros a cadências diferentes, restaurando idle ao parar.
- Os assets passam por validação de anatomia, alpha, dimensões, frames distintos e provenance com referências e SHA-256.
- Smokes locais Godot 4.6.1 de animação e arena passaram. Quatro contatos runtime a 800×360 foram capturados e revisados.
- Hash de simulação permanece igual na seleção dos frames; hitboxes não foram alteradas. Estimativa dos quatro strips: 5.331.883 bytes PNG e 25.160.448 bytes RGBA sem compressão.
- Próximo passo desta unidade: enviar commit ao Actions, construir/publicar APK `v0.1.0-alpha.6`, validar artefato e registrar custos. Esta unidade não conclui estados visuais da seção 12, outras telas, texturas gerais ou os 12 grupos/120 arquétipos.
