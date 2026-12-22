# Detection engineering

The experimental Sigma rule matches Windows file events when Image ends in .cxr and TargetFilename ends in .wk. Equivalent logic was tested successfully against saved Sysmon Event ID 11 records using PowerShell, without a SIEM. The exact match count is not independently documented here.

Run the accompanying script on the private EVTX using Windows PowerShell:

```powershell
.\Test-RanSimDetection.ps1 -EvtxPath C:\Evidence\RanSim_Sysmon_Complete.evtx
```

This is a lab-specific indicator, not a general ransomware detector. Benign applications and authorized simulations may match. Other ransomware may use different extensions. A compatible Sigma backend and benign test cases are required for broader validation. The packaged script is a documented equivalent of the tested query, not independently executed here.
