---
title: mutalog list runs tests
status: active
fact_kind: property_value
subject_key: cli.list
property_key: runs_nothing
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:44.517Z'
id: FACT-NEG-cli-list-runs-tests
type: fact
---
The failure-side situation for REQ-AUTO-5245DE11724348A5: mutalog list runs the dry run or a test while printing the mutants.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.