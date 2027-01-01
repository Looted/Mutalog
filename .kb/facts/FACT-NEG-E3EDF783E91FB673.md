---
title: The pack needs Node
status: deprecated
fact_kind: property_value
subject_key: packaging.keep_node_dependency
property_key: keep_mutalog_pure_swi_prolog_with_no_node_dependency
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:32:22.755Z'
id: FACT-NEG-E3EDF783E91FB673
type: fact
---
The failure-side situation for REQ-AUTO-E3EDF783E91FB673: The installed pack needs Node or an npm package to run.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
