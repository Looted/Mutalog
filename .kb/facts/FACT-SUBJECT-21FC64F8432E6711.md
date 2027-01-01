---
title: Worker Reload Same Export Names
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
subject_key: worker.reload_same_export_names
canonical_key: worker.reload_same_export_names
claim_key: CLAIM-85AB7ED762423402
claim_text: Mutants of two mutated modules that export the same name must load.
origin:
  kind: agent
  recorded_at: '2026-10-29T19:06:13.637Z'
id: FACT-SUBJECT-21FC64F8432E6711
type: fact
---
Loading mutants of two mutated modules that export a predicate with the same name, in one worker process. Part of worker.reload; distinct from run.imported_module_mutants, which is about a module another module imports.