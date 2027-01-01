---
title: A run that misses the break threshold exits with 0
status: active
fact_kind: property_value
subject_key: run.exit_code
property_key: fails_unmet_break
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:48:53.913Z'
id: FACT-NEG-run-exit-code-passes-unmet-break
type: fact
---
The failure-side situation for REQ-run-fails-an-unmet-break-threshold: a run whose score is below a positive break threshold, or that scored no mutant, exits with status 0.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.