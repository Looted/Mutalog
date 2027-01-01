---
title: e2e:hard_limit_replaces_the_worker
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-hard-limit-replaces-the-worker
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:14.934Z'
id: TEST-e2e-hard-limit-replaces-the-worker
type: test
---
End-to-end test `e2e:hard_limit_replaces_the_worker` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given two mutants whose code swallows the time limit and one worker, when the user runs mutalog run, then both are reported as timeouts: the second could only run because the controller replaced the worker it gave up on.

Run it alone with `swipl test/run.pl e2e:hard_limit_replaces_the_worker`.
