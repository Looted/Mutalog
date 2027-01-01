---
title: CLI only option
status: active
fact_kind: subject
subject_key: cli.only
canonical_key: cli.only
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:01.576Z'
id: FACT-SUBJECT-cli-only
type: fact
---
The `--only ID,...` option of `mutalog run`, handled by `select_only/3` in prolog/mutalog/run.pl: it re-runs the named mutants and errors on ids it does not find. Not ignore_mutants, which leaves mutants out.