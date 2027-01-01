---
title: Optional = true
status: active
fact_kind: property_value
subject_key: config.file
property_key: optional
operator: eq
value_type: bool
value_bool: true
origin:
  kind: agent
  recorded_at: '2027-01-01T09:54:48.774Z'
polarity: require
claim_key: CLAIM-273711D6F853A90D
claim_text: Mutalog must run with its default settings when the project root has no mutalog.config.pl, and read the file when it is there
id: FACT-PROP-config-file-optional
type: fact
---
Mutalog runs without mutalog.config.pl and reads it when it is present.