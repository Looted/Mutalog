---
title: Stops at first failure = true
status: active
fact_kind: property_value
subject_key: worker.mutant_tests
property_key: stops_at_first_failure
operator: eq
value_type: bool
value_bool: true
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:54.028Z'
polarity: require
claim_key: CLAIM-277DC0D1D5AC9338
claim_text: The worker must stop running a mutant's tests at the first test that fails
id: FACT-PROP-worker-stops-at-first-failure
type: fact
---
The worker stops running a mutant's tests at the first one that fails.