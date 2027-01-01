---
title: Generator mutation sites
status: active
fact_kind: subject
subject_key: generator.mutation_sites
canonical_key: generator.mutation_sites
origin:
  kind: agent
  recorded_at: '2027-01-01T10:01:51.483Z'
id: FACT-SUBJECT-generator-mutation-sites
type: fact
---
The clauses and goals the generator offers to the operators as places to mutate, after the reader (`directive/1`, `test_block_state/3` in prolog/mutalog/reader.pl) leaves out directives, DCG rules, CHR rules and begin_tests/end_tests blocks. Not the operators themselves (config.default_operators).