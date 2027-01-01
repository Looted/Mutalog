---
title: A worker that misses the hard limit is not replaced
status: active
fact_kind: property_value
subject_key: controller.hard_limit
property_key: replaces_late_worker
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:17.938Z'
id: FACT-NEG-late-worker-not-replaced
type: fact
---
The failure-side situation for REQ-controller-replaces-a-late-worker: the controller gives up on a worker past the hard limit but starts no fresh worker, so the mutants after it never run.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.