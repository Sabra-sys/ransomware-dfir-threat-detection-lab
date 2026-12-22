# Evidence integrity

SHA-256 baselines were calculated for two PML captures, the Procmon CSV and the filtered 29-event WK_File_Activity.csv. Sysmon export hashing is now supported by screenshot 18; the detection export hash remains pending review.

```powershell
Get-FileHash -LiteralPath 'C:\Evidence\capture.pml' -Algorithm SHA256
```

Record acquisition date, source, operator, filename, SHA-256 and transfer history privately. Compare subsequent hashes with the original baseline. Hashing establishes a baseline at calculation time, not authenticity before that time or evidence of encryption. Sanitized derivatives require separate hashes. Avoid publishing raw memory, disk, PML or EVTX captures.

## Screenshot-supported hash records

The supplied screenshots show SHA-256 values for the PML captures, Procmon CSV, WK_File_Activity.csv and RanSim_Sysmon_Complete.evtx. Screenshot 09 confirms 29 rows and 5,005 bytes for WK_File_Activity.csv. Screenshot 18 confirms successful Sysmon configuration update and EVTX export/hash calculation.

These are observed baseline calculations, not independent rehashes: the original PML, CSV and EVTX bytes were not supplied in this batch. Publication images are derivatives and must have their own separate hash records.

## Supporting screenshots

[Browse the supporting evidence](../evidence/09-evidence-integrity/)

[Evidence index](../evidence/README.md) | [Publication copy SHA-256 manifest](../evidence/SHA256SUMS.txt)
