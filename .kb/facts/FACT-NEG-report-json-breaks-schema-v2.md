---
title: mutation.json does not follow schema version 2
status: active
fact_kind: property_value
subject_key: report.json
property_key: follows_schema_v2
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:03:45.879Z'
id: FACT-NEG-report-json-breaks-schema-v2
type: fact
---
The failure-side situation for REQ-AUTO-20DC4E062C4C1FC7: Mutalog writes a mutation.json that does not follow version 2 of the mutation-testing-report-schema, for example with a status the schema does not define.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.