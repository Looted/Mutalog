---
title: A mutant stops at its first failing test
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:50.509Z'
id: SCEN-a-mutant-stops-at-its-first-failing-test
type: scenario
---
Given a clause two tests cover and a mutant both fail, when the user runs that mutant, then the worker runs one of the two tests, records the mutant as killed, and does not run the other.

## Context

Checked end to end by `e2e:stops_at_the_first_failing_test`, which runs Mutalog as a separate process.
