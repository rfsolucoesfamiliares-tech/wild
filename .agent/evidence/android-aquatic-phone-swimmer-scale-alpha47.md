# Android aquatic racer phone scale — alpha47 candidate

Date: 2026-12-06

## Gap

The reviewed alpha45 runtime contact sheets showed the four aquatic player creatures and river-otter rival occupying too little of the 800×360 viewport.

## Change

Increased visual scale of all four aquatic swim-strip sprites by 30%. The constant is applied only when a four-frame swim texture is active. Raceway lane positions, frame selection, distance simulation, collisions, oxygen, rewards and hitboxes are unchanged.

## Review

Captured the updated runtime at an exact 800×360 landscape viewport for each creature using desktop Godot 4.7.2 with OpenGL/Mesa. Reviewed the 2×2 sheets: Ember Fox, Moss Badger, River Otter and Amber Beetle are more prominent, retain distinct anatomical swim poses, remain separated from the rival and the expanded HUD, and stay within the scene. The 4.7.2 capture is visual review only; GitHub Actions/Godot 4.6.1 remains the authoritative compile/test path. No physical Android handset was tested.

- `.agent/evidence/android-aquatic-race-ember_fox-swim-frames-alpha47-800x360.png`
- `.agent/evidence/android-aquatic-race-moss_badger-swim-frames-alpha47-800x360.png`
- `.agent/evidence/android-aquatic-race-river_otter-swim-frames-alpha47-800x360.png`
- `.agent/evidence/android-aquatic-race-amber_beetle-swim-frames-alpha47-800x360.png`

Actions [47698961138](https://github.com/rfsolucoesfamiliares-tech/wild/actions/runs/47698961138) and release [v0.1.0-alpha.47](https://github.com/rfsolucoesfamiliares-tech/wild/releases/tag/v0.1.0-alpha.47) passed. The exported APK manifest forces landscape; the published APK checksum and ZIP were verified. See `.agent/evidence/android-release-v0.1.0-alpha.47.md`. This is one readability improvement in one minigame and does not complete the broad species/form/state/mode animation and texture criteria.
