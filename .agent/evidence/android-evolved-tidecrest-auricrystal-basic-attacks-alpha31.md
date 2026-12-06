# Android alpha31 — ataques básicos evoluídos Tidecrest/Auricrystal

## Animação e integração

Tidecrest recebeu uma varredura de cauda com preparação, flexão da coluna, golpe lateral com água e recuperação; Auricrystal recebeu uma estocada curta de chifre de cristal com apoio das seis pernas, impacto e retorno. Cada strip tem quatro quadros desenhados distintos, com anatomia específica. A arena escolhe essas tiras durante o ataque básico quando a forma evoluída está ativa. As texturas de evolução adicionadas no alpha30 são preservadas após a animação. Regras, hitboxes e hashes de simulação permaneceram inalterados.

Capturas OpenGL runtime landscape 640×360, em contato de quatro quadros: [Tidecrest](android-tidecrest-basic-attack-640x360.png) e [Auricrystal](android-auricrystal-basic-attack-640x360.png). Ambas as poses podem ser diferenciadas na arena em viewport pequena. Não houve teste em aparelho Android físico; arte em movimento do rival e HUD são contexto da captura.

## Verificação

- `arena_attack_visual_smoke.gd`: seleciona os quadros básicos certos para as duas formas, restaura a textura evoluída após o ataque e não altera o hash determinístico.
- `tools/validate_assets.py`: PASS — 85 strips, 84 runtime-integradas; frames e proveniência validados.
- `tools/validate_content.py`: PASS.
- Importação Godot e capturas runtime foram concluídas sem erro de integração.

## Escopo restante

Tidecrest/Auricrystal ainda precisam de arte evoluída para ataques pesados/especiais, guarda, dano, salto/queda/aterrissagem, recuperação, resultado e demais estados aplicáveis. A auditoria por espécie/forma/modo e texturas procedurais, incluindo validação em handset, continua aberta.
