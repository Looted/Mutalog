---
title: mutation.json does not follow schema version 2
status: deprecated
fact_kind: property_value
subject_key: reporter.write_version_2
property_key: write_mutation_json_in_the_open_mutation_testing_report_schema_format_schema_version_2
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:33:13.246Z'
id: FACT-NEG-20DC4E062C4C1FC7
type: fact
---
The failure-side situation for REQ-AUTO-20DC4E062C4C1FC7: Mutalog writes a mutation.json that does not follow version 2 of the mutation-testing-report-schema, for example with a status the schema does not define.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
