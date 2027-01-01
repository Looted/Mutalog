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
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-4867215758d5ef7ff3ed6823
    test_id: TEST-e2e-worker-loads-the-project-once
    scope: end_to_end
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: 3292fb0795229b222c2e042b276476022ba6e19e18cd074442eebc36141af2e8
    binding_hash: 9862cc1de120fd63886055a203272e8f5f1ebe110509f3877bd925a5e2a3e28a
    fingerprint: 067b1012610e4bf003b4bc054d183528c09898b198a0366613e57929698581ec
    fingerprint_components:
      contract: 3292fb0795229b222c2e042b276476022ba6e19e18cd074442eebc36141af2e8
      integration: c737391e036529661d1133ede485cc0c7e0cd44f13a68e4ca3ca4ce96e583b98
      command: c9ec4783a29134c6c0d1c8e48e18a94e22343779b220e65da267bcaebe14f40b
      bindings: 4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945
      producer: 3f1ef45ea6f7a150dff44ba43ea098e729d8dcd4e35f67bb455191a7f38609be
    integration_id: unit
    producer:
      name: kibi-command-producer
    command_argv:
      - npx
      - kibi
      - proof
      - run-steps
    run_outcome: passed
    proof_results:
      - symbol_id: SYM-test-e2e-worker-loads-the-project-once
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
End-to-end test `e2e:worker_loads_the_project_once` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given a test file that logs each time it is loaded, one worker and at least three mutants, when the user runs mutalog run, then the log shows two loads: one for the dry run and one for the worker.

Run it alone with `swipl test/run.pl e2e:worker_loads_the_project_once`.
