---
title: Runs nothing = true
status: active
fact_kind: property_value
subject_key: cli.list
property_key: runs_nothing
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-3B1373087E65C4C3
claim_text: CLI must print the mutants without running anything for mutalog list.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:41.761Z'
polarity: require
id: FACT-PROP-cli-list-runs-nothing
type: fact
---
mutalog list prints the mutants without running the dry run or any test.