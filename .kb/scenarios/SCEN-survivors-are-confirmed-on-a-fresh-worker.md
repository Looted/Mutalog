---
title: Survivors are confirmed on a fresh worker
status: active
origin:
  kind: agent
  recorded_at: '2026-12-25T13:33:35.887Z'
id: SCEN-survivors-are-confirmed-on-a-fresh-worker
type: scenario
---
Given a project run with one worker, when a mutant survives on a worker that has already run another mutant, then it is run again on a fresh worker and the fresh result is reported.

## Context

Checked by `e2e:survivor_is_confirmed_on_a_fresh_worker`.
