---
title: Extra loads = 0
status: active
fact_kind: property_value
subject_key: worker.project_load
property_key: extra_loads
operator: eq
value_type: int
value_int: 0
claim_key: CLAIM-90D1E14940FA5728
claim_text: Each worker must load the project once and reuse it for every mutant it runs until worker_reuse replaces it
origin:
  kind: agent
  recorded_at: '2027-01-01T10:08:54.739Z'
id: FACT-PROP-worker-project-extra-loads-0
type: fact
---
A worker loads the project's tests and load files once; it loads them again for no mutant it runs, until worker_reuse replaces it.