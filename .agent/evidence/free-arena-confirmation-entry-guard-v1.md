# Free Arena confirmation entry guard v1

- Status: focused `arena_ruleset_smoke` and complete `make test` passed.
- Free entry now requires a one-shot grant produced only by the confirmation dialog's pending confirmed event. Cancel clears the pending grant.
- The smoke verifies that a direct Free start while the warning is visible does not enter, a direct confirmation handler call without a pending dialog does not enter, and a confirmed dialog does enter. Repeated direct starts after entry are rejected.
- The pre-confirmation Casual hash is preserved and the existing warning still names unnormalized progression/equipment advantages.
- Logs: `.agent/logs/free-warning-confirmation-guard-v1.log` and `.agent/logs/make-test-free-warning-confirmation-v1.log`.
- This verifies warning/entry behavior; global balance and the remaining mode matrix stay open.
