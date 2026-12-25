---
title: Goals inside meta arguments are mutated
status: active
origin:
  kind: agent
  recorded_at: '2026-12-25T01:12:32.282Z'
id: SCEN-goals-inside-meta-arguments-are-mutated
type: scenario
---
Given a module whose goals sit under Y^ in setof/3, in with_mutex/2, in a maplist lambda and in an argument of its own meta_predicate declaration, when the user runs mutalog list and mutalog run, then each of those goals has a goal_fail mutant and the tests kill it.

## Context

Checked by `e2e:mutates_goals_inside_meta_arguments`.
