# Local duel competitive mode isolation v1

- Status: focused ruleset smoke and full project suite passed.
- Direct calls to both tournament entrypoints and both competitive trial entrypoints are rejected while the local P1/P2 Exhibition duel is active.
- The smoke confirms no tournament or competitive match starts and the competitive loadout popup stays closed; it does not create a tournament record.
- Validation: `arena_ruleset_smoke` passed; full `make test` passed with Go SDK `/workspace/.local/toolchains/go/bin/go`, caches redirected to `/tmp`, and the complete logs in `.agent/logs/casual-local-duel-transition-v2.log` and `.agent/logs/make-test-local-duel-modes-v1.log`.
- Existing local duel protections against Casual/Free direct starts and selections remain covered. This is a local transition regression check, not a global mode balance claim.
