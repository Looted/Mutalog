---
title: e2e:release_check_requires_a_changelog_section
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-release-check-requires-a-changelog-section
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2026-10-29T17:51:26.505Z'
id: TEST-e2e-release-check-requires-a-changelog-section
type: test
proof_receipts:
  - version: kibi.proof-receipt.v2
    receipt_id: PR-9b52c62b15b23e75aa7d4f49
    test_id: TEST-e2e-release-check-requires-a-changelog-section
    scope: end_to_end
    outcome: passed
    code_snapshot: 140859a2b0a37be8bac974684628ee7b4aaafddc7d7326a2d2545b410d985ed5
    environment_hash: 0cc9b1056827c082ba7fde13e12a6fc34fc4f1aaab90a190610d3107646ae956
    started_at: '2026-12-25T00:52:19.540Z'
    finished_at: '2026-12-25T00:53:00.523Z'
    artifact_digest: f19d9b23b3878bae750a95c5d1ab69beca29b200ed96a31dfe73ab7cde5a32ee
    contract_hash: 13327649779c6fa810f76475d3d1d1e18a45f2a6123db48992325932031be9fc
    binding_hash: a3bf8520b5fb4e94165696e46011c841711d8b7af9fd710adddf65a4e0183964
    fingerprint: 2e388160df7233fe89210bfae41c6b7bb7fa2fe8e323c10deb350acb944a93d7
    fingerprint_components:
      contract: 13327649779c6fa810f76475d3d1d1e18a45f2a6123db48992325932031be9fc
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
      - symbol_id: SYM-test-e2e-release-check-requires-a-changelog-section
        target: default
        outcome: passed
        binding: aggregate_run
        attempts:
          status: unavailable
    kind: e2e
    evidence_level: tested
---
End-to-end test `e2e:release_check_requires_a_changelog_section` in test/test_e2e.plt. It drives the installed command line or pack the way a user would.

## Context

Given a checkout, when scripts/release-check.sh runs, then it prints the pack.pl version; after bumping pack.pl to a version with no CHANGELOG.md section, it fails and names the missing section.

Run it alone with `swipl test/run.pl e2e:release_check_requires_a_changelog_section`.
