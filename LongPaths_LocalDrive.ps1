$threshold = 256
$rootPath = "V:\"   # Change to any folder or drive you want to scan
$output = "C:\Users\intec\Documents\LongPaths_LocalDrive_02012026.csv"
 
Write-Host "Scanning $rootPath for long file paths..." -ForegroundColor Cyan
 
$results = Get-ChildItem -Path $rootPath -Recurse -File -ErrorAction SilentlyContinue |
    ForEach-Object {
        $fullPath = $_.FullName
        if ($fullPath.Length -gt $threshold) {
            [PSCustomObject]@{
                Length = $fullPath.Length
                Path   = $fullPath
            }
        }
    }
 
$results | Sort-Object Length -Descending | Export-Csv -Path $output -NoTypeInformation
 
Write-Host "Done. Exported results to $output" -ForegroundColor Green