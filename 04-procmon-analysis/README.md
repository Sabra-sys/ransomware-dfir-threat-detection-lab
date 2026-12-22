# Process Monitor analysis

The initial capture was limited to 200 events and predominantly log access. A subsequent capture retained 173,771 events, including 4,841 displayed WriteFile events. Drop Filtered Events was disabled to preserve excluded events during the second capture.

| Observation | Evidence |
|---|---|
| Directory enumeration | cmd.exe PID 372, .wk entries in 0-Files |
| Scenario component writes | MainStarter.exe PID 10360 wrote .cxr and .tmd files |
| Command shell activity | Scenario process 680310237.cxr spawned cmd.exe instances with directory, copy and delete commands |
| .wk writes | 707226255.cxr PID 5652, 29 successful writes |
| First and last .wk writes | 01:24:31.8447783 to 01:24:47.3837030 VM local time |

The 29 writes span 15.54 seconds. Exported CSV was filtered to WriteFile events, not the full PML capture. The file extension and writes are evidence of simulated behavior, not independent cryptographic verification.

## Evidence to attach

Sanitized screenshots 01–10 and reviewed filtered CSV. Keep native PML private.
