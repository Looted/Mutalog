---
title: Mutant ids list file, line, column, operator and n in that order
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-mutant-ids-name-file-line-column-operator
      target: default
  success_policy: all_required_first_attempt
  kind: source
  source:
    reader: prolog
    file: prolog/mutalog/generate.pl
    functor: mutant_id_field/1
  proves:
    - CLAIM-D222FF97845510F8
origin:
  kind: agent
  recorded_at: '2026-11-02T12:15:38.385Z'
id: TEST-cert-mutant-id-fields-in-order
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-884dd50827993467a49a2695
    test_id: TEST-cert-mutant-id-fields-in-order
    scope: integration
    outcome: passed
    code_snapshot: b181f25f7491fffa2ecf01be2851c46f0a872d49fb7c0910f5a67ecbe04ff844
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T13:33:48.640Z'
    finished_at: '2026-12-25T13:34:35.785Z'
    artifact_digest: 3de50ecebab77393d69ce7d8e5356708cf8ab0ec324ff9f3ad72962176956685
    contract_hash: 926c759bd838b2bc7359183c1755fa8288c1f91606ca6a657d183a886f7672f4
    binding_hash: b8bf3f872439207bd2e394ba5f04d6ffdb8687018d3874b649f35ef4a1e29fbb
    fingerprint: 0676ed6a27d5e2e5b6a0fbf09fee5ca15be03a96c2b6eb52c8d12e2c4b9a11c3
    fingerprint_components:
      contract: 926c759bd838b2bc7359183c1755fa8288c1f91606ca6a657d183a886f7672f4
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
      - symbol_id: SYM-test-e2e-mutant-ids-name-file-line-column-operator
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
      test_id: TEST-cert-mutant-id-fields-in-order
      source:
        reader: prolog
        file: prolog/mutalog/generate.pl
        functor: mutant_id_field/1
      model:
        members:
          - column
          - file
          - line
          - 'n'
          - operator
        sequence:
          - file
          - line
          - column
          - operator
          - 'n'
    certificate_digest: 4dc0c2a2b150c4a67d37ad2500fc3bb311e0482ffc1818856bc335e31ef44d15
    claim_bindings:
      - claim_key: CLAIM-D222FF97845510F8
        requirement_id: REQ-AUTO-B2BB75D2FD157B91
        fact_id: FACT-PROP-A2A7ED4347AB1F25
        binding: derived
        scope: source
        obligation:
          kind: sequence_precedes
          members:
            - column -> operator
            - file -> line
            - line -> column
            - operator -> n
---
Source proof for REQ-AUTO-B2BB75D2FD157B91. Kibi reads the `mutant_id_field/1` facts of `prolog/mutalog/generate.pl` in file order; `assign_id/5` joins those fields with colons to build every id.

## Context

The proof run executes the end-to-end test `e2e:mutant_ids_name_file_line_column_operator`, which shows the behaviour; Kibi reads the code itself at ingest and decides the claim from what it reads.
