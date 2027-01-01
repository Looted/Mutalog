---
title: Crash retried on fresh worker = true
status: active
fact_kind: property_value
subject_key: scheduler.retries
property_key: crash_retried_on_fresh_worker
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-12166E6F004544B7
claim_text: Scheduler must retry a mutant that crashes its worker on a fresh worker up to retries times.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:51.221Z'
polarity: require
id: FACT-PROP-scheduler-retries-crash-retried-on-fresh-worker
type: fact
---
A mutant that crashes its worker is tried again on a fresh worker, up to retries more times.