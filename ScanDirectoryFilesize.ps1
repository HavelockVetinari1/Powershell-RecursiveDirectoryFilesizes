# Change this to your starting folder
$path = "C:\Your\Library"
 
# Get list of all files first (just the paths, fast)
$allFiles = Get-ChildItem -Path $path -File -Recurse -Force -ErrorAction SilentlyContinue
$total = $allFiles.Count
$count = 0
 
$result = foreach ($file in $allFiles) {
    $count++
    Write-Progress -Activity "Scanning files..." `
                   -Status "$count of $total" `
                   -PercentComplete (($count / $total) * 100)
 
    [PSCustomObject]@{
        SizeBytes = $file.Length
        Size      = "{0:N2} MB" -f ($file.Length / 1MB)
        FullName  = $file.FullName
    }
}
 
$result | Sort-Object SizeBytes -Descending

# Sam Mitchell 21/08/2025
