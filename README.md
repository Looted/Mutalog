<h1>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logo/mutalog-logo-dark.svg">
    <img src="assets/logo/mutalog-logo.svg" alt="Mutalog" height="64">
  </picture>
</h1>

[![Kibi requirement health](https://looted.github.io/Mutalog/kibi-report/badge.svg)](https://looted.github.io/Mutalog/kibi-report/)

Mutation testing for SWI-Prolog.

Mutalog makes small changes to your Prolog code, such as a flipped comparison, a removed cut or a dropped clause, and checks that your plunit tests notice. A change the tests do not notice is a *surviving mutant*: a behaviour no test pins down.

> **Status: released, see [CHANGELOG.md](CHANGELOG.md).** Mutalog generates mutants, runs your plunit tests against each one on parallel workers, and reports a mutation score in the terminal, as HTML and as JSON. See [Roadmap](#roadmap) for what is in it.

## Requirements

SWI-Prolog 9.0 or later. Mutalog has no dependencies outside the SWI-Prolog distribution.

## Install

As a pack:

```prolog
?- pack_install(mutalog).
```

Then, from your project root:

```sh
swipl mutalog run                     # SWI-Prolog 9.1.22 or later
swipl -g "use_module(library(mutalog))" -g mutalog:main -t 'halt(2)' -- run   # any 9.x
```

Or from a checkout, with no install:

```sh
git clone https://github.com/Looted/Mutalog.git
Mutalog/bin/mutalog run
```

The examples below use `mutalog` for whichever of these you use.

## Usage

Run from your project root:

```sh
mutalog run                                   # mutate, run the tests, report the score
mutalog run --only 'src/eval.pl:42:9:compare:1'   # re-run chosen mutants while fixing tests
mutalog dry-run                               # run the suite once: per-test times and coverage
mutalog list                                  # print the mutants without running anything
mutalog list --format json --check            # machine-readable; verify every mutant re-reads
```

Every command takes `--mutate GLOB` and `--tests GLOB` (both repeatable), `--operators a,b`, `--timeout-ms N`, `--config FILE` and `--root DIR`. `run` also takes `-c N` or `--concurrency N` for the number of workers, `--reporters a,b` to pick the outputs, and `--verbose` to show the project's own output.

`mutalog run` prints each mutant as it finishes, then the survivors with their source change, and a summary:

```
Survived (12):
  src/calc.pl:16:18:compare:1
      X >= Y  ->  X > Y
      covered by 1 test(s)

File                                       Score  Killed   Surv. Timeout No cov.  Errors
src/calc.pl                                67.3%      35      12       2       6       0

Mutation score: 67.3% (covered code: 75.5%)
```

It also writes two report files to `reports/mutation/`:

- `mutation.html` is one self-contained page with no network access. It shows the score per file and the source with every mutant marked. You can filter by status and click a mutant to see the change and the tests that cover it.
- `mutation.json` follows the open `mutation-testing-report-schema` format, schema version 2, so other tools that read the format can use it.

A survivor is a change no test notices: add a test that pins the behaviour down. If the change is equivalent, so that no test could tell it apart, suppress it with a comment on the line above it, or list its id in `ignore_mutants`:

```prolog
size(node(L, R), N) :-
    % mutalog-disable-next-line cut_insert: size/2 has one solution
    size(L, NL),
    size(R, NR),
    N is NL + NR + 1.
```

`% mutalog-disable-next-line` suppresses the mutants that start on the next line. Operator names after it, separated by commas, limit it to those operators, and text after a colon is a free-form reason. The comment moves with the code, so it survives edits elsewhere in the file.

Ids, as `--only` and `ignore_mutants` take them, have the form `file:line:column:operator:n`. They stay stable as long as the code above the mutant doesn't move. When they do move, `--only` stops with an error naming the ids it didn't find, and `ignore_mutants` entries that no longer match print a warning.

### Statuses and score

| Status | Meaning |
| --- | --- |
| killed | A test that covers the mutated clause failed |
| survived | Every covering test passed |
| timeout | The tests ran past the time limit, usually because the mutant loops |
| no coverage | No test entered the mutated clause, so nothing was run |
| compile error | The mutated file did not load |
| runtime error | The worker process crashed, on every retry |

The mutation score is the share of mutants detected, counting killed and timeout, out of killed, timeout, survived and no coverage. The covered-code score leaves out no coverage. `mutalog run` exits with 1 when the score is below `thresholds(_, _, break(N))`, or when `N` is above 0 and either no mutant was scored or more than half of the mutants did not load. Generated mutants always parse, so many compile errors mean the run itself is broken; the clear-text output shows the first load error of each file, and the JSON report puts it in `statusReason`. A `mutate` or `tests` glob that matches no files is an error.

## Configuration

Put a `mutalog.config.pl` in the project root. Every key is optional.

Globs and `report_dir` are resolved against the project root, which is the directory that holds the config file. So `--config FILE` also moves the root to the directory of `FILE`. To keep configs elsewhere, for example one per module, set `root(Dir)` in the file (relative to the file's directory) or pass `--root DIR` (relative to the current directory).

```prolog
mutate(["src/**/*.pl"]).              % files to mutate (globs, ** for any depth)
ignore(["src/generated/**"]).         % files to skip
tests(["test/**/*.plt"]).             % plunit files to load and run
load(["load.pl"]).                    % files to load before the tests, if they need it
operators([arith, compare, unify, negate, cut, cut_insert,
           goal_true, goal_fail, clause_drop, literal]).
ignore_mutants(["src/eval.pl:42:9:compare:1"]).
timeout_ms(5000).                     % time limit per mutant is
timeout_factor(1.5).                  %   factor * covering tests' time + timeout_ms
stack_limit('1g').                    % for each worker process
concurrency(0).                       % workers; 0 means CPU count - 1
retries(1).                           % extra attempts for a mutant that crashes a worker
worker_reuse(0).                      % replace a worker after N mutants; 0 never
thresholds(high(80), low(60), break(0)). % report colours; exit 1 below break
reporters([clear_text, progress, html, json]).
report_dir("reports/mutation").
root("..").                           % project root, relative to this file
```

In the reports a score at or above `high` shows green, at or above `low` amber, and below `low` red. Set `break` above 0 to fail CI when the score drops below it.

## Mutation operators

| Operator | What it changes | Example |
| --- | --- | --- |
| `arith` | `+` and `-`, `*` and `/`, `//` `mod` `rem` to `*`, `min` and `max`, `<<` and `>>`; unary minus removed | `X is A + B` to `X is A - B` |
| `compare` | Arithmetic and standard-order comparisons, across the boundary and flipped | `X > 0` to `X >= 0`, `X =< 0` |
| `unify` | `=` and `\=`, `==` and `\==`, `=@=` and `\=@=` | `X == Y` to `X \== Y` |
| `negate` | Removes a `\+`; negates the condition of an if-then-else | `\+ member(X, L)` to `member(X, L)` |
| `cut` | Removes a cut | `p :- q, !, r.` to `p :- q, true, r.` |
| `cut_insert` | Inserts a cut after the first goal of a non-last clause that has none. When that goal has only one solution the mutant is equivalent; drop the operator or suppress those mutants | `p :- q, r.` to `p :- q, !, r.` |
| `goal_true` | Replaces a body goal with `true` | `p :- q, r.` to `p :- true, r.` |
| `goal_fail` | Replaces a body goal with `fail` | `p :- q, r.` to `p :- q, fail.` |
| `clause_drop` | Removes one clause of a multi-clause predicate | the second of `p(a). p(b).` |
| `literal` | Numbers (`0` to `1`, `N` to `N+1` and `-N`), strings (to and from `""`), `true` and `false`, `[]` to `[_]` | `limit(10)` to `limit(11)` |

Goals are mutated wherever they are written: in the body, and inside the goal arguments of meta-predicates. That covers every built-in that declares a goal argument (`findall/3`, `forall/2`, `with_mutex/2`, `catch_with_backtrace/3` and so on), the goal under `Var^` in `setof/3`, `bagof/3` and `aggregate/3`, common library meta-predicates such as `aggregate_all/3`, `limit/2` and `call_with_time_limit/2`, lambda bodies (`[X]>>Goal`, `\X^Goal`, `Free/Lambda`) passed to `maplist`, `foldl`, `include`, `exclude`, `partition` and `convlist`, and the goal arguments of the file's own `:- meta_predicate` declarations.

Directives, DCG rules, CHR rules and anything inside `begin_tests`/`end_tests` are never mutated.

Operators are clauses of the multifile hooks `mutalog:operator/2` and `mutalog:mutate/4`, so a project can add its own; see `prolog/mutalog/operators.pl`.

## How it works

1. **Read.** Each file is read with SWI-Prolog's own reader (`prolog_read_source_term/4`), so operators, quoting, dicts and strings are handled exactly as the compiler handles them. That includes operators imported from libraries. Each clause comes with its subterm positions, so a mutant can be reported as a character range and a replacement.
2. **Dry run.** A child `swipl` loads the tests and runs each one under SWI-Prolog's coverage instrumentation. It records how long each test took and which clauses of the mutated files it entered. A failing test stops the run, because mutants can only be judged against a green suite.
3. **Mutants.** A pool of child processes, one per worker, applies each mutant by reloading its file from the source text with the replacement spliced in. A worker then runs only the tests that entered the mutated clause, stopping at the first failure. Mutants with no covering test are settled without running anything.
4. **Time limits.** Each mutant gets a limit of `timeout_factor` times its covering tests' dry-run time, plus `timeout_ms`. The worker enforces it with `call_with_time_limit/2`. Code under test can catch that exception and loop on, so the controller also enforces a hard limit 10 seconds later. It kills a worker that misses it and starts a fresh one.
5. **Scheduling and retries.** Mutants with the longest limits start first, so a slow mutant doesn't leave the other workers idle at the end. A mutant that crashes its worker is tried again on a fresh worker, up to `retries` times. Timeouts aren't retried, because a timeout already counts as detected. A worker is reused for the next mutant, and an earlier mutant can leave state behind that reloading the file doesn't undo, such as a global variable or a library loaded into module `system`. So a mutant that survives on a worker that has already run another mutant is run again on a fresh worker, and that result is the one reported. Results are reported in source order whatever the order they finished in.

`mutalog list --check` re-reads every spliced mutant and compares it with the clause the runner will load.

## Roadmap

1. **Read and generate**: `mutalog list`. Done.
2. **Dry run and worker**: `mutalog run` and `mutalog dry-run` with one worker. Done.
3. **Pool, scheduler, timeouts**: parallel workers, longest-first scheduling, hard time limits, retries for crashes. Done.
4. **Reports and thresholds**: clear text, JSON in the open mutation-testing report schema, a self-contained HTML report, `break` threshold exit code. Done.
5. **Release**: BSD-2-Clause license, installable as a pack with a `swipl mutalog` app, versioned releases. Done in 0.1.2, see [CHANGELOG.md](CHANGELOG.md).

## Development

```sh
swipl test/run.pl                                    # tests
swipl test/coverage.pl                               # tests, and the clauses of prolog/ they miss
bin/mutalog list --mutate 'prolog/**/*.pl' --check   # Mutalog's own mutants re-read
(cd test/project && ../../bin/mutalog run)           # the example project
```

### Releasing

Versions come from [changesets](https://github.com/changesets/changesets). Run `npm ci` once for the tooling.

1. A pull request that changes what users of the pack see adds a changeset: run `npm run changeset`, pick `patch`, `minor` or `major`, and describe the change for the changelog. See [.changeset/README.md](.changeset/README.md).
2. To release, run `npm run version-packages` in a pull request. It consumes the pending changesets, bumps the version in `package.json` and `pack.pl`, and writes a dated `## X.Y.Z` section of `CHANGELOG.md` from them. CI fails if the three disagree.
3. Merge it. The **Release** workflow sees a version in `pack.pl` that has no tag, runs CI on the commit, creates the `vX.Y.Z` tag and GitHub release with the changelog section as notes, and publishes the pack. On other merges it finds the version already tagged and does nothing.

If a release fails, run the **Release** workflow on `master` from the Actions tab to retry it; it refuses a version that is already tagged. Don't create tags or releases by hand: a tag on a commit whose `pack.pl` disagrees can't be reused.

## License

BSD-2-Clause. See [LICENSE](LICENSE).
