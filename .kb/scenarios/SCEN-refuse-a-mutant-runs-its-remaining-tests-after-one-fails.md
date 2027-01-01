---
title: A mutant runs its remaining tests after one fails
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:52.263Z'
expects: rejection
id: SCEN-refuse-a-mutant-runs-its-remaining-tests-after-one-fails
type: scenario
---
Given a clause two tests cover and a mutant both fail, each test logging its run, when the user runs that mutant, then only one more log line is written.

## Context

Failure side of REQ-worker-stops-at-the-first-failing-test. Checked end to end by `e2e:stops_at_the_first_failing_test`.
