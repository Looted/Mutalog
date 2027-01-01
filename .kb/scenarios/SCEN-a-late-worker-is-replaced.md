---
title: A worker that misses the hard limit is replaced
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:17.105Z'
id: SCEN-a-late-worker-is-replaced
type: scenario
---
Given two mutants whose code catches the time limit and one worker with no retries, when the user runs mutalog run, then both mutants are reported as timeouts and the run finishes.

## Context

Checked end to end by `e2e:hard_limit_replaces_the_worker`, which runs Mutalog as a separate process.
