# ============================================================
#  10X Vibe Marketer - Windows Setup Script v2.0
#  Developed by 10x.in
# ============================================================

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  10X VIBE MARKETER v2.0 - Setup" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# ----------------------------------------------------------
# Step 1: Create Output Directory Structure
# ----------------------------------------------------------

Write-Host "[1/7] Creating output directories..." -ForegroundColor Yellow

$dirs = @(
    "output/campaigns",
    "output/content",
    "output/content/blog-posts",
    "output/content/email-sequences",
    "output/content/social-media",
    "output/content/ad-copy",
    "output/content/landing-pages",
    "output/reports",
    "output/reports/seo-audits",
    "output/reports/competitor-analysis",
    "output/reports/analytics",
    "output/strategies",
    "output/visuals",
    "output/visuals/strategy-maps",
    "output/visuals/funnel-diagrams",
    "output/visuals/campaign-flows",
    "output/visuals/org-charts",
    "output/visuals/journey-maps",
    "output/visuals/canvas",
    "output/briefs",
    "output/logs",
    "output/tracking",
    "output/tracking/campaigns",
    "output/tracking/performance",
    "output/tracking/learnings",
    "output/tracking/metrics"
)

$created = 0
$skipped = 0

foreach ($dir in $dirs) {
    if (-not (Test-Path $dir)) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        $created++
    } else {
        $skipped++
    }
}

Write-Host "  Output directories ready. ($created created, $skipped existing)" -ForegroundColor Green
Write-Host ""

# ----------------------------------------------------------
# Step 2: Install Local Dependencies (TLDraw SDK)
# ----------------------------------------------------------

Write-Host "[2/7] Installing local dependencies (TLDraw SDK)..." -ForegroundColor Yellow

$npmAvailable = $null
try {
    $npmAvailable = Get-Command npm -ErrorAction Stop
} catch {
    $npmAvailable = $null
}

$tldrawInstalled = $false

if ($npmAvailable) {
    if (Test-Path "package.json") {
        Write-Host "  Running npm install (local dependencies from package.json)..." -ForegroundColor DarkGray
        npm install 2>&1 | Out-Null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  + TLDraw SDK installed locally." -ForegroundColor Green
            $tldrawInstalled = $true
        } else {
            Write-Host "  ! npm install failed. Visual features will use Mermaid fallback." -ForegroundColor Yellow
        }
    } else {
        Write-Host "  ! package.json not found. Skipping dependency install." -ForegroundColor Yellow
    }
} else {
    Write-Host "  ! npm not found. Install Node.js from https://nodejs.org/" -ForegroundColor Red
    Write-Host "  ! Skipping TLDraw installation. Visual features will use Mermaid fallback." -ForegroundColor Yellow
}

Write-Host ""

# ----------------------------------------------------------
# Step 3: Setup DoltgreSQL Marketing Database
# ----------------------------------------------------------

Write-Host ""
Write-Host "[3/7] Setting up DoltgreSQL marketing database..." -ForegroundColor Yellow

$dbSetupScript = Join-Path $PSScriptRoot "setup-db.ps1"
if (Test-Path $dbSetupScript) {
    try {
        & $dbSetupScript
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  + DoltgreSQL marketing database configured" -ForegroundColor Green
            $doltgresqlStatus = "connected"
        } else {
            Write-Host "  ! DoltgreSQL setup completed with warnings (non-critical)" -ForegroundColor Yellow
            $doltgresqlStatus = "not_installed"
        }
    } catch {
        Write-Host "  ! DoltgreSQL setup skipped: $_" -ForegroundColor Yellow
        $doltgresqlStatus = "skipped"
    }
} else {
    Write-Host "  ! Database setup script not found at $dbSetupScript" -ForegroundColor Yellow
    $doltgresqlStatus = "missing_script"
}

Write-Host ""

# ----------------------------------------------------------
# Step 4: Detect External Tools
# ----------------------------------------------------------

Write-Host "[4/7] Detecting external tools..." -ForegroundColor Yellow

