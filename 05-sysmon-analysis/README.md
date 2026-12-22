# Sysmon endpoint monitoring

A separate RanSim run was monitored with Sysmon process creation (1), termination (5), file creation/overwrite (11) and deletion detection (26). File events were scoped to the RanSim directory.

| UTC time, 2026-12-22 | Event | Observation |
|---|---|---|
| 10:21:16.988 | 1 | 562801471.cxr, PID 10376, parent WmiPrvSE.exe PID 8524 |
| 10:21:34.366 | 11 | docu3.docx.wk created or overwritten |
| 10:21:34.366 | 26 | docu3.docx deleted |

All three events share the same ProcessGuid and PID. The two file events have identical timestamps; their exact order is not established. WMI parentage suggests, but does not prove, WMI-mediated execution. Event Viewer displayed UTC-8 relative to the recorded UTC fields in this run; do not assume UAE local time.

## Evidence to attach

Sanitized screenshots 11–18. The full EVTX and original executable hashes remain private pending review.

## Reviewed screenshot evidence

- 11: Sysmon service started, Event ID 4 at 10:09:41.429 UTC.
- 12: Event Viewer displayed 3,722 records at capture-review time (not a final exported-log count).
- 13–15: Event 11 and Event 1 agree on PID 10376 and ProcessGuid; parent process WmiPrvSE.exe PID 8524.
- 16: separate Event 26 at 10:21:35.352 UTC, PID 568, image 477770223.cxr, target 15-Files/docu3.docx. Do not combine with PID 10376.
- 17: correlated Event 26 at 10:21:34.366 UTC, PID 10376, target 0-Files/docu3.docx; same ProcessGuid as events 1 and 11.
- 18: Sysmon configuration validation and EVTX export with SHA-256 calculation.

Redacted derivatives are available in the evidence folder; no raw EVTX has been published.

## Supporting screenshots

[Browse the supporting evidence](../evidence/05-sysmon-analysis/)

[Evidence index](../evidence/README.md) | [Publication copy SHA-256 manifest](../evidence/SHA256SUMS.txt)
