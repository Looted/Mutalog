---
title: The run goes on to the mutants after a test fails in the dry run
status: active
fact_kind: property_value
subject_key: runner.dry_run
property_key: stops_on_failing_test
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:01:01.679Z'
id: FACT-NEG-dry-run-goes-on-after-a-failing-test
type: fact
---
The failure-side situation for REQ-AUTO-3FC60457FD45514E: a test fails in the dry run and Mutalog still starts running mutants against the failing suite.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.