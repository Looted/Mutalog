---
title: The default operators include arith
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-operator-arith
      target: default
  success_policy: all_required_first_attempt
  kind: source
  source:
    reader: prolog
    file: prolog/mutalog/config.pl
    functor: default_operators/1
  proves:
    - CLAIM-EF33D31D7D802BEC
origin:
  kind: agent
  recorded_at: '2026-11-02T11:28:25.938Z'
id: TEST-cert-default-operators-include-arith
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-38520c4277e0c596fc50b6cf
    test_id: TEST-cert-default-operators-include-arith
    scope: integration
    outcome: passed
    code_snapshot: 23bcc253a2089877cd058749886a6e6f3c4556754edc6e2d369be531204238b3
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T02:36:30.432Z'
    finished_at: '2026-12-25T02:37:12.825Z'
    artifact_digest: bd9427648dbf36bed4fbce12055a2cdb034d4d55a8a84133092e081daaff1049
    contract_hash: 52a00fc9592280c430229d50be2adb591831e8e39ef9923fb9bba51c761bb868
    binding_hash: d89d78a72bad682ad911576b493cbf687741fe3e36c0310c0ef8aecdf3c74de8
    fingerprint: b74f60d9208e097d12d0c1d6602034fdb34d8aa884120859067fc12f3d3c08c3
    fingerprint_components:
      contract: 52a00fc9592280c430229d50be2adb591831e8e39ef9923fb9bba51c761bb868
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
      - symbol_id: SYM-test-e2e-operator-arith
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
      test_id: TEST-cert-default-operators-include-arith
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
    certificate_digest: 58b88324466f234561d2413f62987f3967bbb75f9ea60af2dcb9d3ae9a4f8faa
    claim_bindings:
      - claim_key: CLAIM-EF33D31D7D802BEC
        requirement_id: REQ-AUTO-3D0DDBEA31FECCB8
        fact_id: FACT-PROP-2D77D21EFB6F3B97
        binding: derived
        scope: source
        obligation:
          kind: set_relation
          members:
            - arith
          operator: includes
---
Source proof for REQ-AUTO-3D0DDBEA31FECCB8. Kibi reads the list in `default_operators/1` in `prolog/mutalog/config.pl` and checks it includes `arith`, so the operator runs without any configuration.

## Context

The proof run executes the end-to-end test `e2e:operator_arith`, which shows the behaviour; Kibi reads the code itself at ingest and decides the claim from what it reads.
