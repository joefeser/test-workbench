$r = Import-Csv .\Levels.csv
$r | Where-Object Phase -eq 'Blocked' |
ForEach-Object { $_.Concerns -split '; ' } |
Where-Object { $_ -match 'cycle|upstream|Uncertain link|Unconfirmed dependency|Check internal' } |
Group-Object { ($_ -split ':')[0] } |
Sort-Object Count -Descending |
Select-Object Count, Name



$r | ForEach-Object { $_.Concerns -split '; ' } |
Where-Object { $_ -like 'Uncertain link:*' } |
Group-Object { ($_ -split ' / ')[-1] } |
Sort-Object Count -Descending |
Select-Object Count, Name




(Get-Content discovery.json -Raw | ConvertFrom-Json).repos |
    Where-Object status -eq 'skipped' |
    Group-Object reason |
    Select-Object Count, Name