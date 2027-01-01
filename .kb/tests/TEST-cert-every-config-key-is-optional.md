---
title: Every configuration key is optional
status: active
verification_scope: integration
verification_perspective: internal
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-proof-config-keys
      target: default
  success_policy: all_required_first_attempt
  kind: exhaustive
  domain_source:
    symbol_id: SYM-config-default-setting
    arg: 1
    export: default_setting/2
  proves:
    - CLAIM-A670F373FF8DFA0B
origin:
  kind: agent
  recorded_at: '2026-11-02T12:15:33.586Z'
id: TEST-cert-every-config-key-is-optional
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-7a52acf0e2d0a6e364346cfd
    test_id: TEST-cert-every-config-key-is-optional
    scope: integration
    outcome: passed
    code_snapshot: d13b2408d9ace479c1ff11b8b84416b6aecb94a91fa0d9cce4846278725e2c30
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2027-01-01T10:04:45.483Z'
    finished_at: '2027-01-01T10:05:49.886Z'
    artifact_digest: 7aab71a2368cbaa2f6d48909f6005eca227deb20b63c3e312c1588e3963e0c6f
    contract_hash: 356e4f7974fd903b7a28414600d4e2a192dc5451ceec36b0fbcf062b271f63bc
    binding_hash: d445a72e99eb949ec7112be41ae7aa82b4cee32ace55363037db3c0d468b5e94
    fingerprint: 67c1b57470a4de40b0cdb3d1d4e2c7f951d70cfdb6248333082609764a501dc3
    fingerprint_components:
      contract: 356e4f7974fd903b7a28414600d4e2a192dc5451ceec36b0fbcf062b271f63bc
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
      - symbol_id: SYM-proof-config-keys
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: exhaustive
    evidence_level: proved
    certificate:
      domain:
        members:
          - root
          - mutate
          - ignore
          - tests
          - load
          - operators
          - ignore_mutants
          - concurrency
          - timeout_ms
          - timeout_factor
          - retries
          - worker_reuse
          - stack_limit
          - thresholds
          - reporters
          - report_dir
        symbol_id: SYM-config-default-setting
      kind: exhaustive
      results:
        - member: root
          outcome: passed
        - member: mutate
          outcome: passed
        - member: ignore
          outcome: passed
        - member: tests
          outcome: passed
        - member: load
          outcome: passed
        - member: operators
          outcome: passed
        - member: ignore_mutants
          outcome: passed
        - member: concurrency
          outcome: passed
        - member: timeout_ms
          outcome: passed
        - member: timeout_factor
          outcome: passed
        - member: retries
          outcome: passed
        - member: worker_reuse
          outcome: passed
        - member: stack_limit
          outcome: passed
        - member: thresholds
          outcome: passed
        - member: reporters
          outcome: passed
        - member: report_dir
          outcome: passed
      test_id: TEST-cert-every-config-key-is-optional
      version: kibi.code-certificate.v1
    certificate_digest: fcf5abff378a77c8e04701685f2b496535e6f7ccdf7fe4275a2043df667602ac
    claim_bindings:
      - claim_key: CLAIM-A670F373FF8DFA0B
        requirement_id: REQ-config-keys-are-optional
        fact_id: FACT-PROP-config-keys-optional
        binding: derived
        scope: code
        obligation:
          kind: set_equals
          members:
            - concurrency
            - ignore
            - ignore_mutants
            - load
            - mutate
            - operators
            - report_dir
            - reporters
            - retries
            - root
            - stack_limit
            - tests
            - thresholds
            - timeout_factor
            - timeout_ms
            - worker_reuse
---
Exhaustive proof for REQ-AUTO-CE1F43687FF92977. Kibi loads `prolog/mutalog/config.pl` and reads every key from `default_setting/2`; the proof run loads the configuration of a project with no config file and certifies that each of those keys still has a value. The set of keys must be exactly the fact's set.
