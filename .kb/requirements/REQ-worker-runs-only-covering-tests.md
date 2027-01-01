---
title: The worker must run a mutant against only the tests that entered its clause in the dry run.
status: open
firmness: firm
required_evidence: asserted
semantic_text: The worker must run a mutant against only the tests that entered its clause in the dry run.
semantic_source_field: semantic_text
semantic_clauses:
  - The worker must run a mutant against only the tests that entered its clause in the dry run.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:55:49.479Z'
text_ref: readme:README.md#L155
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 9e042bb7ae5ea691e190db3209aca6a62af83117abddc8cc039abc114db62229
semantic_inventory:
  - claim_key: CLAIM-60ED6F07DCCBCB7C
    claim_text: The worker must run a mutant against only the tests that entered its clause in the dry run
    role: normative
    status: modeled
    span:
      start: 0
      end: 90
logic_claims:
  - CLAIM-60ED6F07DCCBCB7C
id: REQ-worker-runs-only-covering-tests
type: req
---
The worker must run a mutant against only the tests that entered its clause in the dry run.

## Context

A test that never entered the clause cannot kill its mutant, so running it only costs time. Reason not stated beyond the README.

## Why this changed

It replaces REQ-AUTO-ECC62318E485FD92, which said both which tests run against a mutant and that they stop at the first failure. Piotr approved splitting requirements that mix two behaviours; this one keeps which tests run, and REQ-worker-stops-at-the-first-failing-test keeps when they stop.

## Source

> 3. **Mutants.** A pool of child processes, one per worker, applies each mutant by reloading its file from the source text with the replacement spliced in. A worker then runs only the tests that entered the mutated clause, stopping at the first failure. Mutants with no covering test are settled without running anything.

Source: Mutalog README - README.md#L155
