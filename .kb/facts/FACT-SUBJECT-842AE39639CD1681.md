---
title: Run Survivor Confirmation
status: active
text_ref: mcp://kibi/model-requirement
tags:
  - strict-modeling
  - confidence:0.80
  - confidence-band:medium
  - provenance:mcp-kibi-model-requirement
  - lane:strict
  - fact:subject
  - vocabulary:new-subject
fact_kind: subject
subject_key: run.survivor_confirmation
canonical_key: run.survivor_confirmation
claim_key: CLAIM-FF266C986703D20B
claim_text: Runner must report a mutant as survived only after it survives on a worker that has run no other mutant.
origin:
  kind: agent
  recorded_at: '2026-12-25T13:33:29.225Z'
id: FACT-SUBJECT-842AE39639CD1681
type: fact
---
Whether the runner trusts a survived result from a worker that already ran other mutants. A reused worker can carry state from an earlier mutant (global variables, flags, libraries loaded into module system) that no reload of the mutated file undoes. Part of run.pool; distinct from crash retries, which concern runtime errors.
