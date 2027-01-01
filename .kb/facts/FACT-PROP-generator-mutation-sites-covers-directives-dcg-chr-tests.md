---
title: Covers directives, DCG, CHR or tests (forbidden)
status: active
fact_kind: property_value
subject_key: generator.mutation_sites
property_key: covers_directives_dcg_chr_tests
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-BCB6D058CA9DF4C5
claim_text: Generator must not mutate directives, DCG rules, CHR rules or anything inside begin_tests/end_tests.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:01:52.399Z'
polarity: forbid
id: FACT-PROP-generator-mutation-sites-covers-directives-dcg-chr-tests
type: fact
---
Mutalog generates no mutant inside a directive, a DCG rule, a CHR rule or a begin_tests/end_tests block.