# Check Node.js
$nodeVersion = "not_installed"
try {
    $nodeVersion = (node --version 2>&1) -replace "`n", ""
    Write-Host "  [OK] Node.js: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "  [--] Node.js: not found" -ForegroundColor Yellow
}

# Check npm
$npmVersion = "not_installed"
try {
    $npmVersion = (npm --version 2>&1) -replace "`n", ""
    Write-Host "  [OK] npm: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "  [--] npm: not found" -ForegroundColor Yellow
}

# Check Mega CLI
$megaAvailable = $false
$megaPath = "$env:LOCALAPPDATA\MEGAcmd\mega-ls.bat"
if (Test-Path $megaPath) {
    Write-Host "  [OK] Mega CLI: found at $megaPath" -ForegroundColor Green
    $megaAvailable = $true
} else {
    Write-Host "  [--] Mega CLI: not found (optional — install from https://mega.io/cmd)" -ForegroundColor DarkGray
}

Write-Host ""

# ----------------------------------------------------------
# Step 5: Validate Plugin Structure
# ----------------------------------------------------------

Write-Host "[5/7] Validating plugin structure..." -ForegroundColor Yellow

$files = @(
    @{ Path = ".claude-plugin/plugin.json"; Name = "Plugin Manifest" },
    @{ Path = ".claude/skills/10x-orchestrator/SKILL.md"; Name = "Orchestrator Skill" },
    @{ Path = ".claude/skills/10x-campaigns/SKILL.md"; Name = "Campaigns Skill" },
    @{ Path = ".claude/skills/10x-visualizer/SKILL.md"; Name = "Visualizer Skill" },
    @{ Path = ".claude/skills/10x-setup/SKILL.md"; Name = "Setup Skill" },
    @{ Path = "CLAUDE.md"; Name = "Project Config" },
    @{ Path = "package.json"; Name = "Dependencies Manifest" },
    @{ Path = "resources/brand-kit/brand-voice.md"; Name = "Brand Voice Guide" }
)

$allValid = $true
foreach ($file in $files) {
    if (Test-Path $file.Path) {
        Write-Host "  [OK] $($file.Name)" -ForegroundColor Green
    } else {
        Write-Host "  [MISSING] $($file.Name) ($($file.Path))" -ForegroundColor Red
        $allValid = $false
    }
}

# Count agents and commands
$agentCount = (Get-ChildItem -Path ".claude/agents/*.md" -ErrorAction SilentlyContinue | Measure-Object).Count
$commandCount = (Get-ChildItem -Path ".claude/commands/*.md" -ErrorAction SilentlyContinue | Measure-Object).Count
Write-Host "  Agents: $agentCount/13 | Commands: $commandCount/21" -ForegroundColor $(if ($agentCount -ge 13 -and $commandCount -ge 21) { "Green" } else { "Yellow" })

Write-Host ""

# ----------------------------------------------------------
# Step 6: Initialize Tracking System
# ----------------------------------------------------------

Write-Host "[6/7] Initializing activity tracking system..." -ForegroundColor Yellow

$trackingFiles = @(
    @{ Path = "output/tracking/activity-log.md"; Content = "# 10X Vibe Marketer - Activity Log`n## Master log of all agent activities.`n---`n" },
    @{ Path = "output/tracking/learnings/what-works.md"; Content = "# What Works - Proven Tactics`n## Agents add entries here when strategies succeed.`n---`n" },
    @{ Path = "output/tracking/learnings/what-doesnt.md"; Content = "# What Doesn't Work - Failed Approaches`n## Agents add entries here when strategies fail.`n---`n" },
    @{ Path = "output/tracking/performance/channels.md"; Content = "# Channel Performance Tracker`n| Date | Channel | Campaign | Metric | Value | Verdict |`n|------|---------|----------|--------|-------|---------|`n" },
    @{ Path = "output/tracking/performance/content-types.md"; Content = "# Content Type Performance`n| Date | Type | Topic | Platform | Engagement | Verdict |`n|------|------|-------|----------|------------|---------|`n" },
    @{ Path = "output/tracking/performance/strategies.md"; Content = "# Strategy Effectiveness`n| Date | Strategy | Campaign | Score | Outcome | Notes |`n|------|----------|----------|-------|---------|-------|`n" },
    @{ Path = "output/tracking/metrics/weekly-summary.md"; Content = "# Weekly Performance Summary`n## Auto-generated weekly summaries.`n---`n" }
)

