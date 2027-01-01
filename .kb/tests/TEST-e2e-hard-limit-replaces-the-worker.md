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
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-fc529429cb7e8f9b1a3746b6
    test_id: TEST-e2e-hard-limit-replaces-the-worker
    scope: end_to_end
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: e6121a0016d3655260e9fd04ddd02bbe55c7c2bbdb19a17a7000e26a178370af
    binding_hash: 8e7c297d0604004769ed1e42cb0c53d9bb96dafadd7a2566e952d030e20a7fc9
    fingerprint: 0ca427d385bcfd30aa936f5c92ea8badc851fc482ddf33bac06da3734a6b6281
    fingerprint_components:
      contract: e6121a0016d3655260e9fd04ddd02bbe55c7c2bbdb19a17a7000e26a178370af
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
      - symbol_id: SYM-test-e2e-hard-limit-replaces-the-worker
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
End-to-end test `e2e:hard_limit_replaces_the_worker` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given two mutants whose code swallows the time limit and one worker, when the user runs mutalog run, then both are reported as timeouts: the second could only run because the controller replaced the worker it gave up on.

Run it alone with `swipl test/run.pl e2e:hard_limit_replaces_the_worker`.
