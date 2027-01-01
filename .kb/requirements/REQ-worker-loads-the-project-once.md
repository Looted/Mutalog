---
title: Each worker must load the project once and reuse it for every mutant it runs until worker_reuse replaces it.
status: open
firmness: firm
required_evidence: asserted
semantic_text: Each worker must load the project once and reuse it for every mutant it runs until worker_reuse replaces it.
semantic_source_field: semantic_text
semantic_clauses:
  - Each worker must load the project once and reuse it for every mutant it runs until worker_reuse replaces it.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:58:26.082Z'
text_ref: plan:running-mutants/in-process-or-subprocess
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 1d556b6008de594ed73e450b0a8fbe352ce2cddf3a35cb120ada79e2c6a4acd2
semantic_inventory:
  - claim_key: CLAIM-90D1E14940FA5728
    claim_text: Each worker must load the project once and reuse it for every mutant it runs until worker_reuse replaces it
    role: normative
    status: modeled
    span:
      start: 0
      end: 107
logic_claims:
  - CLAIM-90D1E14940FA5728
id: REQ-worker-loads-the-project-once
type: req
---
Each worker must load the project once and reuse it for every mutant it runs until worker_reuse replaces it.

## Context

Loading a project's tests can take longer than running one mutant, so the load is paid once per worker, not once per mutant. `worker_reuse(N)` replaces a worker after N mutants, which bounds how much state tests can leak; its default 0 never does.

## Why this changed

It replaces REQ-AUTO-43894D6940BD6965, which said both that mutants run in child processes and that each worker loads the project once. Piotr approved splitting requirements that mix two behaviours; this one keeps the load, and REQ-mutants-run-in-child-processes keeps the processes. The end-to-end test `e2e:worker_loads_the_project_once` was added for it, because no test checked this before.

## Source

> The first draft uses child processes and pays the load cost once per worker, not once per mutant.

Source: design plan - Running mutants, in process or subprocess
