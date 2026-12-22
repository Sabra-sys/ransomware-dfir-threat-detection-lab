# Evidence integrity

SHA-256 baselines were calculated for two PML captures, the Procmon CSV and the filtered 29-event WK_File_Activity.csv. Sysmon and detection export hashing were reported completed by the investigator; their exact hashes are pending review.

```powershell
Get-FileHash -LiteralPath 'C:\Evidence\capture.pml' -Algorithm SHA256
```

Record acquisition date, source, operator, filename, SHA-256 and transfer history privately. Compare subsequent hashes with the original baseline. Hashing establishes a baseline at calculation time, not authenticity before that time or evidence of encryption. Sanitized derivatives require separate hashes. Avoid publishing raw memory, disk, PML or EVTX captures.
