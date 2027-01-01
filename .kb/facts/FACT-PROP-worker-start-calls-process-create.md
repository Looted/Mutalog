---
title: Calls includes process_create/3
fact_kind: property_value
subject_key: client.worker
property_key: calls
operator: includes
value_type: set
value_set:
  - process_create/3
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:58:14.962Z'
claim_key: CLAIM-674EBE935F0CFE63
claim_text: The runner must run mutants in child swipl processes, not threads
id: FACT-PROP-worker-start-calls-process-create
type: fact
---
`worker_start/3` in prolog/mutalog/client.pl calls `process_create/3` to start each worker as a child swipl.