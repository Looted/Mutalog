---
title: A run where most mutants do not load passes the break threshold
status: deprecated
fact_kind: property_value
subject_key: reporter.fail_mostly_compile_errors
property_key: exits_1_when_most_mutants_do_not_load_and_break_is_above_0
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:36:24.183Z'
id: FACT-NEG-MOSTLY-COMPILE-ERRORS-FAIL-BREAK
type: fact
---
The failure-side situation for REQ-mostly-compile-errors-fail-break: More than half of the mutants fail to load, break is above 0, and the run still exits with status 0.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
