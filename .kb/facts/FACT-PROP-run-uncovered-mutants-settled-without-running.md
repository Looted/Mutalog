---
title: Settled without running = true
status: active
fact_kind: property_value
subject_key: run.uncovered_mutants
property_key: settled_without_running
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-F0944B43A5B1A1DE
claim_text: Runner must settle mutants with no covering test as no coverage without running anything.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:12.047Z'
polarity: require
id: FACT-PROP-run-uncovered-mutants-settled-without-running
type: fact
---
A mutant no test covers is reported as no coverage and never sent to a worker.