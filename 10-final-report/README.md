# Investigation report summary

## Executive summary
A controlled ransomware simulation was investigated using memory and disk forensics, live Procmon telemetry and Sysmon event correlation. The Procmon capture recorded 29 successful .wk file writes attributable to one scenario executable. A separate Sysmon run linked a scenario process to creation or overwrite of a .wk artifact and deletion of the corresponding original document. Experimental detection logic matched recorded Sysmon events.

## Defensive recommendations
Maintain endpoint monitoring, correlate suspicious file creation and deletion with process identity, investigate abnormal parent-child relationships, and use tested offline backups and least privilege. Validate detections against benign workloads before deployment.

## Limitations
No live ransomware was deployed. Cryptographic encryption was not independently verified. Memory capture timing limited volatile evidence. The two monitoring runs are separate. Sigma logic was tested via PowerShell, not a native Sigma engine.

The full original academic report and sanitized supporting screenshots have not yet been attached. See the numbered investigation directories for details.

## Evidence review edition — 22 December 2026
The standalone five-page investigation report was prepared with executive summary, acquisition and examination, Procmon statistics, Sysmon correlation, detection logic, MITRE mapping, limitations and defensive recommendations. The recovered pasted CSV was independently analyzed (4,841 successful WriteFile rows, 1,362 distinct paths, 29 .wk writes). Original memory and Autopsy screenshots remain unavailable. The PDF is prepared locally and not attached to GitHub yet.
