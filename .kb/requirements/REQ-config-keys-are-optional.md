---
title: Every key of mutalog.config.pl must be optional, with a default Mutalog uses when the key is left out.
status: open
firmness: firm
required_evidence: asserted
semantic_text: Every key of mutalog.config.pl must be optional, with a default Mutalog uses when the key is left out.
semantic_source_field: semantic_text
semantic_clauses:
  - Every key of mutalog.config.pl must be optional, with a default Mutalog uses when the key is left out.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:54:52.933Z'
text_ref: readme:README.md#L106
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 0bb13cb681208263467ef1b4f4cc3f0338cdade3c3f00bef41f141f3d3a1e799
semantic_inventory:
  - claim_key: CLAIM-A670F373FF8DFA0B
    claim_text: Every key of mutalog.config.pl must be optional, with a default Mutalog uses when the key is left out
    role: normative
    status: modeled
    span:
      start: 0
      end: 101
logic_claims:
  - CLAIM-A670F373FF8DFA0B
id: REQ-config-keys-are-optional
type: req
---
Every key of mutalog.config.pl must be optional, with a default Mutalog uses when the key is left out.

## Context

A config file names only the settings a project changes. Reason not stated beyond the README.

## Why this changed

It replaces REQ-AUTO-CE1F43687FF92977, which said both that the config file is optional and that every key in it is optional. Piotr approved splitting requirements that mix two behaviours; this one keeps the keys half, and REQ-config-file-is-optional keeps the file.

## Source

> Put a `mutalog.config.pl` in the project root. Every key is optional.

Source: Mutalog README - README.md#L106
