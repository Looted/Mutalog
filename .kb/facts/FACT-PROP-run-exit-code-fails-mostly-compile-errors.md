---
title: Fails mostly compile errors = true
status: active
fact_kind: property_value
subject_key: run.exit_code
property_key: fails_mostly_compile_errors
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-569809DA0708FEE7
claim_text: A run in which more than half of the mutants do not load must exit with 1 when the break threshold is above 0.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:21.618Z'
id: FACT-PROP-run-exit-code-fails-mostly-compile-errors
type: fact
---
A run in which more than half of the mutants do not load exits with 1 when the break threshold is above 0.