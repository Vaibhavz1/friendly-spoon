# Usage: powershell -File scripts\new-reel.ps1 "80-marks-kahan-se-aate-hain"
param([Parameter(Mandatory=$true)][string]$Slug)
$root = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $root ("reels\" + (Get-Date -Format "yyyy-MM-dd") + "_" + $Slug)
Copy-Item (Join-Path $root "reels\_template") $dest -Recurse
Write-Host "Created $dest"
