---
title: The cut_insert operator inserts a cut
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:45:33.600Z'
id: SCEN-the-cut-insert-operator-inserts-a-cut
type: scenario
---
Given the fixtures, when the user lists cut_insert mutants, then a cut is inserted after the first goal of a non-last clause that has none.

## Context

Checked end to end by `e2e:operator_cut`, which runs Mutalog as a separate process.
