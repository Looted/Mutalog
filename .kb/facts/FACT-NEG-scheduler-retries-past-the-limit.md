---
title: A crashing mutant is retried more often than retries allows
status: active
fact_kind: property_value
subject_key: scheduler.retries
property_key: crash_retried_on_fresh_worker
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:53.988Z'
id: FACT-NEG-scheduler-retries-past-the-limit
type: fact
---
The failure-side situation for REQ-AUTO-8FA9AE813FAC53CA: A mutant that crashes its worker every time is retried on fresh workers more times than the retries setting allows.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.