---
title: Every config key is optional
status: active
origin:
  kind: agent
  recorded_at: '2027-01-01T09:54:47.021Z'
id: SCEN-every-config-key-is-optional
type: scenario
---
Given the config keys Mutalog knows, when any of them is left out of mutalog.config.pl, then Mutalog uses that key's default.

## Context

Proved by `TEST-cert-every-config-key-is-optional`, which checks that every known key has a default; checked end to end by `e2e:config_file_is_optional_and_read`.
