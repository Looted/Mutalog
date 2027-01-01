---
title: A dropped clause still answers calls after the mutant loads
status: deprecated
fact_kind: property_value
subject_key: worker.drop_stale_clauses
property_key: dropped_clauses_stop_answering_after_reload
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:36:20.526Z'
id: FACT-NEG-DROPPED-CLAUSES-STOP-ANSWERING
type: fact
---
The failure-side situation for REQ-dropped-clauses-stop-answering: A clause_drop mutant is loaded, but the clause it drops is still in the database and still answers calls, so the mutant is not the program it claims to be.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
