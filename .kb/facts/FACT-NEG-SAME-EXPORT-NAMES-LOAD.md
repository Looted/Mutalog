---
title: Mutants of two modules that export the same name fail to load
status: deprecated
fact_kind: property_value
subject_key: worker.reload_same_export_names
property_key: loads_mutants_of_modules_exporting_the_same_name
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:36:55.121Z'
id: FACT-NEG-SAME-EXPORT-NAMES-LOAD
type: fact
---
The failure-side situation for REQ-same-export-names-load: Two mutated modules export the same name, and the mutants of the second one are reported as compile errors because the reload clashes in the worker module.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
