---
title: mutalog run --only also runs mutants that were not chosen
status: active
fact_kind: property_value
subject_key: cli.only
property_key: runs_only_chosen
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:05.244Z'
id: FACT-NEG-cli-only-runs-other-mutants
type: fact
---
The failure-side situation for REQ-AUTO-5C0604494F0458D4: Given mutalog run --only with some mutant ids, Mutalog also runs mutants whose ids were not given.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.