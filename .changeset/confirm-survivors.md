---
"mutalog": patch
---

Report a mutant as survived only after it survives on a fresh worker.
A worker runs many mutants, and an earlier mutant could leave state
behind that reloading the file does not undo, such as a global
variable, a flag or a library loaded into module `system`. That state
could make a later mutant's tests pass, so the mutant was reported as
survived although the tests kill it. A mutant that survives on a worker
that has already run another mutant is now run again on a fresh worker,
and that result is reported. This costs one worker start per such
survivor.
