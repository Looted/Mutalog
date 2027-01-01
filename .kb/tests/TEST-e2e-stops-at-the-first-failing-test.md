---
title: e2e:stops_at_the_first_failing_test
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-stops-at-the-first-failing-test
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:44.575Z'
id: TEST-e2e-stops-at-the-first-failing-test
type: test
---
End-to-end test `e2e:stops_at_the_first_failing_test` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given a clause two tests cover and a mutant both tests fail, when the user runs that mutant, then only one of the two tests runs against it: each test appends to its own log, and the logs grow by one line in all.

Run it alone with `swipl test/run.pl e2e:stops_at_the_first_failing_test`.
