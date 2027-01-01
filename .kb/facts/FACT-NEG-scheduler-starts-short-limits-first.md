---
title: A mutant with a short limit starts before one with a longer limit
status: active
fact_kind: property_value
subject_key: scheduler.order
property_key: longest_limit_first
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:04:20.446Z'
id: FACT-NEG-scheduler-starts-short-limits-first
type: fact
---
The failure-side situation for REQ-AUTO-C6895C0B44964BBF: The scheduler starts mutants in the order they are listed, so a mutant with a short time limit starts before one with a longer limit.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.