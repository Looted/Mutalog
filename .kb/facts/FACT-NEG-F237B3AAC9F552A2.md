---
title: A directive, DCG rule, CHR rule or test is mutated
status: deprecated
fact_kind: property_value
subject_key: generator.mutate_chr_rules
property_key: mutate_directives_dcg_rules_chr_rules_or_anything_inside_begin_tests_end_tests
operator: eq
value_type: bool
value_bool: true
origin:
  kind: agent
  recorded_at: '2026-11-02T11:32:29.218Z'
id: FACT-NEG-F237B3AAC9F552A2
type: fact
---
The failure-side situation for REQ-AUTO-F237B3AAC9F552A2: Mutalog generates a mutant inside a directive, a DCG rule, a CHR rule or a begin_tests/end_tests block.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
