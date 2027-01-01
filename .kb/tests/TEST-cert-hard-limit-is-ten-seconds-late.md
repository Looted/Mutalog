---
title: The hard limit is 10 seconds after the time limit
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-proof-hard-limit
      target: default
  success_policy: all_required_first_attempt
  kind: arithmetic
  value_source:
    - symbol_id: SYM-run-hard-limit-margin
      export: hard_limit_margin/1
  proves:
    - CLAIM-DAEED58C4447BF99
origin:
  kind: agent
  recorded_at: '2026-11-02T14:28:35.214Z'
id: TEST-cert-hard-limit-is-ten-seconds-late
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-a8c4604b8f8c6ba785309ac5
    test_id: TEST-cert-hard-limit-is-ten-seconds-late
    scope: integration
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: 0523bc46d41108ae330b7f69a9994b3d4792359ce888c305d474ea8a91dfadcf
    binding_hash: 37c307f8cc89a181e46a56baf0c3bd6845af011cf808e14e304c06fd11b933ed
    fingerprint: 4f198cf0a5d8cad77f81e88472295c8412cd7639645e9bc1f56ecb8c27ae7b9c
    fingerprint_components:
      contract: 0523bc46d41108ae330b7f69a9994b3d4792359ce888c305d474ea8a91dfadcf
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
      - symbol_id: SYM-proof-hard-limit
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: arithmetic
    evidence_level: proved
    certificate:
      assumptions:
        - operator: eq
          value: 10
      claim:
        operator: eq
        value: 10
      kind: arithmetic
      test_id: TEST-cert-hard-limit-is-ten-seconds-late
      value_type: int
      variable: margin_seconds
      version: kibi.code-certificate.v1
    certificate_digest: c9c278d2ba1a46220b594ae717a2dad545525372e697180b099e4426f38ae69b
    claim_bindings:
      - claim_key: CLAIM-DAEED58C4447BF99
        requirement_id: REQ-controller-hard-limit-is-10-seconds-late
        fact_id: FACT-PROP-hard-limit-margin-10
        binding: derived
        scope: code
        obligation:
          kind: numeric_constraint
          operator: eq
          value: 10
          value_type: int
          variable: margin_seconds
---
Arithmetic proof for REQ-AUTO-A94EF4A2296AFF54. Kibi reads the constant \`hard_limit_margin/1\` from \`prolog/mutalog/run.pl\`, which \`try_mutant/9\` adds to the time limit to get the hard limit the controller waits for, and decides that it is 10 seconds.
