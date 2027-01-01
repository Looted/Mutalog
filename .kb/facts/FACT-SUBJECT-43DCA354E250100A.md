---
title: Scheduler Retry A Mutant
status: deprecated
text_ref: readme:README.md#L136
tags:
  - strict-modeling
  - confidence:0.90
  - confidence-band:high
  - provenance:readme-readme-md-l136
  - lane:strict
  - fact:subject
fact_kind: subject
subject_key: scheduler.retry_a_mutant
canonical_key: scheduler.retry_a_mutant
claim_key: CLAIM-12166E6F004544B7
claim_text: Scheduler must retry a mutant that crashes its worker on a fresh worker up to retries times.
origin:
  kind: agent
  recorded_at: '2026-10-29T16:05:34.288Z'
id: FACT-SUBJECT-43DCA354E250100A
type: fact
---
The retry of a mutant whose worker crashed, on a fresh worker, up to `retries` times. Timeouts are not retried, because a timeout already counts as detected.