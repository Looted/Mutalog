---
title: e2e:release_on_push_to_master_with_an_untagged_version
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-release-on-push-to-master-with-an-untagged-version
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2026-10-30T23:26:17.701Z'
id: TEST-e2e-release-on-push-to-master-with-an-untagged-version
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-0bb2cdd76e69a4d12c957ccb
    test_id: TEST-e2e-release-on-push-to-master-with-an-untagged-version
    scope: end_to_end
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: 7b84a727b98290766e5c48e05795d070398fb6605d06bcd35dbbc3f7392d306a
    binding_hash: 9e34ef197296910dda8b8912e380c1d1a3faf25123fa755a225714f24f2d05f3
    fingerprint: 2234133104026001572c9f283d5bb37832ac956da3950fa9630d6d67088aec12
    fingerprint_components:
      contract: 7b84a727b98290766e5c48e05795d070398fb6605d06bcd35dbbc3f7392d306a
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
      - symbol_id: SYM-test-e2e-release-on-push-to-master-with-an-untagged-version
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
Runs `scripts/release-decide.sh` in a release checkout with a local bare origin, as the Release workflow's check job does: a push to master with an untagged version outputs release=true, a push to another branch fails, and a push to master once the tag exists outputs release=false.

## Context

Proves the decision half of REQ-release-on-merge-to-master; publishing itself needs GitHub and the pack server and runs only in the Release workflow.