---
title: The controller must kill a worker that misses the hard limit, report its mutant as a timeout and start a fresh worker for the mutants left.
status: open
firmness: firm
required_evidence: asserted
semantic_text: The controller must kill a worker that misses the hard limit, report its mutant as a timeout and start a fresh worker for the mutants left.
semantic_source_field: semantic_text
semantic_clauses:
  - The controller must kill a worker that misses the hard limit, report its mutant as a timeout and start a fresh worker for the mutants left.
origin:
  kind: human
  ref: 'Piotr, 2027-01-01, project chat: "1-3 is fine", approving: "3. Split 9 rules that each mix two behaviours, and shorten the sentence-long names."'
  approved_by: Piotr Franczyk
  recorded_at: '2027-01-01T09:57:21.482Z'
text_ref: readme:README.md#L156
semantic_inventory_version: kibi.semantic-inventory.v1
semantic_source_hash: 120429a726dad21272f4a68282d4777fa2e8f77c585e540692a5014c56e03956
semantic_inventory:
  - claim_key: CLAIM-3B6A5031BDF50121
    claim_text: The controller must kill a worker that misses the hard limit, report its mutant as a timeout and start a fresh worker for the mutants left
    role: normative
    status: modeled
    span:
      start: 0
      end: 138
logic_claims:
  - CLAIM-3B6A5031BDF50121
id: REQ-controller-replaces-a-late-worker
type: req
---
The controller must kill a worker that misses the hard limit, report its mutant as a timeout and start a fresh worker for the mutants left.

## Context

A worker stuck in a mutant that swallowed the time limit can never take another job, so without a fresh worker the remaining mutants would not run. ADR-runner-two-level-time-limits records the decision.

## Why this changed

It replaces REQ-AUTO-A94EF4A2296AFF54, which said both when the controller gives up on a worker and what it does then. Piotr approved splitting requirements that mix two behaviours; this one keeps what happens to the worker, and REQ-controller-hard-limit-is-10-seconds-late keeps when. The end-to-end test `e2e:hard_limit_replaces_the_worker` was added for it, because the existing test ran only one mutant.

## Source

> 4. **Time limits.** Each mutant gets a limit of `timeout_factor` times its covering tests' dry-run time, plus `timeout_ms`. The worker enforces it with `call_with_time_limit/2`. Code under test can catch that exception and loop on, so the controller also enforces a hard limit 10 seconds later. It kills a worker that misses it and starts a fresh one.

Source: Mutalog README - README.md#L156
