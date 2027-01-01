---
title: The controller must give up on a worker 10 seconds after the time limit of the mutant it runs.
status: open
firmness: firm
required_evidence: asserted
semantic_text: The controller must give up on a worker 10 seconds after the time limit of the mutant it runs.
semantic_source_field: semantic_text
semantic_clauses:
  - The controller must give up on a worker 10 seconds after the time limit of the mutant it runs.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:57:11.600Z'
text_ref: readme:README.md#L156
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 09c0373e368f60fd251589efccbf752175d7b9443e440a9cfc04dda357bfd6d1
semantic_inventory:
  - claim_key: CLAIM-DAEED58C4447BF99
    claim_text: The controller must give up on a worker 10 seconds after the time limit of the mutant it runs
    role: normative
    status: modeled
    span:
      start: 0
      end: 93
logic_claims:
  - CLAIM-DAEED58C4447BF99
id: REQ-controller-hard-limit-is-10-seconds-late
type: req
---
The controller must give up on a worker 10 seconds after the time limit of the mutant it runs.

## Context

The worker enforces each mutant's time limit itself, but code under test can catch that exception and loop on, so the controller enforces a second, hard limit. ADR-runner-two-level-time-limits records the decision.

## Why this changed

It replaces REQ-AUTO-A94EF4A2296AFF54, which said both when the controller gives up on a worker and what it does then. Piotr approved splitting requirements that mix two behaviours; this one keeps the 10 second margin, and REQ-controller-replaces-a-late-worker keeps what happens to the worker.

## Source

> 4. **Time limits.** Each mutant gets a limit of `timeout_factor` times its covering tests' dry-run time, plus `timeout_ms`. The worker enforces it with `call_with_time_limit/2`. Code under test can catch that exception and loop on, so the controller also enforces a hard limit 10 seconds later. It kills a worker that misses it and starts a fresh one.

Source: Mutalog README - README.md#L156
