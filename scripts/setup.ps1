# One-time project setup for a fresh clone.
# Installs or upgrades GitNexus + Graphify, configures opencode, and builds the initial graph.

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot

Write-Host "=== Tool-Agent Setup ===" -ForegroundColor Cyan
Write-Host "Root: $root" -ForegroundColor Gray
Set-Location -LiteralPath $root

# ---- GitNexus ----
Write-Host "`n--- GitNexus ---" -ForegroundColor Cyan
try {
    $null = Get-Command "gitnexus" -ErrorAction Stop
    $v = $(gitnexus --version 2>&1).Trim()
    Write-Host "  Already installed v$v — checking for updates..." -ForegroundColor Gray
    $latest = $(npm view gitnexus version 2>&1).Trim()
    if ($latest -and $latest -ne $v) {
        Write-Host "  Upgrading $v → $latest..." -ForegroundColor Yellow
        npm install -g gitnexus@latest 2>&1 | Out-Null
        Write-Host "  Upgraded to v$(gitnexus --version)" -ForegroundColor Green
    } else {
        Write-Host "  Up-to-date" -ForegroundColor Green
    }
} catch {
    Write-Host "  Installing..." -ForegroundColor Yellow
    npm install -g gitnexus@latest 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Installed v$(gitnexus --version)" -ForegroundColor Green
    } else {
        Write-Host "  FAILED — try: npm install -g gitnexus" -ForegroundColor Red
        exit 1
    }
}

Write-Host "  Indexing repo..." -ForegroundColor Gray
gitnexus analyze --force 2>&1 | Out-Null
Write-Host "  Indexed" -ForegroundColor Green

# ---- Graphify ----
Write-Host "`n--- Graphify ---" -ForegroundColor Cyan
try {
    $null = Get-Command "graphify" -ErrorAction Stop
    $v = $(graphify --version 2>&1).Trim()
    Write-Host "  Already installed v$v — checking for updates..." -ForegroundColor Gray
    try {
        $latest = $(uv tool list --show-urls 2>&1 | Select-String "graphifyy" | ForEach-Object { $_ -replace '.*v?(\d+\.\d+\.\d+).*', '$1' } | Select-Object -First 1)
        if ($latest -and $latest -ne $v) {
            Write-Host "  Upgrading $v → $latest..." -ForegroundColor Yellow
            uv tool upgrade graphifyy 2>&1 | Out-Null
            Write-Host "  Upgraded to v$(graphify --version)" -ForegroundColor Green
        } else {
            Write-Host "  Up-to-date" -ForegroundColor Green
        }
    } catch {
        Write-Host "  (skipping version check)" -ForegroundColor Gray
    }
} catch {
    Write-Host "  Installing via uv..." -ForegroundColor Yellow
    try {
        uv tool install graphifyy 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "uv failed" }
        Write-Host "  Installed v$(graphify --version) via uv" -ForegroundColor Green
    } catch {
        Write-Host "  Trying pipx..." -ForegroundColor Yellow
        pipx install graphifyy 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "  FAILED — try: uv tool install graphifyy" -ForegroundColor Red
            exit 1
        }
        Write-Host "  Installed v$(graphify --version) via pipx" -ForegroundColor Green
    }
}

$env:PYTHONUTF8=1
Write-Host "  Building code graph..." -ForegroundColor Gray
graphify update . 2>&1 | Out-Null
Write-Host "  Graph built" -ForegroundColor Green

Write-Host "`n=== Setup complete ===" -ForegroundColor Cyan
Write-Host "  GitNexus: indexed" -ForegroundColor Green
Write-Host "  Graphify:  graph at graphify-out/" -ForegroundColor Green
Write-Host "`nRestart opencode, then run /reindex periodically."
