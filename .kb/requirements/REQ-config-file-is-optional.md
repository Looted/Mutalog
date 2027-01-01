---
title: Mutalog must run with its default settings when the project root has no mutalog.config.pl, and read the file when it is there.
status: open
firmness: firm
required_evidence: asserted
semantic_text: Mutalog must run with its default settings when the project root has no mutalog.config.pl, and read the file when it is there.
semantic_source_field: semantic_text
semantic_clauses:
  - Mutalog must run with its default settings when the project root has no mutalog.config.pl, and read the file when it is there.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:54:50.219Z'
text_ref: readme:README.md#L106
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: cd714c8b9d5e55f71ca4d8f87bb53728d3b00aa0b775aa5337b013f93a656b56
semantic_inventory:
  - claim_key: CLAIM-273711D6F853A90D
    claim_text: Mutalog must run with its default settings when the project root has no mutalog.config.pl, and read the file when it is there
    role: normative
    status: modeled
    span:
      start: 0
      end: 125
logic_claims:
  - CLAIM-273711D6F853A90D
id: REQ-config-file-is-optional
type: req
---
Mutalog must run with its default settings when the project root has no mutalog.config.pl, and read the file when it is there.

## Context

A project can try Mutalog without writing a config file first. Reason not stated beyond the README.

## Why this changed

It replaces REQ-AUTO-CE1F43687FF92977, which said both that the config file is optional and that every key in it is optional. Piotr approved splitting requirements that mix two behaviours; this one keeps the file half, and REQ-config-keys-are-optional keeps the keys.

## Source

> Put a `mutalog.config.pl` in the project root. Every key is optional.

Source: Mutalog README - README.md#L106
