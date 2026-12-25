---
title: Generator Meta Argument Goals
status: active
text_ref: mcp://kibi/model-requirement
tags:
  - strict-modeling
  - confidence:0.80
  - confidence-band:medium
  - provenance:mcp-kibi-model-requirement
  - lane:strict
  - fact:subject
  - vocabulary:new-subject
fact_kind: subject
subject_key: generator.meta_argument_goals
canonical_key: generator.meta_argument_goals
claim_key: CLAIM-06B70D0B28655EFA
claim_text: 'Generator must mutate goals inside meta-predicate goal arguments: built-in goal arguments, Var^Goal in setof/bagof/aggregate, lambda bodies and the file''s own meta_predicate declarations.'
origin:
  kind: agent
  recorded_at: '2026-12-25T01:12:22.241Z'
id: FACT-SUBJECT-30C13C0706A11D68
type: fact
---
Which goals the generator finds inside the arguments of meta-predicate calls: the goal arguments SWI-Prolog declares for built-ins, the goal under Var^ in setof/3, bagof/3 and aggregate/3,4, lambda bodies passed to library(apply) closures, and the goal arguments of the mutated file's own meta_predicate declarations. Part of the generator's site walk; distinct from generator.mutate_chr_rules, which is about terms that are never mutated.
