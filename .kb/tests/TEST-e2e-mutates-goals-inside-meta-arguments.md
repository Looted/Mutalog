---
title: e2e:mutates_goals_inside_meta_arguments
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-mutates-goals-inside-meta-arguments
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2026-12-25T01:12:27.864Z'
id: TEST-e2e-mutates-goals-inside-meta-arguments
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-8a2b55ed4ca67f6f9d96eada
    test_id: TEST-e2e-mutates-goals-inside-meta-arguments
    scope: end_to_end
    outcome: passed
    code_snapshot: 23bcc253a2089877cd058749886a6e6f3c4556754edc6e2d369be531204238b3
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T02:36:30.432Z'
    finished_at: '2026-12-25T02:37:12.825Z'
    artifact_digest: bd9427648dbf36bed4fbce12055a2cdb034d4d55a8a84133092e081daaff1049
    contract_hash: 7b4c864e24673f31eea37ff9b927373ba4266d018c62ca165dbba57064d9eb11
    binding_hash: 16ad617c6717690fb84b979d6181bc9e5c5a170b13c41caab27c25b98ec4985b
    fingerprint: fc2fbb10a81731e5649aa44e7f9b6e50d7de69303daea43d0d89a69ce150fc75
    fingerprint_components:
      contract: 7b4c864e24673f31eea37ff9b927373ba4266d018c62ca165dbba57064d9eb11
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
      - symbol_id: SYM-test-e2e-mutates-goals-inside-meta-arguments
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
Runs `bin/mutalog list` and `run` on a project whose goals sit under Var^ in setof/3, in with_mutex/2, in a maplist lambda and in an argument of the file's own meta_predicate declaration, and checks each gets a goal_fail mutant that its test kills.
