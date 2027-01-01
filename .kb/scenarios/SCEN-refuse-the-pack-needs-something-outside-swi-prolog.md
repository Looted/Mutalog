---
title: The pack needs something outside SWI-Prolog 9.0
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:50:11.335Z'
expects: rejection
id: SCEN-refuse-the-pack-needs-something-outside-swi-prolog
type: scenario
---
Given the pack as installed with pack_install, when its requirements, loaded files and launcher are inspected, then nothing outside SWI-Prolog 9.0 or later is needed: no newer Prolog, no foreign library, no Node or npm.

## Context

Failure side of REQ-pack-needs-only-swi-prolog-9. Checked end to end by `e2e:pack_needs_only_swi_prolog` and `e2e:pack_has_no_node_dependency`.
