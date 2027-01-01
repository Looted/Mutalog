---
title: mutalog run must exit with 1 when the mutation score is below the break threshold, or when break is above 0 and no mutant was scored.
status: open
firmness: firm
required_evidence: asserted
semantic_text: mutalog run must exit with 1 when the mutation score is below the break threshold, or when break is above 0 and no mutant was scored.
semantic_source_field: semantic_text
semantic_clauses:
  - mutalog run must exit with 1 when the mutation score is below the break threshold, or when break is above 0 and no mutant was scored.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "2. Merge "no Node dependency" into "only SWI-Prolog 9.0+", and make the exit code rule cover runs where no mutant was scored."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:48:58.110Z'
text_ref: readme:README.md#L102
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 618b436b1b151a85cc3caca6fddd144e0c4baea70843c77ef884729e84c554b3
semantic_inventory:
  - claim_key: CLAIM-F06B6F02C4841F94
    claim_text: mutalog run must exit with 1 when the mutation score is below the break threshold, or when break is above 0 and no mutant was scored
    role: normative
    status: modeled
    span:
      start: 0
      end: 132
logic_claims:
  - CLAIM-F06B6F02C4841F94
id: REQ-run-fails-an-unmet-break-threshold
type: req
---
mutalog run must exit with 1 when the mutation score is below the break threshold, or when break is above 0 and no mutant was scored.

## Context

The break threshold `thresholds(_, _, break(N))` lets CI fail when mutation testing finds too little. A run that scores no mutant has not met a positive threshold either, so it fails too instead of passing with no score. REQ-mostly-compile-errors-fail-break covers the third case, a run where most mutants do not load. Reason not stated beyond the README.

## Why this changed

It replaces REQ-AUTO-B6447158DD93403B, which covered only a score below break. Piotr approved extending the rule to runs where no mutant was scored, which `break_code/3` already fails; the end-to-end test now checks that case too.

## Source

> `mutalog run` exits with 1 when the score is below `thresholds(_, _, break(N))`, or when `N` is above 0 and either no mutant was scored or more than half of the mutants did not load.

Source: Mutalog README - README.md#L102
