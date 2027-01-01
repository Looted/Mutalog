---
title: Scheduler Start Limits First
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
subject_key: scheduler.start_limits_first
canonical_key: scheduler.start_limits_first
claim_key: CLAIM-CBCB1609BBA891D5
claim_text: Scheduler must start the mutants with the longest limits first.
origin:
  kind: agent
  recorded_at: '2026-10-29T16:05:34.811Z'
id: FACT-SUBJECT-9B8ACA1DAC3D204A
type: fact
---
The order in which the worker pool starts mutants: longest time limit first, so a slow mutant does not leave the other workers idle at the end. Results are still reported in source order.