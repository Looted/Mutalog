---
title: A worker loads the project again for each mutant
status: active
fact_kind: property_value
subject_key: worker.project_load
property_key: extra_loads
operator: gt
value_type: int
value_int: 0
origin:
  kind: agent
  recorded_at: '2027-01-01T10:08:57.376Z'
id: FACT-NEG-worker-project-extra-loads
type: fact
---
The failure-side situation for REQ-worker-loads-the-project-once: a worker loads the project's tests again for every mutant it runs, so each mutant pays the load cost.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.