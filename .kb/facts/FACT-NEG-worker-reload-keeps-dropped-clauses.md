---
title: A dropped clause still answers calls after the mutant loads
status: active
fact_kind: property_value
subject_key: worker.reload
property_key: drops_stale_clauses
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:03:12.156Z'
id: FACT-NEG-worker-reload-keeps-dropped-clauses
type: fact
---
The failure-side situation for REQ-dropped-clauses-stop-answering: A clause_drop mutant is loaded, but the clause it drops is still in the database and still answers calls, so the mutant is not the program it claims to be.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.