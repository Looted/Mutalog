---
title: Run exit code
status: active
fact_kind: subject
subject_key: run.exit_code
canonical_key: run.exit_code
origin:
  kind: agent
  recorded_at: '2027-01-01T09:48:53.078Z'
id: FACT-SUBJECT-run-exit-code
type: fact
---
The exit status of `mutalog run`, set by `run_code/2` in prolog/mutalog.pl: 0 when the run meets its thresholds, 1 when the break threshold is not met or most mutants did not load. Distinct from run.mutation_score, the number the break threshold is compared with.