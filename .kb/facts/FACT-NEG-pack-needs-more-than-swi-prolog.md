---
title: The pack needs something outside SWI-Prolog 9.0
status: active
fact_kind: property_value
subject_key: pack.manifest
property_key: swi_prolog_only
operator: eq
value_type: bool
value_bool: false
origin:
  kind: agent
  recorded_at: '2027-01-01T09:50:10.473Z'
id: FACT-NEG-pack-needs-more-than-swi-prolog
type: fact
---
The failure-side situation for REQ-pack-needs-only-swi-prolog-9: the installed pack requires a SWI-Prolog older than 9.0, or needs a library or program outside the SWI-Prolog distribution, such as Node or an npm package.

Its rejection scenario assumes this situation, and the end-to-end tests that verify the scenario check that Mutalog does not let it happen.