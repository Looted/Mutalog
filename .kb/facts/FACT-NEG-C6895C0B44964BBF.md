---
title: A mutant with a short limit starts before one with a longer limit
status: deprecated
fact_kind: property_value
subject_key: scheduler.start_limits_first
property_key: start_the_mutants_with_the_longest_limits_first
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:32:16.019Z'
id: FACT-NEG-C6895C0B44964BBF
type: fact
---
The failure-side situation for REQ-AUTO-C6895C0B44964BBF: The scheduler starts mutants in the order they are listed, so a mutant with a short time limit starts before one with a longer limit.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
