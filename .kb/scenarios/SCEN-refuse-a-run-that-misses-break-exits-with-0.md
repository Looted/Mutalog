---
title: A run that misses the break threshold exits with 0
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:48:54.708Z'
expects: rejection
id: SCEN-refuse-a-run-that-misses-break-exits-with-0
type: scenario
---
Given the example project scoring 67.3% with break 90, or a project with no mutant to score and break 50, when the user runs mutalog run, then the run fails with exit status 1.

## Context

Failure side of REQ-run-fails-an-unmet-break-threshold. Checked end to end by `e2e:break_threshold_sets_the_exit_code`.
