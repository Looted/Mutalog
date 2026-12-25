---
title: Runner must report a mutant as survived only after it survives on a worker that has run no other mutant.
status: open
text_ref: mcp://kibi/model-requirement
tags:
  - strict-modeling
  - confidence:0.80
  - confidence-band:medium
  - provenance:mcp-kibi-model-requirement
  - lane:strict
semantic_text: Runner must report a mutant as survived only after it survives on a worker that has run no other mutant.
semantic_clauses:
  - Runner must report a mutant as survived only after it survives on a worker that has run no other mutant.
origin:
  kind: agent
  approved_by: Piotr Franczyk
  recorded_at: '2026-12-25T13:33:38.248Z'
required_evidence: asserted
rationale: 'Running Mutalog on itself, mutants that the tests kill were reported as survived: an earlier mutant on the same worker had autoloaded libraries into module system, and that state changed how later mutants behaved. Piotr asked for the follow-up fix.'
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_field: semantic_text
semantic_source_hash: 989e55beac6d9c91fcc5dd6422a9a42a2154373db7fb1db12e5d2328ad6b81e4
semantic_inventory:
  - claim_key: CLAIM-FF266C986703D20B
    claim_text: Runner must report a mutant as survived only after it survives on a worker that has run no other mutant
    role: normative
    status: modeled
    span:
      start: 0
      end: 103
logic_claims:
  - CLAIM-FF266C986703D20B
id: REQ-survivors-confirmed-on-fresh-worker
type: req
---
Runner must report a mutant as survived only after it survives on a worker that has run no other mutant.

## Context

Running Mutalog on itself, mutants that the tests kill were reported as survived: an earlier mutant on the same worker had autoloaded libraries into module system, and that state changed how later mutants behaved. Piotr asked for the follow-up fix.
