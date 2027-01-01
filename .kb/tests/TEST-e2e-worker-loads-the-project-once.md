---
title: e2e:worker_loads_the_project_once
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-worker-loads-the-project-once
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2027-01-01T09:58:19.234Z'
id: TEST-e2e-worker-loads-the-project-once
type: test
---
End-to-end test `e2e:worker_loads_the_project_once` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given a test file that logs each time it is loaded, one worker and at least three mutants, when the user runs mutalog run, then the log shows two loads: one for the dry run and one for the worker.

Run it alone with `swipl test/run.pl e2e:worker_loads_the_project_once`.
