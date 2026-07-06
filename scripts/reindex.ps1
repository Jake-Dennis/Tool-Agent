# Reindex both GitNexus and Graphify knowledge bases
# Auto-installs missing tools and auto-upgrades to latest versions.

$ErrorActionPreference = "Stop"

# ---- Helper: Compare semver strings ----
function Test-NewerVersion($current, $latest) {
    $c = $current -split '\.' | ForEach-Object { [int]$_ }
    $l = $latest  -split '\.' | ForEach-Object { [int]$_ }
    for ($i = 0; $i -lt [Math]::Max($c.Count, $l.Count); $i++) {
        $cv = if ($i -lt $c.Count) { $c[$i] } else { 0 }
        $lv = if ($i -lt $l.Count) { $l[$i] } else { 0 }
        if ($lv -gt $cv) { return $true }
        if ($lv -lt $cv) { return $false }
    }
    return $false
}

# ---- GitNexus ----
Write-Host "=== GitNexus ===" -ForegroundColor Cyan
$gitnexusAction = "up-to-date"
try {
    $null = Get-Command "gitnexus" -ErrorAction Stop
    $currentVer = $(gitnexus --version 2>&1).Trim()
    Write-Host "  Found v$currentVer" -ForegroundColor Gray

    # Check npm for latest
    $latestVer = $(npm view gitnexus version 2>&1).Trim()
    Write-Host "  Latest v$latestVer" -ForegroundColor Gray
    if ((Test-NewerVersion $currentVer $latestVer)) {
        Write-Host "  Upgrading $currentVer → $latestVer..." -ForegroundColor Yellow
        npm install -g gitnexus@latest 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  Upgraded to v$(gitnexus --version)" -ForegroundColor Green
            $gitnexusAction = "upgraded"
        } else {
            Write-Host "  Upgrade failed — continuing with current version" -ForegroundColor Red
            $gitnexusAction = "upgrade-failed"
        }
    }
} catch {
    Write-Host "  Not found — installing..." -ForegroundColor Yellow
    npm install -g gitnexus@latest 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        $v = $(gitnexus --version 2>&1).Trim()
        Write-Host "  Installed v$v" -ForegroundColor Green
        $gitnexusAction = "installed"
    } else {
        Write-Host "  FAILED — try: npm install -g gitnexus" -ForegroundColor Red
        $gitnexusAction = "install-failed"
    }
}

if ($gitnexusAction -ne "install-failed") {
    Write-Host "  Running analyze..." -ForegroundColor Gray
    gitnexus analyze --force 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  GitNexus: OK" -ForegroundColor Green
    } else {
        Write-Host "  GitNexus: FAILED" -ForegroundColor Red
    }
}

# ---- Graphify ----
Write-Host "`n=== Graphify ===" -ForegroundColor Cyan
$graphifyAction = "up-to-date"

try {
    $null = Get-Command "graphify" -ErrorAction Stop
    $currentVer = $(graphify --version 2>&1).Trim()
    Write-Host "  Found v$currentVer" -ForegroundColor Gray

    # Check PyPI for latest via uv
    $latestVer = "?"
    try {
        $latestVer = $(uv tool list --show-urls 2>&1 | Select-String "graphifyy" | ForEach-Object { $_ -replace '.*v?(\d+\.\d+\.\d+).*', '$1' } | Select-Object -First 1)
        if (-not $latestVer -or $latestVer -eq "?" -or $latestVer -eq "") {
            # Try pip index instead
            $latestVer = $(pip index versions graphifyy 2>&1 | Select-String "Available versions:" | ForEach-Object { $_ -replace '.*:\s*', '' } | ForEach-Object { ($_ -split ', ')[0] })
        }
    } catch { $latestVer = "?" }

    if ($latestVer -and $latestVer -ne "?" -and $latestVer -ne "") {
        Write-Host "  Latest v$latestVer" -ForegroundColor Gray
        if ((Test-NewerVersion $currentVer $latestVer)) {
            Write-Host "  Upgrading $currentVer → $latestVer..." -ForegroundColor Yellow
            try {
                uv tool upgrade graphifyy 2>&1 | Out-Null
                if ($LASTEXITCODE -eq 0) {
                    Write-Host "  Upgraded to v$(graphify --version)" -ForegroundColor Green
                    $graphifyAction = "upgraded"
                } else {
                    throw "uv upgrade failed"
                }
            } catch {
                Write-Host "  Trying pipx upgrade..." -ForegroundColor Yellow
                pipx upgrade graphifyy 2>&1 | Out-Null
                if ($LASTEXITCODE -eq 0) {
                    Write-Host "  Upgraded to v$(graphify --version)" -ForegroundColor Green
                    $graphifyAction = "upgraded"
                } else {
                    Write-Host "  Upgrade failed — continuing" -ForegroundColor Red
                    $graphifyAction = "upgrade-failed"
                }
            }
        }
    } else {
        Write-Host "  (skipping version check — no network)" -ForegroundColor Gray
    }
} catch {
    Write-Host "  Not found — installing..." -ForegroundColor Yellow
    $installed = $false
    try {
        uv tool install graphifyy 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            $v = $(graphify --version 2>&1).Trim()
            Write-Host "  Installed v$v via uv" -ForegroundColor Green
            $installed = $true
        } else { throw "uv failed" }
    } catch {
        try {
            pipx install graphifyy 2>&1 | Out-Null
            if ($LASTEXITCODE -eq 0) {
                $v = $(graphify --version 2>&1).Trim()
                Write-Host "  Installed v$v via pipx" -ForegroundColor Green
                $installed = $true
            } else { throw "pipx failed" }
        } catch {
            Write-Host "  FAILED — try: uv tool install graphifyy" -ForegroundColor Red
        }
    }
    $graphifyAction = if ($installed) { "installed" } else { "install-failed" }
}

if ($graphifyAction -ne "install-failed") {
    Write-Host "  Running code update..." -ForegroundColor Gray
    $env:PYTHONUTF8=1
    graphify update . 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  Graphify: OK" -ForegroundColor Green
    } else {
        Write-Host "  Graphify: FAILED" -ForegroundColor Red
    }
}

# ---- Summary ----
Write-Host "`n=== Summary ===" -ForegroundColor Cyan
Write-Host "  GitNexus: $gitnexusAction" -ForegroundColor $(if ($gitnexusAction -match "failed") { "Red" } else { "Green" })
Write-Host "  Graphify:  $graphifyAction" -ForegroundColor $(if ($graphifyAction -match "failed") { "Red" } else { "Green" })
