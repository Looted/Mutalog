---
title: Runner Worker
status: deprecated
text_ref: readme:README.md#L134
tags:
  - strict-modeling
  - confidence:0.90
  - confidence-band:high
  - provenance:readme-readme-md-l134
  - lane:strict
  - fact:subject
fact_kind: subject
subject_key: runner.worker
canonical_key: runner.worker
claim_key: CLAIM-90E269E00267D41E
claim_text: Worker must apply each mutant by reloading its file from the source text with the replacement spliced in.
origin:
  kind: agent
  recorded_at: '2026-10-29T16:05:32.157Z'
id: FACT-SUBJECT-D09673A8E82A904D
type: fact
---
A worker: a child `swipl` process that loads the project once, then applies and tests mutants one after another for the controller. Distinct from worker.reload, which is the way it applies one mutant, and from client.worker, the controller-side process handling.