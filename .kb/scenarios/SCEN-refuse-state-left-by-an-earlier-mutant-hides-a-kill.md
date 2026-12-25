---
title: State left by an earlier mutant does not hide a kill
status: active
expects: rejection
origin:
  kind: agent
  recorded_at: '2026-12-25T13:33:37.026Z'
id: SCEN-refuse-state-left-by-an-earlier-mutant-hides-a-kill
type: scenario
---
Given a mutant of tidy/0 that leaves a global variable set in its worker, and a test of check/1 that passes whenever that variable is set, when the mutants of check/1 run next on the same worker, then they are still reported as Killed, not Survived.

## Context

Failure side of REQ-survivors-confirmed-on-fresh-worker. Checked end to end by `e2e:survivor_is_confirmed_on_a_fresh_worker`, which fails on a runner that trusts a reused worker's survivors.
