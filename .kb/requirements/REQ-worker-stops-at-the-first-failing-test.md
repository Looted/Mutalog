---
title: The worker must stop running a mutant's tests at the first test that fails.
status: open
firmness: firm
required_evidence: asserted
semantic_text: The worker must stop running a mutant's tests at the first test that fails.
semantic_source_field: semantic_text
semantic_clauses:
  - The worker must stop running a mutant's tests at the first test that fails.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:55:54.946Z'
text_ref: readme:README.md#L155
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 46b4656bb3b0a17b820ddef88113c1bfd55c02ae6ab06587020d7ac515e73976
semantic_inventory:
  - claim_key: CLAIM-277DC0D1D5AC9338
    claim_text: The worker must stop running a mutant's tests at the first test that fails
    role: normative
    status: modeled
    span:
      start: 0
      end: 74
logic_claims:
  - CLAIM-277DC0D1D5AC9338
id: REQ-worker-stops-at-the-first-failing-test
type: req
---
The worker must stop running a mutant's tests at the first test that fails.

## Context

One failing test already kills the mutant, so the remaining tests would only cost time. Reason not stated beyond the README.

## Why this changed

It replaces REQ-AUTO-ECC62318E485FD92, which said both which tests run against a mutant and that they stop at the first failure. Piotr approved splitting requirements that mix two behaviours; this one keeps when the tests stop, and REQ-worker-runs-only-covering-tests keeps which tests run. The end-to-end test `e2e:stops_at_the_first_failing_test` was added for it, because no test checked this before.

## Source

> 3. **Mutants.** A pool of child processes, one per worker, applies each mutant by reloading its file from the source text with the replacement spliced in. A worker then runs only the tests that entered the mutated clause, stopping at the first failure. Mutants with no covering test are settled without running anything.

Source: Mutalog README - README.md#L155
