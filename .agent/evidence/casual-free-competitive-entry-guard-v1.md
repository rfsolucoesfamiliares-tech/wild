# Casual/Free Competitive Trial entry guard v1

- Status: focused ruleset smoke and full project suite passed.
- `_start_competitive_trial()` now rejects direct calls unless Exhibition is active, including local Casual, Free and local P1/P2 states.
- `arena_ruleset_smoke` calls the starter during Casual and Free and confirms each mode, simulation state hash and inactive Trial state remain unchanged.
- Validation logs: `.agent/logs/casual-trial-entry-guard-v1.log` and `.agent/logs/make-test-casual-trial-entry-guard-v1.log`.
- This verifies local mode transition isolation only; balance and broader online/competitive acceptance remain separate.
