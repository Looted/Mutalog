---
title: 'Generator must mutate goals inside meta-predicate goal arguments: built-in goal arguments, Var^Goal in setof/bagof/aggregate, lambda bodies and the file''s own meta_predicate declarations.'
status: open
text_ref: mcp://kibi/model-requirement
tags:
  - strict-modeling
  - confidence:0.80
  - confidence-band:medium
  - provenance:mcp-kibi-model-requirement
  - lane:strict
semantic_text: 'Generator must mutate goals inside meta-predicate goal arguments: built-in goal arguments, Var^Goal in setof/bagof/aggregate, lambda bodies and the file''s own meta_predicate declarations.'
semantic_clauses:
  - 'Generator must mutate goals inside meta-predicate goal arguments: built-in goal arguments, Var^Goal in setof/bagof/aggregate, lambda bodies and the file''s own meta_predicate declarations.'
origin:
  kind: agent
  approved_by: Piotr Franczyk
  recorded_at: '2026-12-25T01:12:36.201Z'
required_evidence: asserted
rationale: 'Running Mutalog on a large real-world codebase showed about 45 goals it never mutated: goals under Var^ in setof/3, in with_mutex/2 and other built-ins missing from its fixed table, in lambda bodies and in the project''s own meta-predicates. Piotr asked for the fix.'
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_field: semantic_text
semantic_source_hash: 70bb1c6724efe23d564d56c9bc3fb9e92af56a8a0d5607274010bd1959bf3c05
semantic_inventory:
  - claim_key: CLAIM-06B70D0B28655EFA
    claim_text: 'Generator must mutate goals inside meta-predicate goal arguments: built-in goal arguments, Var^Goal in setof/bagof/aggregate, lambda bodies and the file''s own meta_predicate declarations'
    role: normative
    status: modeled
    span:
      start: 0
      end: 186
logic_claims:
  - CLAIM-06B70D0B28655EFA
id: REQ-meta-argument-goals-mutated
type: req
---
Generator must mutate goals inside meta-predicate goal arguments: built-in goal arguments, Var^Goal in setof/bagof/aggregate, lambda bodies and the file's own meta_predicate declarations.

## Context

Running Mutalog on a large real-world codebase showed about 45 goals it never mutated: goals under Var^ in setof/3, in with_mutex/2 and other built-ins missing from its fixed table, in lambda bodies and in the project's own meta-predicates. Piotr asked for the fix.
