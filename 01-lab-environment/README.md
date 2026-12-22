# Lab environment

Windows 10 x64 in Oracle VirtualBox; KnowBe4 RanSim controlled simulation. Tools: FTK Imager, Volatility, Autopsy, Procmon, Sysmon and PowerShell. Use controlled test files, disconnect networking during simulations, retain security protections and preserve original evidence.

```mermaid
flowchart TD
 A[Controlled Windows lab] --> B[RanSim]
 B --> C[Memory and disk acquisition]
 B --> D[Procmon capture]
 B --> E[Sysmon capture in separate run]
 C --> F[Forensic findings]
 D --> F
 E --> F
 E --> G[Detection logic testing]
 F --> H[Timeline and report]
 G --> H
```

Publish only sanitized screenshots. No live malware was used.

## Supporting screenshots

[Browse the supporting evidence](../evidence/01-lab-environment/)

[Evidence index](../evidence/README.md) | [Publication copy SHA-256 manifest](../evidence/SHA256SUMS.txt)