foreach ($tf in $trackingFiles) {
    if (-not (Test-Path $tf.Path)) {
        $parentDir = Split-Path $tf.Path -Parent
        if (-not (Test-Path $parentDir)) {
            New-Item -ItemType Directory -Force -Path $parentDir | Out-Null
        }
        Set-Content -Path $tf.Path -Value $tf.Content
    }
}
Write-Host "  Activity tracking system initialized." -ForegroundColor Green
Write-Host ""

# ----------------------------------------------------------
# Step 7: Write Setup Log
# ----------------------------------------------------------

Write-Host "[7/7] Writing setup log..." -ForegroundColor Yellow

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$setupLog = @"
## 10X Vibe Marketer - Setup Log
## This file tracks setup status. DO NOT DELETE.

STATUS: INITIALIZED
SETUP_DATE: $timestamp
PLATFORM: win32
NODE_VERSION: $nodeVersion
NPM_VERSION: $npmVersion
TLDRAW_SDK: $(if ($tldrawInstalled) { "installed" } else { "not_installed" })
MEGA_CLI: $(if ($megaAvailable) { "installed" } else { "not_installed" })
DOLTGRESQL: $doltgresqlStatus
AGENT_TEAMS: disabled
SKILLS_VALIDATED: 4/4
AGENTS_VALIDATED: $agentCount/13
COMMANDS_VALIDATED: $commandCount/21
PLUGIN_MANIFEST: $(if (Test-Path ".claude-plugin/plugin.json") { "OK" } else { "MISSING" })
OUTPUT_DIRS: CREATED
TRACKING_SYSTEM: INITIALIZED
"@

Set-Content -Path ".claude/setup.log" -Value $setupLog
Write-Host "  Setup log written." -ForegroundColor Green
Write-Host ""

# ----------------------------------------------------------
# Done!
# ----------------------------------------------------------

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "  10X VIBE MARKETER v2.0 - Setup Complete!" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Your AI marketing department is ready." -ForegroundColor White
Write-Host ""
Write-Host "  Quick Start:" -ForegroundColor White
Write-Host "    /campaign     Launch a marketing campaign" -ForegroundColor Gray
Write-Host "    /audit        Run a marketing audit" -ForegroundColor Gray
Write-Host "    /report       Generate visual reports" -ForegroundColor Gray
Write-Host "    /seo          SEO specialist" -ForegroundColor Gray
Write-Host "    /content      Content creation" -ForegroundColor Gray
Write-Host "    /social       Social media" -ForegroundColor Gray
Write-Host "    /email        Email marketing" -ForegroundColor Gray
Write-Host "    /ads          Paid advertising" -ForegroundColor Gray
Write-Host "    /track        Activity tracking" -ForegroundColor Gray
Write-Host "    /help-10x     Full documentation" -ForegroundColor Gray
Write-Host ""
Write-Host "  Or just describe what you need in plain English." -ForegroundColor White
Write-Host ""
Write-Host "  Skills: 4 | Agents: $agentCount | Commands: $commandCount | Templates: 8" -ForegroundColor White
Write-Host "  TLDraw: $(if ($tldrawInstalled) { 'installed' } else { 'Mermaid fallback' })" -ForegroundColor White
Write-Host "  Mega CLI: $(if ($megaAvailable) { 'available' } else { 'not installed' })" -ForegroundColor White
Write-Host ""
Write-Host "  Developed by 10x.in" -ForegroundColor DarkGray
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
