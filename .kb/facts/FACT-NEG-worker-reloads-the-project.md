---
title: A worker loads the project again for each mutant
status: active
fact_kind: property_value
subject_key: worker.project_load
property_key: once_per_worker
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:58:22.377Z'
id: FACT-NEG-worker-reloads-the-project
type: fact
---
The failure-side situation for REQ-worker-loads-the-project-once: a worker loads the project's tests again for every mutant it runs, so each mutant pays the load cost.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.