---
title: Goals hidden in meta arguments do not escape mutation
status: active
expects: rejection
origin:
  kind: agent
  recorded_at: '2026-12-25T01:12:34.059Z'
id: SCEN-refuse-goals-hidden-in-meta-arguments-escape-mutation
type: scenario
---
Given goals hidden where a fixed table of meta-predicates does not look (Var^ in setof/3, a built-in such as with_mutex/2, a lambda body, a user-declared meta-predicate), when the user lists the mutants, then none of those goals is left without a goal mutant.

## Context

Failure side of REQ-meta-argument-goals-mutated. Checked end to end by `e2e:mutates_goals_inside_meta_arguments`, which fails on a generator that only knows its fixed table.
