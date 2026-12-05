# Casual/Free alternative mode starter guards v1

- Status: focused ruleset smoke and complete `make test` passed.
- Mode setters now reject direct calls while Casual or Free is active: team size, FFA, survival, solo/co-op boss, free training, and AI-only.
- The smoke calls each setter in both rulesets and confirms the mode flags, team size and simulation state hash remain unchanged.
- Logs: `.agent/logs/casual-mode-starter-guard-v1.log` and `.agent/logs/make-test-casual-mode-starters-v1.log`.
- This closes direct local mode transition paths covered by this matrix; the full Casual/Free acceptance, global balance and remaining section 14 requirements stay open.
