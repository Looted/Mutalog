---
title: The default operators include cut_insert
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-operator-cut
      target: default
  success_policy: all_required_first_attempt
  kind: source
  source:
    reader: prolog
    file: prolog/mutalog/config.pl
    functor: default_operators/1
  proves:
    - CLAIM-9CE38702B7A479C7
origin:
  kind: agent
  recorded_at: '2027-01-01T09:46:04.038Z'
id: TEST-cert-default-operators-include-cut-insert
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-061a7200409ed57ed3f5b3c7
    test_id: TEST-cert-default-operators-include-cut-insert
    scope: integration
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: bcbd33fecc10a9488b274e68c4298c8bc46c5441f3c11cb86c44b86cb60561cf
    binding_hash: 694b832c6e2bbd8ca27efae12ddc596f68110059d8dfcd4691d72da61eb8da84
    fingerprint: 02dff4e9767c6bfdf0deb9684300d88b13b14a78f28f68d65a4c37328876806d
    fingerprint_components:
      contract: bcbd33fecc10a9488b274e68c4298c8bc46c5441f3c11cb86c44b86cb60561cf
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
      - symbol_id: SYM-test-e2e-operator-cut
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
      test_id: TEST-cert-default-operators-include-cut-insert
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
    certificate_digest: 49afd667dc478a98e9511ffe93d5d4328d52b596f47b23066d3ec353e99bcab2
    claim_bindings:
      - claim_key: CLAIM-9CE38702B7A479C7
        requirement_id: REQ-operator-cut-insert
        fact_id: FACT-PROP-default-operators-include-cut-insert
        binding: derived
        scope: source
        obligation:
          kind: set_relation
          members:
            - cut_insert
          operator: includes
---
Source proof: the `prolog` reader reads `default_operators/1` in prolog/mutalog/config.pl and checks that the list includes the operator. The step runs `e2e:operator_cut`.
