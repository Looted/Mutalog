---
title: A project without mutalog.config.pl cannot run
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:54:46.188Z'
expects: rejection
id: SCEN-refuse-a-project-without-a-config-file-cannot-run
type: scenario
---
Given the example project with its mutalog.config.pl deleted, when the user runs mutalog list, then it lists the mutants with the default settings; with the file written again, it lists only the mutants the file selects.

## Context

Failure side of REQ-config-file-is-optional. Checked end to end by `e2e:config_file_is_optional_and_read`.
