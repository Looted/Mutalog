---
title: The pack must require SWI-Prolog 9.0 or later and need nothing outside the SWI-Prolog distribution, such as Node or an npm package.
status: open
firmness: firm
required_evidence: asserted
semantic_text: The pack must require SWI-Prolog 9.0 or later and need nothing outside the SWI-Prolog distribution, such as Node or an npm package.
semantic_source_field: semantic_text
semantic_clauses:
  - The pack must require SWI-Prolog 9.0 or later and need nothing outside the SWI-Prolog distribution, such as Node or an npm package.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "2. Merge "no Node dependency" into "only SWI-Prolog 9.0+", and make the exit code rule cover runs where no mutant was scored."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:50:14.081Z'
text_ref: readme:README.md#L18
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 2f6b7064ee9b9e3ef025ee0140b4f60f5d935ac06d2bf558b6c75383239a911f
semantic_inventory:
  - claim_key: CLAIM-07202C2C0495ACC1
    claim_text: The pack must require SWI-Prolog 9.0 or later and need nothing outside the SWI-Prolog distribution, such as Node or an npm package
    role: normative
    status: modeled
    span:
      start: 0
      end: 130
logic_claims:
  - CLAIM-07202C2C0495ACC1
id: REQ-pack-needs-only-swi-prolog-9
type: req
---
The pack must require SWI-Prolog 9.0 or later and need nothing outside the SWI-Prolog distribution, such as Node or an npm package.

## Context

Prolog users install Mutalog with `pack_install(mutalog)` and need nothing else: no newer SWI-Prolog, no foreign library, and no Node, although the repository itself uses npm for its release and knowledge base tooling. ADR-packaging-pure-swi-prolog records the decision to write Mutalog in pure SWI-Prolog.

## Why this changed

It replaces REQ-AUTO-674E6097A8013135 and REQ-AUTO-E3EDF783E91FB673. The second, no Node dependency, was a case of the first, nothing outside the SWI-Prolog distribution, so Piotr approved merging them into one requirement.

## Source

> SWI-Prolog 9.0 or later. Mutalog has no dependencies outside the SWI-Prolog distribution.

Source: Mutalog README - README.md#L18
