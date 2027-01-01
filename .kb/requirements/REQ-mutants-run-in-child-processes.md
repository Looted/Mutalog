---
title: The runner must run mutants in child swipl processes, not threads.
status: open
firmness: firm
required_evidence: asserted
semantic_text: The runner must run mutants in child swipl processes, not threads.
semantic_source_field: semantic_text
semantic_clauses:
  - The runner must run mutants in child swipl processes, not threads.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:58:16.016Z'
text_ref: plan:running-mutants/in-process-or-subprocess
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: fa435dc264388dc7c93e2450144c054441a483afeb197848737e6d5721a28e12
semantic_inventory:
  - claim_key: CLAIM-674EBE935F0CFE63
    claim_text: The runner must run mutants in child swipl processes, not threads
    role: normative
    status: modeled
    span:
      start: 0
      end: 65
logic_claims:
  - CLAIM-674EBE935F0CFE63
id: REQ-mutants-run-in-child-processes
type: req
---
The runner must run mutants in child swipl processes, not threads.

## Context

A mutant can crash, halt or corrupt the process it runs in; in a child process that ends only one worker, not the run. ADR-runner-child-process-workers records the decision.

## Why this changed

It replaces REQ-AUTO-43894D6940BD6965, which said both that mutants run in child processes and that each worker loads the project once. Piotr approved splitting requirements that mix two behaviours; this one keeps the processes, and REQ-worker-loads-the-project-once keeps how often a worker loads the project.

## Source

> The first draft uses child processes and pays the load cost once per worker, not once per mutant.

Source: design plan - Running mutants, in process or subprocess
