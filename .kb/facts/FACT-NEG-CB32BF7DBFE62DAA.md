---
title: The HTML report needs network access
status: deprecated
fact_kind: property_value
subject_key: reporter.write_mutation_html
property_key: write_mutation_html_as_one_self_contained_page_that_needs_no_network_access
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2026-11-02T11:32:19.498Z'
id: FACT-NEG-CB32BF7DBFE62DAA
type: fact
---
The failure-side situation for REQ-AUTO-CB32BF7DBFE62DAA: mutation.html loads a script, style or font from the network, so it does not render offline.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.
