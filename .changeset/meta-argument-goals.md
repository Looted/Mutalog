---
"mutalog": minor
---

Mutate goals inside more meta-predicate arguments. Until now only a
fixed list of meta-predicates was searched for goals, so goals passed to
others were never mutated. Now Mutalog also mutates:

- the goal arguments of every built-in that declares one, such as
  `with_mutex/2`, `thread_signal/2`, `catch_with_backtrace/3`,
  `findnsols/4`, `freeze/2` and `call_cleanup/3`;
- the goal under `Var^` in `setof/3`, `bagof/3` and `aggregate/3,4`;
- lambda bodies (`[X]>>Goal`, `\X^Goal`, `Free/Lambda`) passed to
  `maplist`, `foldl`, `include`, `exclude`, `partition` and `convlist`;
- the goal arguments of the mutated file's own `:- meta_predicate`
  declarations, and `rdf_transaction/1-3`.

A project's mutant count goes up, and code that was never mutated
before can now produce survivors.
