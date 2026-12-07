# Checkpoint 0268 — corrida das espécies em escala de telefone

## Unidade
Revisar as quatro formas base no estado de corrida com capturas reais do runtime em 800×360 e reconciliar metadados de integração.

## Evidência e validação
- Actions `47752200450`, job `146407388357`: captura Godot 4.6.1/Mesa/Xvfb, four species run smoke, Android/mobile suite, proveniência, export APK e gate de manifesto fixo `landscape` aprovados.
- Quatro folhas de contato (quatro quadros de 800×360 por espécie) foram revisadas com HUD/rival presentes e guardadas em `.agent/evidence/android-run-cycle-*-800x360.png`.
- As entradas Amber Beetle, Moss Badger e River Otter têm agora `runtime_integrated:true` e evidência runtime; Ember Fox foi revisada novamente. `validate_assets.py` passou (129 tiras; 120 runtime-integrated pelo campo efetivo/legado).

## Pendente
Espécies/formas nos demais estados e modos da §12; teste em Android físico.
