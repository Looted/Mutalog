---
title: The pack requires only SWI-Prolog 9.0 or later
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-pack-needs-only-swi-prolog
      target: default
  success_policy: all_required_first_attempt
  kind: source
  source:
    reader: prolog
    file: pack.pl
    functor: requires/1
  proves:
    - CLAIM-07202C2C0495ACC1
origin:
  kind: agent
  recorded_at: '2026-11-02T14:28:40.589Z'
id: TEST-cert-pack-requires-only-swi-prolog-9
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-4593272921c73f6e205fd0f7
    test_id: TEST-cert-pack-requires-only-swi-prolog-9
    scope: integration
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: 7da646956531de27e00919eecd5f1b56667cf70bd490cf5fc654578188b45490
    binding_hash: 0de96764ed62e9d2bb862a5dcd4019e7a4a92c6149bd5ada4e646f897ca8fcc6
    fingerprint: 854a33933277f5edf9a4315bb3d559cefbac31d5a20e54050d930d641e1ed361
    fingerprint_components:
      contract: 7da646956531de27e00919eecd5f1b56667cf70bd490cf5fc654578188b45490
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
      - symbol_id: SYM-test-e2e-pack-needs-only-swi-prolog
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
      test_id: TEST-cert-pack-requires-only-swi-prolog-9
      source:
        reader: prolog
        file: pack.pl
        functor: requires/1
      model:
        members:
          - prolog>='9.0.0'
        sequence:
          - prolog>='9.0.0'
    certificate_digest: 9c01dc4053c4fc8922ace48b74a3839d721e5a09a9d7c17f0382a925fbd651a3
    claim_bindings:
      - claim_key: CLAIM-07202C2C0495ACC1
        requirement_id: REQ-pack-needs-only-swi-prolog-9
        fact_id: FACT-PROP-pack-requires-prolog-9
        binding: derived
        scope: source
        obligation:
          kind: set_relation
          members:
            - prolog>='9.0.0'
          operator: eq
---
Source proof for REQ-AUTO-674E6097A8013135. Kibi reads the \`requires/1\` facts of \`pack.pl\`: the only requirement is \`prolog >= 9.0.0\`, so \`pack_install\` needs nothing outside the SWI-Prolog distribution.

## Context

The proof run executes the end-to-end test `e2e:pack_needs_only_swi_prolog`, which shows the behaviour; Kibi reads the code itself at ingest and decides the claim from what it reads.
