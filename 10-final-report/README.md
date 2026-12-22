# Final forensic investigation report

[Download the final PDF report](Ransomware_DFIR_Final_Report.pdf)

**Portfolio edition 2.0 — 22 December 2026.** Six pages covering executive summary, memory and logical file examination, Procmon analysis, Sysmon correlation, detection engineering, MITRE ATT&CK mapping, SHA-256 evidence register and defensive recommendations.

The original uploaded CSV exports were reviewed: 4,841 successful WriteFile records, 1,362 distinct paths, 29 .wk writes and 29 matching Sysmon Event ID 11 records. Earlier FTK Imager, Volatility and Autopsy screenshots were recovered and incorporated into the findings. Raw captures and unsanitized logs remain private. Supporting screenshots are available in the [evidence index](../evidence/README.md).

Limitations: controlled simulation only; encryption not independently verified; Autopsy used logical file ingestion rather than physical disk imaging; no native Sigma engine test; original memory, PML and EVTX captures not independently rehashed.
