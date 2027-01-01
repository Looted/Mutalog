---
title: Once per worker = true
status: active
fact_kind: property_value
subject_key: worker.project_load
property_key: once_per_worker
operator: eq
value_type: bool
value_bool: true
origin:
  kind: agent
  recorded_at: '2027-01-01T09:58:25.144Z'
polarity: require
claim_key: CLAIM-90D1E14940FA5728
claim_text: Each worker must load the project once and reuse it for every mutant it runs until worker_reuse replaces it
id: FACT-PROP-worker-loads-project-once
type: fact
---
A worker loads the project once and reuses it for the mutants it runs.