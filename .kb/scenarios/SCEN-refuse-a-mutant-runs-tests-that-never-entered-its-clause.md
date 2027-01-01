---
title: A mutant runs tests that never entered its clause
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:46.223Z'
expects: rejection
id: SCEN-refuse-a-mutant-runs-tests-that-never-entered-its-clause
type: scenario
---
Given the example project, when the user runs mutalog run, then the arith mutant in sum/2 reports calc:sum as the only test covering it and the test that killed it.

## Context

Failure side of REQ-worker-runs-only-covering-tests. Checked end to end by `e2e:runs_only_covering_tests`.
