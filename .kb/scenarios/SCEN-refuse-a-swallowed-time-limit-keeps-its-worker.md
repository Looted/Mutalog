---
title: Code that swallows the time limit keeps its worker past the hard limit
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:08.799Z'
expects: rejection
id: SCEN-refuse-a-swallowed-time-limit-keeps-its-worker
type: scenario
---
Given a mutant whose code catches the time limit exception and loops on, with timeout_ms 200, when the user runs mutalog run, then the mutant is reported as a timeout and the run ends within 40 seconds.

## Context

Failure side of REQ-controller-hard-limit-is-10-seconds-late. Checked end to end by `e2e:hard_limit_stops_a_swallowed_time_limit`.
