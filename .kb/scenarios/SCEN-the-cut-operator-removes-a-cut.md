---
title: The cut operator removes a cut
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:45:32.834Z'
id: SCEN-the-cut-operator-removes-a-cut
type: scenario
---
Given the fixtures, when the user lists cut mutants, then each cut in a clause body becomes true.

## Context

Checked end to end by `e2e:operator_cut`, which runs Mutalog as a separate process.
