---
title: Worker Drop Stale Clauses
status: deprecated
text_ref: mcp://kibi/model-requirement
tags:
  - strict-modeling
  - confidence:0.80
  - confidence-band:medium
  - provenance:mcp-kibi-model-requirement
  - lane:strict
  - fact:subject
fact_kind: subject
subject_key: worker.drop_stale_clauses
canonical_key: worker.drop_stale_clauses
claim_key: CLAIM-EDA5C7082929B5CE
claim_text: A clause that a mutant drops must not answer calls once the mutant is loaded.
origin:
  kind: agent
  recorded_at: '2026-10-29T19:06:25.854Z'
id: FACT-SUBJECT-4B7EAF99301B76CE
type: fact
---
Removing the clauses a mutant drops from the running worker, so that a clause absent from the spliced source no longer answers calls once the mutant is loaded. Part of worker.reload.