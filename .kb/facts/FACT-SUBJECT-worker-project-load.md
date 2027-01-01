---
title: Worker project load
status: active
fact_kind: subject
subject_key: worker.project_load
canonical_key: worker.project_load
origin:
  kind: agent
  recorded_at: '2027-01-01T09:58:18.204Z'
id: FACT-SUBJECT-worker-project-load
type: fact
---
How often a worker loads the project's tests and load files: once, when `start_worker/2` in prolog/mutalog/run.pl sends it `init`, and again only when `recycle/6` replaces it under worker_reuse. Not the reload of the mutated file each mutant needs (worker.reload).