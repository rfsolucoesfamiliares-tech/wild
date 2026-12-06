# Checkpoint 0254 — Android alpha49 low-pose HUD

- Alpha48 runtime review found the arena class/element loadout line overlapping downed evolved players.
- Alpha49 hides that bottom-row line during knockdown, recovery and defeat, while keeping dense team HUD text in its upper row. The smoke covers normal, low-pose, loss, victory and dense-team states.
- Local `arena_attack_visual_smoke` and Actions `47706528431` passed; release workflow `47706866780` exported and published `v0.1.0-alpha.49`.
- APK SHA-256: `3e989488fb24313a559f29240a7f567bf47a792c29d53575b4cf30ea75eb67be`; checksum and ZIP passed; exported manifest confirms landscape.
- No screenshot of the alpha49 fix or physical handset test. The four alpha48 640×360 runtime sheets were generated and reviewed in the separate desktop filesystem; their visual findings are recorded in `.agent/evidence/android-evolved-knockout-frames-alpha48.md`, but the PNGs are not preserved in this repository.
- Continue the global Android §12 review: broaden per-species/state/mode coverage and strengthen the visually similar final knockout poses.
