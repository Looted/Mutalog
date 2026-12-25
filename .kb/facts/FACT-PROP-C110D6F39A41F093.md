---
title: Confirms Survivors On Fresh Worker = true
status: active
text_ref: mcp://kibi/model-requirement
tags:
  - strict-modeling
  - confidence:0.80
  - confidence-band:medium
  - provenance:mcp-kibi-model-requirement
  - lane:strict
  - fact:property_value
fact_kind: property_value
subject_key: run.survivor_confirmation
property_key: confirms_survivors_on_fresh_worker
canonical_key: mcp-kibi-model-requirement:run.survivor_confirmation:confirms_survivors_on_fresh_worker:eq:true
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-FF266C986703D20B
claim_text: Runner must report a mutant as survived only after it survives on a worker that has run no other mutant.
origin:
  kind: agent
  recorded_at: '2026-12-25T13:33:30.364Z'
id: FACT-PROP-C110D6F39A41F093
type: fact
---
The runner reruns a survivor from a used worker on a fresh worker and reports that result.
