# ============================================================
#  10X Vibe Marketer - TLDraw SDK Local Installation Script
#  Installs TLDraw SDK locally in the project directory
#  Developed by 10x.in
# ============================================================

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  TLDraw SDK - Local Installation" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# ----------------------------------------------------------
# Step 1: Check Prerequisites
# ----------------------------------------------------------

Write-Host "[1/3] Checking prerequisites..." -ForegroundColor Yellow

# Check Node.js
$nodeAvailable = $null
try {
    $nodeVersion = node --version 2>&1
    $nodeAvailable = $true
    Write-Host "  [OK] Node.js: $nodeVersion" -ForegroundColor Green
} catch {
    $nodeAvailable = $false
    Write-Host "  [FAIL] Node.js not found." -ForegroundColor Red
    Write-Host "  Please install Node.js from https://nodejs.org/" -ForegroundColor Red
    Write-Host "  Aborting installation." -ForegroundColor Red
    exit 1
}

# Check npm
$npmAvailable = $null
try {
    $npmVersion = npm --version 2>&1
    $npmAvailable = $true
    Write-Host "  [OK] npm: $npmVersion" -ForegroundColor Green
} catch {
    $npmAvailable = $false
    Write-Host "  [FAIL] npm not found." -ForegroundColor Red
    Write-Host "  Aborting installation." -ForegroundColor Red
    exit 1
}

Write-Host ""

# ----------------------------------------------------------
# Step 2: Install TLDraw SDK Locally
# ----------------------------------------------------------

Write-Host "[2/3] Installing TLDraw SDK locally..." -ForegroundColor Yellow

if (Test-Path "package.json") {
    Write-Host "  Found package.json. Running npm install..." -ForegroundColor DarkGray
    $installResult = npm install 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [OK] All local dependencies installed from package.json." -ForegroundColor Green
    } else {
        Write-Host "  [WARN] npm install had issues:" -ForegroundColor Yellow
        Write-Host "  $installResult" -ForegroundColor DarkGray
    }
} else {
    Write-Host "  No package.json found. Installing TLDraw packages individually..." -ForegroundColor DarkGray

    # Initialize package.json if missing
    npm init -y 2>&1 | Out-Null

    # Install TLDraw SDK packages locally
    Write-Host "  Installing tldraw..." -ForegroundColor DarkGray
    npm install tldraw @tldraw/tldraw 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [OK] tldraw SDK installed." -ForegroundColor Green
    } else {
        Write-Host "  [WARN] tldraw installation had issues." -ForegroundColor Yellow
    }

    Write-Host "  Installing @kitschpatrol/tldraw-cli..." -ForegroundColor DarkGray
    npm install @kitschpatrol/tldraw-cli 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  [OK] tldraw-cli installed (SVG/PNG export)." -ForegroundColor Green
    } else {
        Write-Host "  [WARN] tldraw-cli installation had issues. SVG/PNG export may be limited." -ForegroundColor Yellow
    }
}

Write-Host ""

# ----------------------------------------------------------
# Step 3: Verify Installation
# ----------------------------------------------------------

Write-Host "[3/3] Verifying installation..." -ForegroundColor Yellow

# Check node_modules exists
if (Test-Path "node_modules") {
    Write-Host "  [OK] node_modules/ directory exists" -ForegroundColor Green
} else {
    Write-Host "  [FAIL] node_modules/ not found" -ForegroundColor Red
}

# Check individual packages
$packages = @("tldraw", "@tldraw/tldraw", "@kitschpatrol/tldraw-cli")
foreach ($pkg in $packages) {
    $pkgPath = "node_modules/$pkg"
    if (Test-Path $pkgPath) {
        Write-Host "  [OK] $pkg installed" -ForegroundColor Green
    } else {
        Write-Host "  [--] $pkg not found" -ForegroundColor Yellow
    }
}

# Create output/visuals directory if missing
if (-not (Test-Path "output/visuals/canvas")) {
    New-Item -ItemType Directory -Force -Path "output/visuals/canvas" | Out-Null
    Write-Host "  [OK] Created output/visuals/canvas/" -ForegroundColor Green
}

Write-Host ""

# ----------------------------------------------------------
# Summary
# ----------------------------------------------------------

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  Installation Summary" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  TLDraw SDK is installed LOCALLY in this project directory." -ForegroundColor White
Write-Host "  All packages are in node_modules/ (not global)." -ForegroundColor White
Write-Host ""
Write-Host "  Packages:" -ForegroundColor White
Write-Host "    tldraw          — Core TLDraw SDK" -ForegroundColor Gray
Write-Host "    @tldraw/tldraw  — TLDraw components" -ForegroundColor Gray
Write-Host "    tldraw-cli      — Export to SVG/PNG" -ForegroundColor Gray
Write-Host ""
Write-Host "  Usage in agents:" -ForegroundColor White
Write-Host "    Agents use TLDraw SDK to create visual canvases for" -ForegroundColor Gray
Write-Host "    strategy maps, funnel diagrams, campaign flows," -ForegroundColor Gray
Write-Host "    journey maps, and activity tracking dashboards." -ForegroundColor Gray
Write-Host ""
Write-Host "  No MCP server needed — SDK runs locally." -ForegroundColor Yellow
Write-Host ""
Write-Host "  Developed by 10x.in" -ForegroundColor DarkGray
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
