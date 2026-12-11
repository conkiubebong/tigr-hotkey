param(
    [string]$Daomai = 'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe'
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent

Write-Host "tigr-hotkey tests (Windows x64)" -ForegroundColor Cyan
Write-Host "daomai: $Daomai"
Write-Host "repo:   $repo"

$out = Join-Path $repo 'out'
New-Item -ItemType Directory -Force $out | Out-Null
$exe = Join-Path $out 'test_hotkey.exe'

Write-Host "building..."
& $Daomai build "$repo\tests\test_hotkey.tg" --path "$repo" -o $exe
if ($LASTEXITCODE -ne 0) { Write-Host "FAIL (build)" -ForegroundColor Red; exit 1 }

Write-Host "running..."
& $exe
$exit_code = $LASTEXITCODE

if ($exit_code -ne 0) {
    Write-Host "FAIL (exit $exit_code)" -ForegroundColor Red
    exit 1
}
Write-Host "PASS" -ForegroundColor Green
