---
title: A mutant no test covers is run anyway
status: active
fact_kind: property_value
subject_key: run.uncovered_mutants
property_key: settled_without_running
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:14.950Z'
id: FACT-NEG-run-runs-uncovered-mutants
type: fact
---
The failure-side situation for REQ-AUTO-4D6793556060D2C3: A mutant whose clause no test entered in the dry run is sent to a worker instead of being settled as no coverage.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.