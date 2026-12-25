---
title: e2e:mutates_goals_inside_meta_arguments
status: active
verification_scope: end_to_end
verification_perspective: consumer
proof_contract:
  version: kibi.proof-contract.v1
  integration: unit
  required_proofs:
    - symbol_id: SYM-test-e2e-mutates-goals-inside-meta-arguments
      target: default
  success_policy: all_required_first_attempt
origin:
  kind: agent
  recorded_at: '2026-12-25T01:12:27.864Z'
id: TEST-e2e-mutates-goals-inside-meta-arguments
type: test
---
Runs `bin/mutalog list` and `run` on a project whose goals sit under Var^ in setof/3, in with_mutex/2, in a maplist lambda and in an argument of the file's own meta_predicate declaration, and checks each gets a goal_fail mutant that its test kills.
