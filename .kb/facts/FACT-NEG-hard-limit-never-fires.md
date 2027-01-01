---
title: Code that swallows the time limit keeps its worker past the hard limit
status: active
fact_kind: property_value
subject_key: controller.hard_limit
property_key: stops_late_worker
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:07.914Z'
id: FACT-NEG-hard-limit-never-fires
type: fact
---
The failure-side situation for REQ-controller-hard-limit-is-10-seconds-late: a mutant catches the worker's own time limit and keeps running, and the controller keeps waiting on that worker past the hard limit.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.