---
title: Operators must include cut, which replaces a cut in a clause body with true.
status: open
firmness: firm
required_evidence: asserted
semantic_text: Operators must include cut, which replaces a cut in a clause body with true.
semantic_source_field: semantic_text
semantic_clauses:
  - Operators must include cut, which replaces a cut in a clause body with true.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "1. Split the `cut` rule in two, because inserting a cut is now its own operator."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:45:36.019Z'
text_ref: readme:README.md#L140
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: c9a4eb22161b5520ae5c9e0a9663d944ea9d421852923fda2ecb21fc7d963581
semantic_inventory:
  - claim_key: CLAIM-00293DF114A8EEA9
    claim_text: Operators must include cut, which replaces a cut in a clause body with true
    role: normative
    status: modeled
    span:
      start: 0
      end: 75
logic_claims:
  - CLAIM-00293DF114A8EEA9
id: REQ-operator-cut
type: req
---
Operators must include cut, which replaces a cut in a clause body with true.

## Context

The default operator set includes `cut`. A surviving cut mutant shows that no test depends on the cut pruning a choice point. Reason not stated beyond the README's operator table.

## Why this changed

It replaces REQ-AUTO-1BE4DE98E4A99F3C, which said one cut operator both removes and inserts cuts. Insertion became the separate `cut_insert` operator, which a project can switch off on its own, so Piotr approved one requirement per operator.

## Source

> | `cut` | Removes a cut | `p :- q, !, r.` to `p :- q, true, r.` |

Source: Mutalog README - README.md#L140
