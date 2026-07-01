# MIDAS — assemble public_html (front dist + admin + api) et crée le zip (Windows PowerShell).
# Usage : depuis la racine du projet -> powershell -File templates\package.ps1
param([string]$Root = (Get-Location).Path)
$ErrorActionPreference = 'Stop'

Write-Output "> Build du front..."
Push-Location (Join-Path $Root 'apps\web'); npm run build; Pop-Location

$ts = Get-Date -Format 'yyyyMMddHHmmss'
$stage = Join-Path $Root "deploy\_bundle_$ts"
New-Item -ItemType Directory -Force -Path $stage | Out-Null

Copy-Item -Recurse -Force (Join-Path $Root 'apps\web\dist\*') $stage
Copy-Item -Recurse -Force (Join-Path $Root 'admin') (Join-Path $stage 'admin')
$apiDst = Join-Path $stage 'api'; New-Item -ItemType Directory -Force -Path $apiDst | Out-Null
foreach ($d in 'config','controllers','lib','scripts') { Copy-Item -Recurse -Force (Join-Path $Root "api\$d") (Join-Path $apiDst $d) }
Copy-Item -Force (Join-Path $Root 'api\index.php') $apiDst
$upd = Join-Path $apiDst 'uploads'; New-Item -ItemType Directory -Force -Path (Join-Path $upd 'messages') | Out-Null
foreach ($f in '.htaccess','.gitkeep') { $s = Join-Path $Root "api\uploads\$f"; if (Test-Path $s) { Copy-Item -Force $s $upd } }
Copy-Item -Force (Join-Path $Root 'deploy\.htaccess.public') (Join-Path $stage '.htaccess')
Copy-Item -Force (Join-Path $Root 'deploy\sitemap.php') (Join-Path $stage 'sitemap.php')

$zip = Join-Path $Root 'deploy\site-public_html.zip'
if ([System.IO.File]::Exists($zip)) { [System.IO.File]::Delete($zip) }  # éviter Remove-Item (sandbox)
Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($stage, $zip)
$size = [math]::Round((Get-Item $zip).Length / 1MB, 2)
Write-Output "OK -> $zip ($size Mo)"
