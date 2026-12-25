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
    receipt_id: PR-57551876aef667855463bc35
    test_id: TEST-e2e-mutates-goals-inside-meta-arguments
    scope: end_to_end
    outcome: passed
    code_snapshot: b181f25f7491fffa2ecf01be2851c46f0a872d49fb7c0910f5a67ecbe04ff844
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T13:33:48.640Z'
    finished_at: '2026-12-25T13:34:35.785Z'
    artifact_digest: 3de50ecebab77393d69ce7d8e5356708cf8ab0ec324ff9f3ad72962176956685
    contract_hash: 7b4c864e24673f31eea37ff9b927373ba4266d018c62ca165dbba57064d9eb11
    binding_hash: f1dffc69c36b156ebfb04731b006fde35f561e8be1f14b01f681c288fe29fee2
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
