---
title: A worker loads the project again for each mutant
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:58:23.314Z'
expects: rejection
id: SCEN-refuse-a-worker-loads-the-project-for-each-mutant
type: scenario
---
Given a test file that logs each load, one worker and at least three mutants, when the user runs mutalog run, then the log shows two loads, not one per mutant.

## Context

Failure side of REQ-worker-loads-the-project-once. Checked end to end by `e2e:worker_loads_the_project_once`.
