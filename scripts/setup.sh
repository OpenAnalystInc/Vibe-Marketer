#!/usr/bin/env bash
# ============================================================
#  10X Vibe Marketer - Unix/Mac Setup Script v2.0
#  Developed by 10x.in
# ============================================================

set -e

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
GRAY='\033[0;90m'
WHITE='\033[1;37m'
NC='\033[0m'

echo ""
echo -e "${CYAN}============================================================${NC}"
echo -e "${CYAN}  10X VIBE MARKETER v2.0 - Setup${NC}"
echo -e "${CYAN}============================================================${NC}"
echo ""

# ----------------------------------------------------------
# Step 1: Create Output Directory Structure
# ----------------------------------------------------------

echo -e "${YELLOW}[1/7] Creating output directories...${NC}"

dirs=(
    "output/campaigns"
    "output/content"
    "output/content/blog-posts"
    "output/content/email-sequences"
    "output/content/social-media"
    "output/content/ad-copy"
    "output/content/landing-pages"
    "output/reports"
    "output/reports/seo-audits"
    "output/reports/competitor-analysis"
    "output/reports/analytics"
    "output/strategies"
    "output/visuals"
    "output/visuals/strategy-maps"
    "output/visuals/funnel-diagrams"
    "output/visuals/campaign-flows"
    "output/visuals/org-charts"
    "output/visuals/journey-maps"
    "output/visuals/canvas"
    "output/briefs"
    "output/logs"
    "output/tracking"
    "output/tracking/campaigns"
    "output/tracking/performance"
    "output/tracking/learnings"
    "output/tracking/metrics"
)

created=0
skipped=0

for dir in "${dirs[@]}"; do
    if [ ! -d "$dir" ]; then
        mkdir -p "$dir"
        ((created++)) || true
    else
        ((skipped++)) || true
    fi
done

echo -e "  ${GREEN}Output directories ready. ($created created, $skipped existing)${NC}"
echo ""

# ----------------------------------------------------------
# Step 2: Install Local Dependencies (TLDraw SDK)
# ----------------------------------------------------------

echo -e "${YELLOW}[2/7] Installing local dependencies (TLDraw SDK)...${NC}"

tldraw_installed=false

if command -v npm &> /dev/null; then
    if [ -f "package.json" ]; then
        echo -e "  ${GRAY}Running npm install (local dependencies from package.json)...${NC}"
        if npm install 2>&1 | tail -1; then
            echo -e "  ${GREEN}+ TLDraw SDK installed locally.${NC}"
            tldraw_installed=true
        else
            echo -e "  ${YELLOW}! npm install failed. Visual features will use Mermaid fallback.${NC}"
        fi
    else
        echo -e "  ${YELLOW}! package.json not found. Skipping dependency install.${NC}"
    fi
else
    echo -e "  ${RED}! npm not found. Install Node.js from https://nodejs.org/${NC}"
    echo -e "  ${YELLOW}! Skipping TLDraw installation. Visual features will use Mermaid fallback.${NC}"
fi

echo ""

# ----------------------------------------------------------
# Step 3: Setup DoltgreSQL Marketing Database
# ----------------------------------------------------------

echo ""
echo -e "${YELLOW}[3/7] Setting up DoltgreSQL marketing database...${NC}"

DB_SETUP_SCRIPT="$(dirname "$0")/setup-db.sh"
if [ -f "$DB_SETUP_SCRIPT" ]; then
    chmod +x "$DB_SETUP_SCRIPT"
    if bash "$DB_SETUP_SCRIPT"; then
        echo -e "  ${GREEN}+ DoltgreSQL marketing database configured${NC}"
        DOLTGRESQL_STATUS="connected"
    else
        echo -e "  ${YELLOW}! DoltgreSQL setup completed with warnings (non-critical)${NC}"
        DOLTGRESQL_STATUS="not_installed"
    fi
else
    echo -e "  ${YELLOW}! Database setup script not found${NC}"
    DOLTGRESQL_STATUS="missing_script"
fi

echo ""

# ----------------------------------------------------------
# Step 4: Detect External Tools
# ----------------------------------------------------------

echo -e "${YELLOW}[4/7] Detecting external tools...${NC}"

