---
title: Runs only chosen = true
status: active
fact_kind: property_value
subject_key: cli.only
property_key: runs_only_chosen
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-B8519BAF27E072FA
claim_text: CLI must re-run only the chosen mutants when given mutalog run --only with their ids.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:02:02.499Z'
polarity: require
id: FACT-PROP-cli-only-runs-only-chosen
type: fact
---
mutalog run --only with mutant ids runs those mutants and no others.