---
title: Worker mutant tests
status: active
fact_kind: subject
subject_key: worker.mutant_tests
canonical_key: worker.mutant_tests
origin:
  kind: agent
  recorded_at: '2027-01-01T09:55:42.427Z'
id: FACT-SUBJECT-worker-mutant-tests
type: fact
---
The tests a worker runs against one applied mutant: the list `covering_tests/3` in prolog/mutalog/run.pl gives it, and `run_mutant_tests/5` in prolog/mutalog/worker.pl runs it in order. Not the dry run (runner.dry_run), which runs the whole suite once.