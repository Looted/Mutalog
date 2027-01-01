---
title: Code that swallows the time limit keeps its worker past the hard limit
status: deprecated
fact_kind: property_value
subject_key: runner.controller
property_key: enforce_a_hard_limit_10_seconds_after_the_worker_time_limit_and_replace_a_worker_that_misses_it
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:32:09.071Z'
id: FACT-NEG-A94EF4A2296AFF54
type: fact
---
The failure-side situation for REQ-AUTO-A94EF4A2296AFF54: A mutant catches the worker's own time limit and keeps running; the controller keeps waiting on that worker past the hard limit instead of replacing it.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
