---
title: A crashing mutant is retried more often than retries allows
status: deprecated
fact_kind: property_value
subject_key: scheduler.retry_a_mutant
property_key: retry_a_mutant_that_crashes_its_worker_on_a_fresh_worker_up_to_retries_times
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:32:05.544Z'
id: FACT-NEG-8FA9AE813FAC53CA
type: fact
---
The failure-side situation for REQ-AUTO-8FA9AE813FAC53CA: A mutant that crashes its worker every time is retried on fresh workers more times than the retries setting allows.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
