---
title: Scheduler retries
status: active
fact_kind: subject
subject_key: scheduler.retries
canonical_key: scheduler.retries
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:50.296Z'
id: FACT-SUBJECT-scheduler-retries
type: fact
---
How the scheduler retries a mutant that crashed its worker: `attempt/10` and `retryable/1` in prolog/mutalog/run.pl try it again on a fresh worker up to `retries` more times (default 1). Timeouts are not retried. Not controller.hard_limit, which replaces a worker that ran too long.