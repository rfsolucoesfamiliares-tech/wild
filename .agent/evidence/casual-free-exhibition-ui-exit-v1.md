# Casual/Free Exhibition UI exit v1

- Status: focused `arena_ruleset_smoke` and complete `make test` passed.
- The ruleset selector remains enabled after entering Casual or confirmed Free, so the player can select Exhibition and restore the canonical roster through the actual UI control.
- The smoke asserts the selector is enabled in both modes and exits to Exhibition without programmatically changing its disabled flag.
- Existing Free warning and one-use confirmation, local mode isolation, state hashes and profile progression checks remain covered by the same smoke.
- Logs: `.agent/logs/casual-free-exhibition-ui-exit-v1.log` and `.agent/logs/make-test-casual-free-exhibition-ui-exit-v1.log`.
- This is transition accessibility evidence; it does not claim global balance or complete section 14 acceptance.
