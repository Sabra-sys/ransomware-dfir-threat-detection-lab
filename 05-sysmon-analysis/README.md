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
