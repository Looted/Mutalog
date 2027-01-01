---
title: The break threshold sets the exit code
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:48:55.539Z'
id: SCEN-the-break-threshold-sets-the-exit-code
type: scenario
---
Given the example project scoring 67.3%, when the user runs mutalog run with break 90 it exits with 1 and with break 50 it exits with 0; given a project with no mutant to score and break 50, the run exits with 1 and says no mutants were scored.

## Context

Checked end to end by `e2e:break_threshold_sets_the_exit_code`, which runs Mutalog as a separate process.
