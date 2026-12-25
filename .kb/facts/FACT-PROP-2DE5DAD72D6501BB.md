---
title: Mutates Goals Inside Meta Arguments = true
status: active
text_ref: mcp://kibi/model-requirement
tags:
  - strict-modeling
  - confidence:0.80
  - confidence-band:medium
  - provenance:mcp-kibi-model-requirement
  - lane:strict
  - fact:property_value
fact_kind: property_value
subject_key: generator.meta_argument_goals
property_key: mutates_goals_inside_meta_arguments
canonical_key: mcp-kibi-model-requirement:generator.meta_argument_goals:mutates_goals_inside_meta_arguments:eq:true
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-06B70D0B28655EFA
claim_text: 'Generator must mutate goals inside meta-predicate goal arguments: built-in goal arguments, Var^Goal in setof/bagof/aggregate, lambda bodies and the file''s own meta_predicate declarations.'
origin:
  kind: agent
  recorded_at: '2026-12-25T01:12:24.056Z'
id: FACT-PROP-2DE5DAD72D6501BB
type: fact
---
The generator produces goal mutants for goals inside meta-predicate goal arguments.
