# Checkpoint 0241 — defesa evoluída Tidecrest/Auricrystal

- Adicionadas quatro poses de guarda desenhadas por forma: Tidecrest fecha um escudo de água com as patas e a cauda; Auricrystal ancora seis patas e ergue uma barreira cristalina com placas do casco.
- As strips entram em `EVOLVED_GUARD_STRIPS`; smoke cobre dimensões, quatro quadros diferentes, seleção de cada quadro e hash de simulação inalterado nas duas formas.
- `validate_assets.py` passou com 91 strips (90 runtime-integradas); `validate_content.py`, importação Godot e smoke de animações passaram localmente. O workflow Android também passou em todos os smokes de UI/touch/pausa/animação e no export.
- Release `v0.1.0-alpha.34` publicada pelo Actions `47660624433` (export `146117099641`, publish `146117758290`); APK arm64 127.333.190 bytes, SHA-256 `84ae3f0874686c761af799a25f099a3b8af59151dd03fc71fa69d6d3187bd94a`; checksum e ZIP conferidos, strips no pacote e source sheets fora do APK.
- Capturas landscape 640×360 revisadas e registradas em `.agent/evidence/android-tidecrest-guard-640x360.png` e `.agent/evidence/android-auricrystal-guard-640x360.png`; quatro silhuetas/efeitos visivelmente distintos por strip. Capturas atualizadas do elenco guard/hit também foram revisadas.
- Lacunas: ainda falta observar animação contínua e resposta tátil em aparelho; a auditoria de todas as espécies/estados e texturas procedurais da §12 segue aberta.
- Goal permanece ativo; a auditoria global da seção 12, demais estados por espécie e avaliação em aparelho físico ainda faltam.
