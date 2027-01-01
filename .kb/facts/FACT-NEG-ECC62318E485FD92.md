---
title: A mutant runs tests that never entered the mutated clause
status: deprecated
fact_kind: property_value
subject_key: runner.worker
property_key: run_only_the_tests_that_entered_the_mutated_clause_and_stop_at_the_first_failure
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:32:25.879Z'
id: FACT-NEG-ECC62318E485FD92
type: fact
---
The failure-side situation for REQ-AUTO-ECC62318E485FD92: The worker runs tests for a mutant that never entered its clause in the dry run, or keeps running tests after the first failure.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
