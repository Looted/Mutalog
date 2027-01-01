---
title: A worker that misses the hard limit is not replaced
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:18.785Z'
expects: rejection
id: SCEN-refuse-a-late-worker-is-not-replaced
type: scenario
---
Given two mutants whose code catches the time limit and one worker, when the user runs mutalog run, then the second mutant still runs on a fresh worker and is reported as a timeout.

## Context

Failure side of REQ-controller-replaces-a-late-worker. Checked end to end by `e2e:hard_limit_replaces_the_worker`.
