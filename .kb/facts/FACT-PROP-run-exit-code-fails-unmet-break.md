---
title: Fails unmet break = true
status: active
fact_kind: property_value
subject_key: run.exit_code
property_key: fails_unmet_break
operator: eq
value_type: bool
value_bool: true
origin:
  kind: agent
  recorded_at: '2027-01-01T09:48:57.244Z'
polarity: require
claim_key: CLAIM-F06B6F02C4841F94
claim_text: mutalog run must exit with 1 when the mutation score is below the break threshold, or when break is above 0 and no mutant was scored
id: FACT-PROP-run-exit-code-fails-unmet-break
type: fact
---
A run that does not meet a positive break threshold, by scoring below it or scoring no mutant, exits with status 1.