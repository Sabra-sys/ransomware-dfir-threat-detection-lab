# Detection engineering

An experimental Sigma rule matches Windows file events with Image ending in .cxr and TargetFilename ending in .wk. Equivalent PowerShell logic was tested on exported Sysmon Event ID 11 records.

## Verified export analysis

The original Sigma_Detection_Results.csv supplied by the investigator contains 29 Event ID 11 records, all matching both conditions and referring to 29 distinct target paths. All share PID 10376, image 562801471.cxr and ProcessGuid {26719b18-4f1c-6b2a-e704-000000002f00}. First UTC event: 2026-12-22 10:21:26.613; last: 10:22:15.571; span 48.958 seconds.

The CSV contains host/account identifiers and is retained privately. The original EVTX was not supplied, so completeness and false negatives cannot be assessed. No native Sigma engine test or benign baseline was performed.

Run the accompanying script against a private saved EVTX:
```powershell
.\Test-RanSimDetection.ps1 -EvtxPath C:\Evidence\RanSim_Sysmon_Complete.evtx
```

The packaged script is an equivalent implementation, not independently executed here. This is a lab-specific indicator, not a general ransomware detector.

## Supporting screenshots

[Browse the supporting evidence](../evidence/06-detection-engineering/)

[Evidence index](../evidence/README.md) | [Publication copy SHA-256 manifest](../evidence/SHA256SUMS.txt)
