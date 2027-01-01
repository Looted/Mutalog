---
title: Margin Seconds = 10
fact_kind: property_value
subject_key: controller.hard_limit
property_key: margin_seconds
operator: eq
value_type: int
value_int: 10
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:57:10.665Z'
claim_key: CLAIM-DAEED58C4447BF99
claim_text: The controller must give up on a worker 10 seconds after the time limit of the mutant it runs
id: FACT-PROP-hard-limit-margin-10
type: fact
---
`hard_limit_margin/1` in prolog/mutalog/run.pl is 10: the controller waits 10 seconds past a mutant's time limit.