---
title: A worker loads the project once for all its mutants
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:58:21.445Z'
id: SCEN-a-worker-loads-the-project-once
type: scenario
---
Given a test file that logs each load, one worker and at least three mutants, when the user runs mutalog run, then the project is loaded once for the dry run and once for the worker.

## Context

Checked end to end by `e2e:worker_loads_the_project_once`, which runs Mutalog as a separate process.
