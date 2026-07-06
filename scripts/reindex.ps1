# Reindex both GitNexus and Graphify knowledge bases
Write-Host "=== Reindexing GitNexus ===" -ForegroundColor Cyan
gitnexus analyze --force
if ($LASTEXITCODE -eq 0) {
    Write-Host "GitNexus: OK" -ForegroundColor Green
} else {
    Write-Host "GitNexus: FAILED" -ForegroundColor Red
}

Write-Host "`n=== Reindexing Graphify (code only) ===" -ForegroundColor Cyan
$env:PYTHONUTF8=1
graphify update .
if ($LASTEXITCODE -eq 0) {
    Write-Host "Graphify: OK" -ForegroundColor Green
} else {
    Write-Host "Graphify: FAILED" -ForegroundColor Red
}

Write-Host "`nDone." -ForegroundColor Green
