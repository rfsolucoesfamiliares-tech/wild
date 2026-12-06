# Defesa evoluída — Tidecrest e Auricrystal

Implementação: commit `da73178cf24b49cc16e54d54061fb91431db7f90`, release Android `v0.1.0-alpha.34`.

- Tidecrest: quatro poses próprias da lontra, com cauda enrolada, patas apoiadas, véu/escudo crescente e água se desfazendo em gotas.
- Auricrystal: quatro poses de besouro, com seis patas ancoradas, chifre direcionado, casco aberto e barreira facetada que se desfaz em estilhaços dourados.
- Smoke `arena_attack_visual_smoke.gd`: quatro hashes por strip são distintos; os quatro tempos selecionam os quatro frames; seleção mantém o hash da simulação.
- `validate_assets.py`: PASS, 91 strips / 90 integradas. `validate_content.py`: PASS. GitHub Actions: export e publicação PASS.
- Capturas do viewport Android landscape 640×360: [Tidecrest](android-tidecrest-guard-640x360.png) e [Auricrystal](android-auricrystal-guard-640x360.png). Cada folha 1280×720 mostra quatro estados 640×360.
- Revisão visual: Tidecrest apresenta fechamento do escudo, cobertura completa, defesa sustentada e dispersão em gotas; Auricrystal mostra postura baixa, placas do casco erguidas, barreira facetada e estilhaçamento. À escala de captura, as silhuetas são distinguíveis e as partículas mantêm contraste; a HUD permanece legível no viewport.
- Evidência complementar do elenco atualizado: [Cindercrest](android-cindercrest-guard-640x360.png), [Bramblefort](android-bramblefort-guard-640x360.png) e reações a dano de [Cindercrest](android-cindercrest-hit-reaction-640x360.png) e [Bramblefort](android-bramblefort-hit-reaction-640x360.png).
- Lacunas registradas: a arte de guarda ainda tem estilo de ilustração com efeitos e variações de placas/cauda, não anatomia redesenhada em cada pixel; conferir variação ao longo da animação em aparelho Android físico. Outras espécies, estados e texturas procedurais ainda requerem auditoria §12.
- Limitação conhecida: sem teste em aparelho Android físico; §12 continua aberta para outras espécies, estados e texturas.
