# Android idle animation frames — alpha12

The alpha11 contact sheet showed four separate idle source frames per species, but runtime kept every fighter on frame 0 while idle. That made the authored sheets look static in gameplay. The presentation adapter now cycles each species' idle strip using its existing animation clock, only while idle; action strips and match outcomes retain priority. It does not advance or modify combat simulation state.

Replaced the four base-roster idle strips with generated, transparent four-pose loops containing visibly distinct anatomy-specific breathing and secondary movement: fox tail flame, badger mantle, otter crest/tail, and beetle shell/forelegs. Frames are baseline aligned and remain inside the existing 4×543×724 format. The source PNGs replace the old strips at the same paths; asset size increased by about 0.2 MiB total rather than adding separate runtime assets.

- `.agent/evidence/android-animation-review-alpha12.png` is the 44-strip species/state contact sheet.
- `android-{ember_fox,moss_badger,river_otter,amber_beetle}-idle-frames-800x360.png` are live game captures of all four runtime idle poses at Android landscape scale.
- `tests/arena_attack_visual_smoke.gd` checks four distinct idle frame images, alpha, frame selection, and deterministic simulation hash isolation.
- `tools/validate_assets.py` passes across all 44 runtime animation strips and their provenance hashes.
- Live captures were reviewed: `.agent/evidence/android-{ember_fox,moss_badger,river_otter,amber_beetle}-idle-frames-800x360.png`. Each 1600×720 sheet contains four actual 800×360 game frames and confirms distinct idle frames are drawn during presentation with no simulation hash change.
- `PROJECT_SPEC.md` §12 and its “Critérios verificáveis de quadros de animação” already explicitly require substantial anatomy-specific frame variation per species and state, phone-scale game captures, recorded gaps, and improved procedural textures. The Android addendum in §16 already gives landscape, compact menus, touch controls, and Actions releases operational priority. This slice satisfies none of the broader visual gates by itself.

Remaining: separate the combined jump/fall/landing coverage into more specific frames, complete other PROJECT_SPEC states across each species, audit broader families and procedural environment textures, and validate on physical Android hardware.
