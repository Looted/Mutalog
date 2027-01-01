---
title: Mutants of two modules that export the same name fail to load
status: active
fact_kind: property_value
subject_key: worker.reload
property_key: same_export_names_load
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:03:03.444Z'
id: FACT-NEG-worker-reload-same-export-names-clash
type: fact
---
The failure-side situation for REQ-same-export-names-load: Two mutated modules export the same name, and the mutants of the second one are reported as compile errors because the reload clashes in the worker module.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.