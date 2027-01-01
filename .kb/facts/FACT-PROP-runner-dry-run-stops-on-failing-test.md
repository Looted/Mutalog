---
title: Stops on failing test = true
status: active
fact_kind: property_value
subject_key: runner.dry_run
property_key: stops_on_failing_test
operator: eq
value_type: bool
value_bool: true
claim_key: CLAIM-88EB1C6599EE5F14
claim_text: Dry run must stop the run when a test fails, because mutants can only be judged against a green suite.
origin:
  kind: agent
  recorded_at: '2027-01-01T10:00:58.917Z'
polarity: require
id: FACT-PROP-runner-dry-run-stops-on-failing-test
type: fact
---
A test that fails in the dry run stops the run before any mutant runs.