---
title: Optional = concurrency, ignore, ignore_mutants, load, mutate, operators, report_dir, reporters, retries, root, stack_limit, tests, thresholds, timeout_factor, timeout_ms, worker_reuse
fact_kind: property_value
subject_key: config.keys
property_key: optional
operator: eq
value_type: set
value_set:
  - concurrency
  - ignore
  - ignore_mutants
  - load
  - mutate
  - operators
  - report_dir
  - reporters
  - retries
  - root
  - stack_limit
  - tests
  - thresholds
  - timeout_factor
  - timeout_ms
  - worker_reuse
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:54:52.045Z'
claim_key: CLAIM-A670F373FF8DFA0B
claim_text: Every key of mutalog.config.pl must be optional, with a default Mutalog uses when the key is left out
id: FACT-PROP-config-keys-optional
type: fact
---
Every key `known_key/1` accepts in prolog/mutalog/config.pl has a default in `default_setting/2`.