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
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-61ae2af05412507ae8b5d7bf
    test_id: TEST-e2e-stops-at-the-first-failing-test
    scope: end_to_end
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: 53f1f91a5814f6b91d134b0471c6572abefb3890c6c157f217eb35410b43f17e
    binding_hash: 6e92a31f5ea1572aaad190ecd8035dfcbcff58d1ca903957206054ff730b680b
    fingerprint: 4e5c25436429b19fb310c14794393ba15091c750c8a9ec4c715e21eb554c0efd
    fingerprint_components:
      contract: 53f1f91a5814f6b91d134b0471c6572abefb3890c6c157f217eb35410b43f17e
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
      - symbol_id: SYM-test-e2e-stops-at-the-first-failing-test
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
End-to-end test `e2e:stops_at_the_first_failing_test` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given a clause two tests cover and a mutant both tests fail, when the user runs that mutant, then only one of the two tests runs against it: each test appends to its own log, and the logs grow by one line in all.

Run it alone with `swipl test/run.pl e2e:stops_at_the_first_failing_test`.
