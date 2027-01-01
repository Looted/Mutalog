---
title: e2e:operator_compare
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-operator-compare
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2026-10-29T17:50:52.932Z'
id: TEST-e2e-operator-compare
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-59cdf1af9c380a14c94fd34b
    test_id: TEST-e2e-operator-compare
    scope: end_to_end
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: e4803dcdd977b983a9fe554902c8a3ece2746f34aad091bd26ba04a33c6c01b2
    binding_hash: d39bf35628412e5b7395f9312b7b865af7e84b0b263831df18baac5693fd06d9
    fingerprint: 82affb9f67f2041b3d1139c786645352afd72f3a3f67f8fa20b8823219908f54
    fingerprint_components:
      contract: e4803dcdd977b983a9fe554902c8a3ece2746f34aad091bd26ba04a33c6c01b2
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
      - symbol_id: SYM-test-e2e-operator-compare
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
End-to-end test `e2e:operator_compare` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given the sample fixture, when the user lists compare mutants, then X < 10 becomes X =< 10 and X >= 10, and X >= 10 becomes X > 10 and X < 10.

Run it alone with `swipl test/run.pl e2e:operator_compare`.
