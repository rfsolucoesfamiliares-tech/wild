# Checkpoint 0205 — Android knockout and match outcomes

- Audited the goal against PROJECT_SPEC.md §12: terminal states were listed but per-species drawn-frame requirements did not explicitly forbid using transforms of one sprite. Added verifiable per-species frame and Android-scale evidence criteria and clarified the Android priority addendum.
- Added four species-specific four-frame knockout strips and four victory/defeat strips; integrated them in the presentation-only adapter.
- Focused runtime smoke passed: frame distinction, alpha, winner/loser presentation, KO-to-defeat transition, restore-on-rematch, deterministic-state hash unchanged.
- Assets/contact sheet validators pass; contact sheet contains 44 species/state strips.
- Four live runtime 2×2 captures at 800×360 reviewed. Arena mode labels overlap/compress at phone scale; record as an open UI issue. Broader species/archetype coverage, additional §12 states, procedural texture audit and physical-device testing remain open.
- Android workflow/release v0.1.0-alpha.10 is still pending.
