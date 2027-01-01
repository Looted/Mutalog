---
title: A project without mutalog.config.pl cannot run
status: active
fact_kind: property_value
subject_key: config.file
property_key: optional
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:54:45.389Z'
id: FACT-NEG-config-file-required
type: fact
---
The failure-side situation for REQ-config-file-is-optional: Mutalog refuses to list or run mutants in a project root that has no mutalog.config.pl, or ignores the file when it is there.

Its rejection scenario assumes this situation, and the end-to-end test that verifies the scenario checks that Mutalog does not let it happen.