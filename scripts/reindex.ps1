# Reindex both GitNexus and Graphify knowledge bases
# Auto-installs either tool if missing.

$ErrorActionPreference = "Stop"

# ---- GitNexus ----
Write-Host "=== GitNexus ===" -ForegroundColor Cyan
try {
    $null = Get-Command "gitnexus" -ErrorAction Stop
    Write-Host "  Already installed" -ForegroundColor Gray
} catch {
    Write-Host "  Not found — installing..." -ForegroundColor Yellow
    npm install -g gitnexus 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Installed" -ForegroundColor Green
    } else {
        Write-Host "  FAILED to install — try: npm install -g gitnexus" -ForegroundColor Red
        exit 1
    }
}

Write-Host "  Running analyze..." -ForegroundColor Gray
gitnexus analyze --force 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "  GitNexus: OK" -ForegroundColor Green
} else {
    Write-Host "  GitNexus: FAILED" -ForegroundColor Red
    exit 1
}

# ---- Graphify ----
Write-Host "`n=== Graphify ===" -ForegroundColor Cyan
try {
    $null = Get-Command "graphify" -ErrorAction Stop
    Write-Host "  Already installed" -ForegroundColor Gray
    $graphifyInstalled = $true
} catch {
    Write-Host "  Not found — installing..." -ForegroundColor Yellow
    try {
        & uv tool install graphifyy 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  Installed via uv" -ForegroundColor Green
            $graphifyInstalled = $true
        } else {
            throw "uv install failed"
        }
    } catch {
        Write-Host "  uv not available, trying pipx..." -ForegroundColor Yellow
        try {
            pipx install graphifyy 2>&1 | Out-Null
            if ($LASTEXITCODE -eq 0) {
                Write-Host "  Installed via pipx" -ForegroundColor Green
                $graphifyInstalled = $true
            } else {
                throw "pipx install failed"
            }
        } catch {
            Write-Host "  FAILED to install — try: uv tool install graphifyy" -ForegroundColor Red
            exit 1
        }
    }
}

if ($graphifyInstalled) {
    Write-Host "  Running code update..." -ForegroundColor Gray
    $env:PYTHONUTF8=1
    graphify update . 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Graphify: OK" -ForegroundColor Green
    } else {
        Write-Host "  Graphify: FAILED" -ForegroundColor Red
    }
}

Write-Host "`nDone." -ForegroundColor Green