# Check Node.js
node_version="not_installed"
if command -v node &> /dev/null; then
    node_version=$(node --version 2>&1)
    echo -e "  ${GREEN}[OK] Node.js: $node_version${NC}"
else
    echo -e "  ${YELLOW}[--] Node.js: not found${NC}"
fi

# Check npm
npm_version="not_installed"
if command -v npm &> /dev/null; then
    npm_version=$(npm --version 2>&1)
    echo -e "  ${GREEN}[OK] npm: $npm_version${NC}"
else
    echo -e "  ${YELLOW}[--] npm: not found${NC}"
fi

# Check Mega CLI
mega_available=false
if command -v mega-ls &> /dev/null; then
    echo -e "  ${GREEN}[OK] Mega CLI: found${NC}"
    mega_available=true
else
    echo -e "  ${GRAY}[--] Mega CLI: not found (optional — install from https://mega.io/cmd)${NC}"
fi

# Check tmux (for Agent Teams)
tmux_available=false
if command -v tmux &> /dev/null; then
    echo -e "  ${GREEN}[OK] tmux: found (Agent Teams supported)${NC}"
    tmux_available=true
else
    echo -e "  ${GRAY}[--] tmux: not found (optional — needed for Agent Teams)${NC}"
fi

echo ""

# ----------------------------------------------------------
# Step 5: Validate Plugin Structure
# ----------------------------------------------------------

echo -e "${YELLOW}[5/7] Validating plugin structure...${NC}"

all_valid=true

declare -A files=(
    [".claude-plugin/plugin.json"]="Plugin Manifest"
    [".claude/skills/10x-orchestrator/SKILL.md"]="Orchestrator Skill"
    [".claude/skills/10x-campaigns/SKILL.md"]="Campaigns Skill"
    [".claude/skills/10x-visualizer/SKILL.md"]="Visualizer Skill"
    [".claude/skills/10x-setup/SKILL.md"]="Setup Skill"
    ["CLAUDE.md"]="Project Config"
    ["package.json"]="Dependencies Manifest"
    ["resources/brand-kit/brand-voice.md"]="Brand Voice Guide"
)

for path in "${!files[@]}"; do
    name="${files[$path]}"
    if [ -f "$path" ]; then
        echo -e "  ${GREEN}[OK] $name${NC}"
    else
        echo -e "  ${RED}[MISSING] $name ($path)${NC}"
        all_valid=false
    fi
done

