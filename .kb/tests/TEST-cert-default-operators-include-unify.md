---
title: The default operators include unify
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-operator-unify
      target: default
  success_policy: all_required_first_attempt
  kind: source
  source:
    reader: prolog
    file: prolog/mutalog/config.pl
    functor: default_operators/1
  proves:
    - CLAIM-BBED0C10E1FCEB15
origin:
  kind: agent
  recorded_at: '2026-11-02T11:28:30.285Z'
id: TEST-cert-default-operators-include-unify
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-9fc26a59c5c5d2075944399a
    test_id: TEST-cert-default-operators-include-unify
    scope: integration
    outcome: passed
    code_snapshot: 140859a2b0a37be8bac974684628ee7b4aaafddc7d7326a2d2545b410d985ed5
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T00:52:19.540Z'
    finished_at: '2026-12-25T00:53:00.523Z'
    artifact_digest: f19d9b23b3878bae750a95c5d1ab69beca29b200ed96a31dfe73ab7cde5a32ee
    contract_hash: 6b90e142d9a57d32976e69597d988187c19db2ce68ae9ff95f120db51e482187
    binding_hash: 5d61b3e8fab67858389522de22a41cc331608682b9b79cd1a928e2bf55fb0a3e
    fingerprint: 99efa9ac23da9b2e3f11f5be9cd823e39ee55e1c6611dda932049b1b80a5458d
    fingerprint_components:
      contract: 6b90e142d9a57d32976e69597d988187c19db2ce68ae9ff95f120db51e482187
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
      - symbol_id: SYM-test-e2e-operator-unify
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: source
    evidence_level: proved
    certificate:
      version: kibi.code-certificate.v1
      kind: source
      test_id: TEST-cert-default-operators-include-unify
      source:
        reader: prolog
        file: prolog/mutalog/config.pl
        functor: default_operators/1
      model:
        members:
          - arith
          - clause_drop
          - compare
          - cut
          - cut_insert
          - goal_fail
          - goal_true
          - literal
          - negate
          - unify
        sequence:
          - arith
          - compare
          - unify
          - negate
          - cut
          - cut_insert
          - goal_true
          - goal_fail
          - clause_drop
          - literal
    certificate_digest: be89c1046c144b23cb59aa94c2d933d6a2e81486bd5592744c61846e347d7b44
    claim_bindings:
      - claim_key: CLAIM-BBED0C10E1FCEB15
        requirement_id: REQ-AUTO-7F9EBE3BDABCE064
        fact_id: FACT-PROP-1CEC6900C832E42A
        binding: derived
        scope: source
        obligation:
          kind: set_relation
          members:
            - unify
          operator: includes
---
Source proof for REQ-AUTO-7F9EBE3BDABCE064. Kibi reads the list in `default_operators/1` in `prolog/mutalog/config.pl` and checks it includes `unify`, so the operator runs without any configuration.

## Context

The proof run executes the end-to-end test `e2e:operator_unify`, which shows the behaviour; Kibi reads the code itself at ingest and decides the claim from what it reads.
