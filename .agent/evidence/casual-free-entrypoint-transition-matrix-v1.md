# Casual/Free entrypoint transition matrix v1

- Status: focused `arena_ruleset_smoke` and complete `make test` passed.
- For both Casual and Free, direct calls to tournament handler/starter and Competitive Trial handler/starter leave the mode and deterministic simulation hash unchanged.
- The checks also confirm no tournament is active, no tournament record path was selected, no Competitive Trial is active, and the borrowed-loadout popup remains hidden.
- Focused/full logs: `.agent/logs/casual-entrypoint-transition-matrix-v1.log` and `.agent/logs/make-test-casual-entrypoint-matrix-v1.log`.
- This verifies local entrypoint separation and does not establish overall balance or complete network-mode acceptance.
