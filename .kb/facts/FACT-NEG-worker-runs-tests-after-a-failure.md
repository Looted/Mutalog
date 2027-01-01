---
title: A mutant runs its remaining tests after one fails
status: active
fact_kind: property_value
subject_key: worker.mutant_tests
property_key: stops_at_first_failure
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:51.384Z'
id: FACT-NEG-worker-runs-tests-after-a-failure
type: fact
---
The failure-side situation for REQ-worker-stops-at-the-first-failing-test: the worker keeps running a mutant's remaining covering tests after one of them has failed.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.