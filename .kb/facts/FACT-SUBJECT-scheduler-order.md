---
title: Scheduler order
status: active
fact_kind: subject
subject_key: scheduler.order
canonical_key: scheduler.order
origin:
  kind: agent
  recorded_at: '2027-01-01T10:04:16.892Z'
id: FACT-SUBJECT-scheduler-order
type: fact
---
The order in which the scheduler hands mutants to workers: `schedule/2` in prolog/mutalog/run.pl starts the longest time limits first, so a slow mutant does not leave the other workers idle at the end. Results are still reported in source order.