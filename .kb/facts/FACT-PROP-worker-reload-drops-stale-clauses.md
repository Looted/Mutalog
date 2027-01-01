---
title: Drops stale clauses = true
status: active
fact_kind: property_value
subject_key: worker.reload
property_key: drops_stale_clauses
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-EDA5C7082929B5CE
claim_text: A clause that a mutant drops must not answer calls once the mutant is loaded.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:03:09.376Z'
id: FACT-PROP-worker-reload-drops-stale-clauses
type: fact
---
After a mutant is loaded, a clause the mutant dropped no longer answers calls.