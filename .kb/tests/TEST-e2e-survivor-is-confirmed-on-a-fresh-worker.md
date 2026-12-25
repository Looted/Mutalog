---
title: e2e:survivor_is_confirmed_on_a_fresh_worker
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-survivor-is-confirmed-on-a-fresh-worker
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2026-12-25T13:33:32.584Z'
id: TEST-e2e-survivor-is-confirmed-on-a-fresh-worker
type: test
---
Runs `bin/mutalog run` with one worker on a project where a mutant of tidy/0 leaves a global variable set that makes check/1's test pass, and checks that every mutant of check/1 is still Killed.
