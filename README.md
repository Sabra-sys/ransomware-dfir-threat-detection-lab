# 🛡️ Ransomware Investigation, Digital Forensics & Threat Detection Lab

## Project Overview

An end-to-end Digital Forensics and Incident Response (DFIR) project focused on investigating ransomware-like behavior, analyzing forensic artifacts, correlating endpoint events, and developing security detection logic within a controlled Windows virtual environment.

This project combines digital forensics, behavioral analysis, SOC monitoring, and detection engineering.

## Repository navigation

- [lab environment](01-lab-environment/README.md)
- [memory forensics](02-memory-forensics/README.md)
- [disk forensics](03-disk-forensics/README.md)
- [procmon analysis](04-procmon-analysis/README.md)
- [sysmon analysis](05-sysmon-analysis/README.md)
- [detection engineering](06-detection-engineering/README.md)
- [incident timeline](07-incident-timeline/README.md)
- [mitre attack](08-mitre-attack/README.md)
- [evidence integrity](09-evidence-integrity/README.md)
- [final report](10-final-report/README.md)

## Evidence and final report

- [Final forensic investigation report (PDF)](10-final-report/Ransomware_DFIR_Final_Report.pdf)
- [Supporting evidence screenshots](evidence/README.md)
- [Publication copy SHA-256 manifest](evidence/SHA256SUMS.txt)

## Lab Environment

| Component | Technology |
|---|---|
| Hypervisor | Oracle VirtualBox |
| Operating System | Windows 10 |
| Ransomware Simulator | KnowBe4 RanSim |
| Memory Acquisition | FTK Imager |
| Memory Analysis | Volatility |
| Disk Forensics | Autopsy |
| Behavioral Analysis | Process Monitor |
| Endpoint Monitoring | Sysmon |
| Log Analysis | PowerShell |
| Detection Engineering | Sigma |
| Threat Classification | MITRE ATT&CK |
| Evidence Integrity | SHA-256 |

## Investigation Methodology

1. Controlled ransomware simulation
2. Volatile memory acquisition and analysis
3. Logical file-system investigation
4. Live system activity monitoring
5. Process tree and command-line analysis
6. Sysmon event correlation
7. SHA-256 evidence hashing
8. Forensic timeline reconstruction
9. MITRE ATT&CK mapping
10. Detection rule development and testing

## Key Findings

### Process Monitor Analysis

- Captured 173,771 system events.
- Isolated 4,841 file-writing events.
- Identified 29 successful write operations targeting files with the `.wk` extension.
- Attributed these operations to `707226255.cxr` (PID 5652).
- Observed `.wk` file-writing activity over approximately 15.54 seconds.

### Sysmon Analysis

A separate simulation run captured process execution, file creation and file deletion events.

Successfully correlated the following events using a matching ProcessGuid:

| Event ID | Activity |
|---|---|
| 1 | Process creation |
| 11 | File creation or overwrite |
| 26 | File deletion |

The investigation identified `562801471.cxr` (PID 10376) creating or overwriting a `.wk` artifact and deleting its corresponding original test document.

### Detection Engineering

Developed an experimental Sigma detection rule targeting:

- Executable image paths ending in `.cxr`.
- Target filenames ending in `.wk`.

Validated equivalent detection logic against exported Sysmon event logs using PowerShell.

### Evidence Integrity

Calculated SHA-256 hashes for forensic capture files, exported event logs and filtered evidence datasets to establish integrity baselines.

## MITRE ATT&CK Mapping

| Technique ID | Technique | Assessment |
|---|---|---|
| T1059.003 | Windows Command Shell | Observed |
| T1083 | File and Directory Discovery | Supported by enumeration activity |
| T1047 | Windows Management Instrumentation | Potential — requires further verification |
| T1486 | Data Encrypted for Impact | Simulated behavior; encryption unverified |
| T1485 | Data Destruction | File deletion observed; destructive intent unverified |

## Skills Demonstrated

- Digital Forensics and Incident Response
- Memory and Disk Forensics
- Malware Behavioral Analysis
- Endpoint Security Monitoring
- Process and Event Correlation
- Threat Hunting
- Detection Engineering
- PowerShell Log Analysis
- Evidence Integrity Verification
- Technical Report Writing

## Investigation Limitations

- The investigation used a controlled ransomware simulator rather than live malware.
- Memory acquisition occurred after the simulation, limiting visibility into active simulation processes.
- Procmon and Sysmon evidence were collected during separate simulation runs.
- File creation, modification and deletion were verified, but cryptographic encryption was not independently established.
- Sigma detection logic was tested using PowerShell rather than a dedicated Sigma detection engine.
- Autopsy examined a logical file set rather than a physical disk image.

## Disclaimer

This project was conducted exclusively for educational and defensive cybersecurity purposes within a controlled virtual laboratory.

No live ransomware was deployed.
