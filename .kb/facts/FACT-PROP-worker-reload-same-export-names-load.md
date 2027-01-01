---
title: Same export names load = true
status: active
fact_kind: property_value
subject_key: worker.reload
property_key: same_export_names_load
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-85AB7ED762423402
claim_text: Mutants of two mutated modules that export the same name must load.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:03:00.613Z'
id: FACT-PROP-worker-reload-same-export-names-load
type: fact
---
Mutants of two mutated modules that export the same name load without a clash.