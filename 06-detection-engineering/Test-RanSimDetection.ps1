param([Parameter(Mandatory=$true)][string]$EvtxPath)
Get-WinEvent -FilterHashtable @{Path = (Resolve-Path -LiteralPath $EvtxPath).Path; Id = 11} | ForEach-Object {
    $event = $_
    $xml = [xml]$event.ToXml()
    $data = @{}
    foreach ($field in $xml.Event.EventData.Data) {
        $data[$field.Name] = $field.'#text'
    }
    if ($data.Image -like '*.cxr' -and $data.TargetFilename -like '*.wk') {
        [pscustomobject]@{
            UtcTime = $data.UtcTime
            EventId = $event.Id
            ProcessGuid = $data.ProcessGuid
            ProcessId = $data.ProcessId
            Image = $data.Image
            TargetFilename = $data.TargetFilename
        }
    }
}
