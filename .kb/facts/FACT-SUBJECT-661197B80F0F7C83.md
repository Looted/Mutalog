---
title: Reporter Fail Mostly Compile Errors
status: deprecated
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
subject_key: reporter.fail_mostly_compile_errors
canonical_key: reporter.fail_mostly_compile_errors
claim_key: CLAIM-569809DA0708FEE7
claim_text: A run in which more than half of the mutants do not load must exit with 1 when the break threshold is above 0.
origin:
  kind: agent
  recorded_at: '2026-10-29T19:06:19.875Z'
id: FACT-SUBJECT-661197B80F0F7C83
type: fact
---
The rule that `mutalog run` exits with 1 when the break threshold is above 0 and more than half of the mutants did not load. Distinct from reporter.exit_with_status_1, which is about a score below the break threshold.