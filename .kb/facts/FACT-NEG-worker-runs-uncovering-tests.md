---
title: A mutant runs tests that never entered its clause
status: active
fact_kind: property_value
subject_key: worker.mutant_tests
property_key: covering_only
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:45.398Z'
id: FACT-NEG-worker-runs-uncovering-tests
type: fact
---
The failure-side situation for REQ-worker-runs-only-covering-tests: the worker runs tests against a mutant that never entered the mutated clause in the dry run.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.