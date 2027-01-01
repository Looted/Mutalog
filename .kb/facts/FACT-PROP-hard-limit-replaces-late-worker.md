---
title: Replaces late worker = true
status: active
fact_kind: property_value
subject_key: controller.hard_limit
property_key: replaces_late_worker
operator: eq
value_type: bool
value_bool: true
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:20.550Z'
polarity: require
claim_key: CLAIM-3B6A5031BDF50121
claim_text: The controller must kill a worker that misses the hard limit, report its mutant as a timeout and start a fresh worker for the mutants left
id: FACT-PROP-hard-limit-replaces-late-worker
type: fact
---
A worker that misses the hard limit is killed and replaced, and its mutant is reported as a timeout.