---
title: The default operators include goal_fail
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-operator-goal-fail
      target: default
  success_policy: all_required_first_attempt
  kind: source
  source:
    reader: prolog
    file: prolog/mutalog/config.pl
    functor: default_operators/1
  proves:
    - CLAIM-167FB02AB48BA73D
origin:
  kind: agent
  recorded_at: '2026-11-02T11:28:28.044Z'
id: TEST-cert-default-operators-include-goal-fail
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-381973bbd939af62c81038e4
    test_id: TEST-cert-default-operators-include-goal-fail
    scope: integration
    outcome: passed
    code_snapshot: 23bcc253a2089877cd058749886a6e6f3c4556754edc6e2d369be531204238b3
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T02:36:30.432Z'
    finished_at: '2026-12-25T02:37:12.825Z'
    artifact_digest: bd9427648dbf36bed4fbce12055a2cdb034d4d55a8a84133092e081daaff1049
    contract_hash: 95df1c933dd02e96a974bdb13c7cb24b49a828602e676b78d632e57e1d69ba54
    binding_hash: 1a99d50aea7fd72e920e07dcccdf5b90cb077a9699b3d6ea17fadc135d51503e
    fingerprint: aa563dfb82ae4c18b2fb6b52595fe7553de5d403ed25ebfce913594cb6c5d543
    fingerprint_components:
      contract: 95df1c933dd02e96a974bdb13c7cb24b49a828602e676b78d632e57e1d69ba54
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
      - symbol_id: SYM-test-e2e-operator-goal-fail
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
      test_id: TEST-cert-default-operators-include-goal-fail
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
    certificate_digest: 29c78a86a641ecae178c39ca87ad48e806804184ce31198473c3f11654dce7a5
    claim_bindings:
      - claim_key: CLAIM-167FB02AB48BA73D
        requirement_id: REQ-AUTO-653372986C2F6926
        fact_id: FACT-PROP-0877E589282770AD
        binding: derived
        scope: source
        obligation:
          kind: set_relation
          members:
            - goal_fail
          operator: includes
---
Source proof for REQ-AUTO-653372986C2F6926. Kibi reads the list in `default_operators/1` in `prolog/mutalog/config.pl` and checks it includes `goal_fail`, so the operator runs without any configuration.

## Context

The proof run executes the end-to-end test `e2e:operator_goal_fail`, which shows the behaviour; Kibi reads the code itself at ingest and decides the claim from what it reads.
