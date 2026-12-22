# Process Monitor analysis

The initial capture was limited to 200 events and predominantly log access. A subsequent capture retained 173,771 events, including 4,841 displayed WriteFile events. Drop Filtered Events was disabled to preserve excluded events during the second capture.

| Observation | Evidence |
|---|---|
| Directory enumeration | cmd.exe PID 372, .wk entries in 0-Files |
| Scenario component writes | MainStarter.exe PID 10360 wrote .cxr files |
| Command shell activity | Scenario process 680310237.cxr spawned cmd.exe instances with directory, copy and delete commands |
| .wk writes | 707226255.cxr PID 5652, 29 successful writes |
| First and last .wk writes | 01:24:31.8447783 to 01:24:47.3837030 VM local time |

The 29 writes span 15.54 seconds. Exported CSV was filtered to WriteFile events, not the full PML capture. The file extension and writes are evidence of simulated behavior, not independent cryptographic verification.

## Evidence to attach

Sanitized screenshots 01–10 and reviewed filtered CSV. Keep native PML private.

## Reviewed screenshot evidence

The investigator supplied screenshots 01–10. The screenshots establish:

- 01: QueryDirectory SUCCESS at 01:22:40.4364037, listing existing .wk entries; this is enumeration, not creation.
- 02: 4,841 displayed WriteFile events out of 173,771 captured.
- 03: successful WriteFile to 1066040615.cxr, 5,625,856 bytes.
- 04: MainStarter.exe PID 10360, parent PID 4628, medium integrity, start 01:22:35 and end 01:23:16.
- 05–06: process tree and command-line evidence; 1066040615.cxr ran as PID 8948; 680310237.cxr spawned cmd.exe children.
- 08 and 10: 29 successful .wk WriteFile records, all PID 5652 (707226255.cxr). Screenshot 10 shows all target names.
- 07 and 09: SHA-256 baseline calculation and 29-record CSV export (5,005 bytes).

Redacted publication copies are available in the evidence folder. Original files are retained privately.

## Independent CSV analysis
Recovered pasted CSV from the earlier conversation was parsed: 4,841 rows, all WriteFile and SUCCESS, 1,362 distinct path strings, 29 .wk records. MainStarter.exe accounted for 1,674 records and 883876469.cxr for 633. The pasted representation is not established to be byte-identical to the original export.

## Supporting screenshots

[Browse the supporting evidence](../evidence/04-procmon-analysis/)

[Evidence index](../evidence/README.md) | [Publication copy SHA-256 manifest](../evidence/SHA256SUMS.txt)
