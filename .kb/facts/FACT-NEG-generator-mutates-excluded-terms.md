---
title: A directive, DCG rule, CHR rule or test is mutated
status: active
fact_kind: property_value
subject_key: generator.mutation_sites
property_key: covers_directives_dcg_chr_tests
operator: eq
value_type: bool
value_bool: true
origin:
  kind: agent
  recorded_at: '2027-01-01T10:01:55.128Z'
id: FACT-NEG-generator-mutates-excluded-terms
type: fact
---
The failure-side situation for REQ-AUTO-F237B3AAC9F552A2: Mutalog generates a mutant inside a directive, a DCG rule, a CHR rule or a begin_tests/end_tests block.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.