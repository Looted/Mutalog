---
title: The run goes on to the mutants after a test fails in the dry run
status: deprecated
fact_kind: property_value
subject_key: runner.dry_run
property_key: stop_the_run_when_a_test_fails_because_mutants_can_only_be_judged_against_a_green_suite
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:31:48.113Z'
id: FACT-NEG-3FC60457FD45514E
type: fact
---
The failure-side situation for REQ-AUTO-3FC60457FD45514E: A test fails in the dry run and Mutalog still starts running mutants against the failing suite.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
