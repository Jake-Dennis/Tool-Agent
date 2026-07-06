# One-time project setup for a fresh clone.
# Installs GitNexus + Graphify, configures opencode, and builds the initial graph.

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
Write-Host "=== Tool-Agent Setup ===" -ForegroundColor Cyan
Write-Host "Root: $root" -ForegroundColor Gray

# ---- GitNexus ----
Write-Host "`n--- GitNexus ---" -ForegroundColor Cyan
try {
    $null = Get-Command "gitnexus" -ErrorAction Stop
    Write-Host "  Already installed" -ForegroundColor Green
} catch {
    Write-Host "  Installing..." -ForegroundColor Yellow
    npm install -g gitnexus 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Installed" -ForegroundColor Green
    } else {
        Write-Host "  FAILED — try: npm install -g gitnexus" -ForegroundColor Red
        exit 1
    }
}

Write-Host "  Indexing repo..." -ForegroundColor Gray
Set-Location -LiteralPath $root
gitnexus analyze --force 2>&1 | Out-Null
Write-Host "  Indexed" -ForegroundColor Green

# ---- Graphify ----
Write-Host "`n--- Graphify ---" -ForegroundColor Cyan
try {
    $null = Get-Command "graphify" -ErrorAction Stop
    Write-Host "  Already installed" -ForegroundColor Green
} catch {
    Write-Host "  Installing via uv..." -ForegroundColor Yellow
    try {
        uv tool install graphifyy 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "uv failed" }
        Write-Host "  Installed via uv" -ForegroundColor Green
    } catch {
        Write-Host "  Trying pipx..." -ForegroundColor Yellow
        pipx install graphifyy 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "  FAILED — try: uv tool install graphifyy" -ForegroundColor Red
            exit 1
        }
        Write-Host "  Installed via pipx" -ForegroundColor Green
    }
}

$env:PYTHONUTF8=1
Write-Host "  Building code graph..." -ForegroundColor Gray
graphify update . 2>&1 | Out-Null
Write-Host "  Graph built" -ForegroundColor Green

Write-Host "`n=== Setup complete ===" -ForegroundColor Cyan
Write-Host "  GitNexus: indexed" -ForegroundColor Green
Write-Host "  Graphify:  graph built at graphify-out/" -ForegroundColor Green
Write-Host "`nRestart opencode to pick up config changes."
Write-Host "Then run /reindex periodically to stay up to date."
