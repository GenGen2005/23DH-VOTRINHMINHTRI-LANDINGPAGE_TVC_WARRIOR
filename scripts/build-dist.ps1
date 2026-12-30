$ErrorActionPreference = "Stop"
$root = "d:\AICUOIKY"
$dist = Join-Path $root "dist"

if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
New-Item -ItemType Directory -Force -Path $dist | Out-Null

Copy-Item (Join-Path $root "index.html") -Destination (Join-Path $dist "index.html") -Force
Copy-Item (Join-Path $root "styles") -Destination (Join-Path $dist "styles") -Recurse -Force
Copy-Item (Join-Path $root "scripts\landing.js") -Destination (New-Item -ItemType Directory -Force -Path (Join-Path $dist "scripts")) -Force
Copy-Item (Join-Path $root "public\landing-pages") -Destination (Join-Path $dist "landing-pages") -Recurse -Force
Copy-Item (Join-Path $root "public\assets") -Destination (Join-Path $dist "assets") -Recurse -Force

$totalMB = [math]::Round(((Get-ChildItem $dist -Recurse -File | Measure-Object -Property Length -Sum).Sum / 1MB), 2)
Write-Host "Built clean static bundle at $dist ($totalMB MB)"
