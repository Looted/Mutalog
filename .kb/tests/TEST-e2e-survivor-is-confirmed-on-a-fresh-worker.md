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
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-25178d91c531d3127a1852b5
    test_id: TEST-e2e-survivor-is-confirmed-on-a-fresh-worker
    scope: end_to_end
    outcome: passed
    code_snapshot: b181f25f7491fffa2ecf01be2851c46f0a872d49fb7c0910f5a67ecbe04ff844
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T13:33:48.640Z'
    finished_at: '2026-12-25T13:34:35.785Z'
    artifact_digest: 3de50ecebab77393d69ce7d8e5356708cf8ab0ec324ff9f3ad72962176956685
    contract_hash: c9ff91ad73b3a5eb8cb21f262fc76e49bdd679f8e65c677bd19c16c7e7fec1c2
    binding_hash: 7f2377e80236b0e23694d88ecbeab730dc18fca1f3132a4426275541d8129b5d
    fingerprint: 88c6bb254c68bacb3d15b7cc5ac840989704242a14962a07afa8fe3b5938ec36
    fingerprint_components:
      contract: c9ff91ad73b3a5eb8cb21f262fc76e49bdd679f8e65c677bd19c16c7e7fec1c2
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
      - symbol_id: SYM-test-e2e-survivor-is-confirmed-on-a-fresh-worker
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
Runs `bin/mutalog run` with one worker on a project where a mutant of tidy/0 leaves a global variable set that makes check/1's test pass, and checks that every mutant of check/1 is still Killed.
