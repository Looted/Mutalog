---
title: Operators must include cut_insert, which inserts a cut after the first goal of a non-last clause that has none.
status: open
firmness: firm
required_evidence: asserted
semantic_text: Operators must include cut_insert, which inserts a cut after the first goal of a non-last clause that has none.
semantic_source_field: semantic_text
semantic_clauses:
  - Operators must include cut_insert, which inserts a cut after the first goal of a non-last clause that has none.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "1. Split the `cut` rule in two, because inserting a cut is now its own operator."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:45:38.568Z'
text_ref: readme:README.md#L141
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: f8a24aded10bce85c4483c4c29282cfb73c709d15fe9c34709e53c2999f3d81b
semantic_inventory:
  - claim_key: CLAIM-9CE38702B7A479C7
    claim_text: Operators must include cut_insert, which inserts a cut after the first goal of a non-last clause that has none
    role: normative
    status: modeled
    span:
      start: 0
      end: 110
logic_claims:
  - CLAIM-9CE38702B7A479C7
id: REQ-operator-cut-insert
type: req
---
Operators must include cut_insert, which inserts a cut after the first goal of a non-last clause that has none.

## Context

The default operator set includes `cut_insert`. It is separate from `cut` because an inserted cut after a goal with one solution is an equivalent mutant, so a project may switch it off (comment above `mutalog:mutate(cut_insert, ...)` in prolog/mutalog/operators.pl).

## Why this changed

It replaces REQ-AUTO-1BE4DE98E4A99F3C, which said one cut operator both removes and inserts cuts. Insertion became the separate `cut_insert` operator, which a project can switch off on its own, so Piotr approved one requirement per operator.

## Source

> | `cut_insert` | Inserts a cut after the first goal of a non-last clause that has none. When that goal has only one solution the mutant is equivalent; drop the operator or suppress those mutants | `p :- q, r.` to `p :- q, !, r.` |

Source: Mutalog README - README.md#L141
