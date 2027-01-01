---
title: The HTML report needs network access
status: active
fact_kind: property_value
subject_key: report.html
property_key: self_contained
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:34.350Z'
id: FACT-NEG-report-html-needs-network
type: fact
---
The failure-side situation for REQ-AUTO-CB32BF7DBFE62DAA: mutation.html loads a script, style or font from the network, so it does not render offline.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.