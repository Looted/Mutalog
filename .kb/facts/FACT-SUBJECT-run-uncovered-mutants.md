---
title: Run uncovered mutants
status: active
fact_kind: subject
subject_key: run.uncovered_mutants
canonical_key: run.uncovered_mutants
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:11.094Z'
id: FACT-SUBJECT-run-uncovered-mutants
type: fact
---
Mutants whose clause no test entered in the dry run. `plan_mutant/7` in prolog/mutalog/run.pl settles them as no coverage instead of sending them to a worker. Not worker.mutant_tests, the tests run against covered mutants.