---
title: e2e:config_file_is_optional_and_read
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-config-file-is-optional-and-read
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2026-10-29T17:51:05.910Z'
id: TEST-e2e-config-file-is-optional-and-read
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-385e711028bb28b076ca03cc
    test_id: TEST-e2e-config-file-is-optional-and-read
    scope: end_to_end
    outcome: passed
    code_snapshot: 23bcc253a2089877cd058749886a6e6f3c4556754edc6e2d369be531204238b3
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T02:36:30.432Z'
    finished_at: '2026-12-25T02:37:12.825Z'
    artifact_digest: bd9427648dbf36bed4fbce12055a2cdb034d4d55a8a84133092e081daaff1049
    contract_hash: fdafe6d2b2790e6e9765945897d6bde7a84a06802256eb6e75ddb18c84d6cb1f
    binding_hash: 59f867b30f4db02a2e36cd5b607bd6343bec71b95fcda99074dc19d604cb6d3a
    fingerprint: e1ccf77c488feebccfe66aea36aa153f79bb93d07d7ab5651bbb6ab8fcdfd0a5
    fingerprint_components:
      contract: fdafe6d2b2790e6e9765945897d6bde7a84a06802256eb6e75ddb18c84d6cb1f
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
      - symbol_id: SYM-test-e2e-config-file-is-optional-and-read
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
End-to-end test `e2e:config_file_is_optional_and_read` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given the example project without mutalog.config.pl, when the user lists with --mutate, then all 55 mutants are found; when a config naming only arith is added, then only the 2 arith mutants are listed.

Run it alone with `swipl test/run.pl e2e:config_file_is_optional_and_read`.
