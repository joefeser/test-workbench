
```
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




Import-Csv .\PackageReview.csv |
Where-Object Package -eq 'NodaTime' |
Group-Object Queue, Calculated, 'UA status' |
Select-Object Count, Name





Import-Csv .\PackageReview.csv |
    Where-Object { $_.Package -eq 'NodaTime' -and $_.'UA status' -eq 'would-update' } |
    Group-Object 'Repository checks', 'Package reason' |
    Select-Object Count, Name |
    Format-List



Import-Csv .\PackageOrigins.csv |
    Group-Object { $_.'Workbench evidence' -replace ': .*$', '' } |
    Sort-Object Count -Descending |
    Select-Object Count, Name


Import-Csv .\PackageOrigins.csv |
    Group-Object { $_.'Workbench evidence' -replace ': .*$', '' } |
    Sort-Object Count -Descending |
    Select-Object Count, Name





!

Import-Csv .\Coverage.csv |
    Where-Object Status -eq 'skipped' |
    Format-List

Import-Csv .\Producers.csv |
    Group-Object Evidence |
    Select-Object Count, Name

Import-Csv .\Unknowns.csv |
    Group-Object Kind |
    Sort-Object Count -Descending |
    Select-Object Count, Name

Import-Csv .\PackageOrigins.csv |
    Group-Object { $_.'Workbench evidence' -replace ': .*$','' } |
    Sort-Object Count -Descending |
    Select-Object Count, Name

!

Import-Csv .\Coverage.csv |
    Where-Object Status -eq 'skipped' |
    Format-List Repository, Reason

Import-Csv .\OpenGaps.csv |
    Group-Object Kind |
    Sort-Object Count -Descending |
    Select-Object Count, Name


!

Import-Csv .\DeclarationReview.csv |
    Group-Object 'Evaluated restore' |
    Select-Object Count, Name |
    Format-List



Import-Csv .\Membership.csv |
    Where-Object Membership -ne 'Listed' |
    Select-Object Project, Membership, Role |
    Format-List


Import-Csv .\RestoreReview.csv |
    Where-Object Repository -like '*AwardEngineScheduling*' |
    Format-List



```