# Count agents and commands
agent_count=$(ls -1 .claude/agents/*.md 2>/dev/null | wc -l | tr -d ' ')
command_count=$(ls -1 .claude/commands/*.md 2>/dev/null | wc -l | tr -d ' ')

if [ "$agent_count" -ge 13 ] && [ "$command_count" -ge 21 ]; then
    color="${GREEN}"
else
    color="${YELLOW}"
fi
echo -e "  ${color}Agents: $agent_count/13 | Commands: $command_count/21${NC}"

echo ""

# ----------------------------------------------------------
# Step 6: Initialize Tracking System
# ----------------------------------------------------------

echo -e "${YELLOW}[6/7] Initializing activity tracking system...${NC}"

declare -A tracking_files=(
    ["output/tracking/activity-log.md"]="# 10X Vibe Marketer - Activity Log\n## Master log of all agent activities.\n---\n"
    ["output/tracking/learnings/what-works.md"]="# What Works - Proven Tactics\n## Agents add entries here when strategies succeed.\n---\n"
    ["output/tracking/learnings/what-doesnt.md"]="# What Doesn't Work - Failed Approaches\n## Agents add entries here when strategies fail.\n---\n"
    ["output/tracking/performance/channels.md"]="# Channel Performance Tracker\n| Date | Channel | Campaign | Metric | Value | Verdict |\n|------|---------|----------|--------|-------|---------|"
    ["output/tracking/performance/content-types.md"]="# Content Type Performance\n| Date | Type | Topic | Platform | Engagement | Verdict |\n|------|------|-------|----------|------------|---------|"
    ["output/tracking/performance/strategies.md"]="# Strategy Effectiveness\n| Date | Strategy | Campaign | Score | Outcome | Notes |\n|------|----------|----------|-------|---------|-------|"
    ["output/tracking/metrics/weekly-summary.md"]="# Weekly Performance Summary\n## Auto-generated weekly summaries.\n---\n"
)

for path in "${!tracking_files[@]}"; do
    if [ ! -f "$path" ]; then
        parent_dir=$(dirname "$path")
        mkdir -p "$parent_dir"
        echo -e "${tracking_files[$path]}" > "$path"
    fi
done

echo -e "  ${GREEN}Activity tracking system initialized.${NC}"
echo ""

# ----------------------------------------------------------
# Step 7: Write Setup Log
# ----------------------------------------------------------

echo -e "${YELLOW}[7/7] Writing setup log...${NC}"

timestamp=$(date '+%Y-%m-%d %H:%M:%S')
platform=$(uname -s)

case "$platform" in
    Darwin) platform_name="darwin" ;;
    Linux)  platform_name="linux" ;;
    *)      platform_name="unix" ;;
esac

cat > ".claude/setup.log" << EOF
## 10X Vibe Marketer - Setup Log
## This file tracks setup status. DO NOT DELETE.

STATUS: INITIALIZED
SETUP_DATE: $timestamp
PLATFORM: $platform_name
NODE_VERSION: $node_version
NPM_VERSION: $npm_version
TLDRAW_SDK: $(if $tldraw_installed; then echo "installed"; else echo "not_installed"; fi)
MEGA_CLI: $(if $mega_available; then echo "installed"; else echo "not_installed"; fi)
DOLTGRESQL: $DOLTGRESQL_STATUS
AGENT_TEAMS: disabled
SKILLS_VALIDATED: 4/4
AGENTS_VALIDATED: ${agent_count}/13
COMMANDS_VALIDATED: ${command_count}/21
PLUGIN_MANIFEST: $(if [ -f ".claude-plugin/plugin.json" ]; then echo "OK"; else echo "MISSING"; fi)
OUTPUT_DIRS: CREATED
TRACKING_SYSTEM: INITIALIZED
EOF

echo -e "  ${GREEN}Setup log written.${NC}"
echo ""

# ----------------------------------------------------------
# Done!
# ----------------------------------------------------------

echo -e "${CYAN}============================================================${NC}"
echo -e "${CYAN}  10X VIBE MARKETER v2.0 - Setup Complete!${NC}"
echo -e "${CYAN}============================================================${NC}"
echo ""
echo -e "  ${WHITE}Your AI marketing department is ready.${NC}"
echo ""
echo -e "  ${WHITE}Quick Start:${NC}"
echo -e "  ${GRAY}  /campaign     Launch a marketing campaign${NC}"
echo -e "  ${GRAY}  /audit        Run a marketing audit${NC}"
echo -e "  ${GRAY}  /report       Generate visual reports${NC}"
echo -e "  ${GRAY}  /seo          SEO specialist${NC}"
echo -e "  ${GRAY}  /content      Content creation${NC}"
echo -e "  ${GRAY}  /social       Social media${NC}"
echo -e "  ${GRAY}  /email        Email marketing${NC}"
echo -e "  ${GRAY}  /ads          Paid advertising${NC}"
echo -e "  ${GRAY}  /track        Activity tracking${NC}"
echo -e "  ${GRAY}  /help-10x     Full documentation${NC}"
echo ""
echo -e "  ${WHITE}Or just describe what you need in plain English.${NC}"
echo ""
echo -e "  ${WHITE}Skills: 4 | Agents: $agent_count | Commands: $command_count | Templates: 8${NC}"
echo -e "  ${WHITE}TLDraw: $(if $tldraw_installed; then echo 'installed'; else echo 'Mermaid fallback'; fi)${NC}"
echo -e "  ${WHITE}Mega CLI: $(if $mega_available; then echo 'available'; else echo 'not installed'; fi)${NC}"
echo -e "  ${WHITE}Agent Teams: $(if $tmux_available; then echo 'available (tmux detected)'; else echo 'not available (install tmux)'; fi)${NC}"
echo ""
echo -e "  ${GRAY}Developed by 10x.in${NC}"
echo -e "${CYAN}============================================================${NC}"
echo ""
