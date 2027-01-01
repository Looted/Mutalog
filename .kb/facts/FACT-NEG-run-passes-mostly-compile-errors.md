---
title: A run where most mutants do not load passes the break threshold
status: active
fact_kind: property_value
subject_key: run.exit_code
property_key: fails_mostly_compile_errors
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:24.476Z'
id: FACT-NEG-run-passes-mostly-compile-errors
type: fact
---
The failure-side situation for REQ-mostly-compile-errors-fail-break: More than half of the mutants fail to load, break is above 0, and the run still exits with status 0.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.