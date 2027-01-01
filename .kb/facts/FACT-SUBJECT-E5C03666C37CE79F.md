---
title: Cli Re Run Chosen Mutants
status: deprecated
text_ref: readme:README.md#L45
tags:
  - strict-modeling
  - confidence:0.90
  - confidence-band:high
  - provenance:readme-readme-md-l45
  - lane:strict
  - fact:subject
fact_kind: subject
subject_key: cli.re_run_chosen_mutants
canonical_key: cli.re_run_chosen_mutants
claim_key: CLAIM-B8519BAF27E072FA
claim_text: CLI must re-run only the chosen mutants when given mutalog run --only with their ids.
origin:
  kind: agent
  recorded_at: '2026-10-29T16:05:36.287Z'
id: FACT-SUBJECT-E5C03666C37CE79F
type: fact
---
The `mutalog run --only ID...` option, which re-runs only the mutants with the given ids and stops with an error naming any id it does not find.