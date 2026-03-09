/**
 * sync-codex.js — Generate .agents/ and .codex/ from .claude/ source files
 *
 * Transforms Claude Code agent/skill files into Codex CLI-compatible format.
 * Source of truth: .claude/ (Claude Code)
 * Generated output: .agents/skills/ (Codex skills) + .codex/ (Codex config)
 *
 * Usage: node scripts/sync-codex.js
 * Or:    npm run sync:codex
 *
 * Developed by 10x.in
 */

const fs = require('fs');
const path = require('path');

const ROOT = path.resolve(__dirname, '..');
const CLAUDE_DIR = path.join(ROOT, '.claude');
const AGENTS_DIR = path.join(ROOT, '.agents');
const SKILLS_DIR = path.join(AGENTS_DIR, 'skills');
const CODEX_DIR = path.join(ROOT, '.codex');

// ─── Agent Name Mapping (slug → display name) ──────────────────────────────

const AGENT_NAMES = {
  'seo-specialist': 'SEO Specialist',
  'copywriter': 'Copywriter',
  'content-strategist': 'Content Strategist',
  'social-media-manager': 'Social Media Manager',
  'email-marketer': 'Email Marketer',
  'outreach-pr-specialist': 'Outreach & PR Specialist',
  'research-analyst': 'Research Analyst',
  'strategy-planner': 'Strategy Planner',
  'paid-ads-specialist': 'Paid Ads Specialist',
  'brand-creative-director': 'Brand Creative Director',
  'funnel-cro-specialist': 'Funnel & CRO Specialist',
  'community-manager': 'Community Manager',
  'quality-judge': 'Quality Judge',
  'platform-linkedin': 'LinkedIn Platform Research',
  'platform-twitter': 'Twitter/X Platform Research',
  'platform-reddit': 'Reddit Platform Research',
  'platform-instagram': 'Instagram Platform Research',
  'platform-facebook': 'Facebook Platform Research',
  'platform-google-ads': 'Google Ads Platform Research',
  'platform-google-keywords': 'Google Keywords Research',
  'platform-youtube': 'YouTube Platform Research',
  'platform-pinterest': 'Pinterest Platform Research',
  'platform-tiktok': 'TikTok Platform Research',
  'platform-quora': 'Quora Platform Research',
  'platform-medium': 'Medium Platform Research',
  'platform-producthunt': 'Product Hunt Platform Research',

  // New marketing department agents (v2.6)
  'geo-specialist': 'GEO/AEO Specialist',
  'competitive-intel-analyst': 'Competitive Intelligence Analyst',
  'marketing-automation-specialist': 'Marketing Automation Specialist',
  'crm-specialist': 'CRM Specialist',
  'martech-architect': 'MarTech Architect',
  'crisis-comms-specialist': 'Crisis Communications Specialist',
  'content-editor': 'Content Editor',
  'podcast-specialist': 'Podcast Specialist',
  'video-marketing-specialist': 'Video Marketing Specialist',
  'affiliate-specialist': 'Affiliate Specialist',
  'competitive-analyst': 'Competitive Analyst',
  'trend-forecaster': 'Trend Forecaster',
  'data-analyst': 'Data Analyst',

  // Meta/utility agents (v2.6)
  'context-optimizer': 'Context Optimizer',
  'knowledge-synthesizer': 'Knowledge Synthesizer',
  'prompt-optimizer': 'Prompt Optimizer',
};

const AUTO_GENERATED_HEADER = '<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:codex -->\n\n';

// ─── YAML Helpers ───────────────────────────────────────────────────────────

function parseFrontmatter(content) {
  const match = content.match(/^---\r?\n([\s\S]*?)\r?\n---\r?\n?([\s\S]*)$/);
  if (!match) return { frontmatter: {}, body: content };

  const rawYaml = match[1];
  const body = match[2];
  const frontmatter = {};

  // Simple YAML parser for flat key-value pairs
  for (const line of rawYaml.split('\n')) {
    const kv = line.match(/^(\w[\w-]*)\s*:\s*"?(.*?)"?\s*$/);
    if (kv) {
      frontmatter[kv[1]] = kv[2];
    }
  }

  return { frontmatter, body, rawYaml };
}

// ─── Directory Helpers ──────────────────────────────────────────────────────

function ensureDir(dirPath) {
  if (!fs.existsSync(dirPath)) {
    fs.mkdirSync(dirPath, { recursive: true });
  }
}

function cleanDir(dirPath) {
  if (fs.existsSync(dirPath)) {
    fs.rmSync(dirPath, { recursive: true, force: true });
  }
  fs.mkdirSync(dirPath, { recursive: true });
}

function copyDirRecursive(src, dest) {
  ensureDir(dest);
  const entries = fs.readdirSync(src, { withFileTypes: true });
  for (const entry of entries) {
    const srcPath = path.join(src, entry.name);
    const destPath = path.join(dest, entry.name);
    if (entry.isDirectory()) {
      copyDirRecursive(srcPath, destPath);
    } else {
      fs.copyFileSync(srcPath, destPath);
    }
  }
}

// ─── Build Codex SKILL.md Content ───────────────────────────────────────────

function buildCodexSkillMd(agentSlug, description, body) {
  const displayName = AGENT_NAMES[agentSlug] || agentSlug;

  // Truncate description to 500 chars if longer
  const truncatedDesc = description.length > 500
    ? description.substring(0, 497) + '...'
    : description;

  // Truncate name to 100 chars if longer
  const truncatedName = displayName.length > 100
    ? displayName.substring(0, 100)
    : displayName;

  let content = AUTO_GENERATED_HEADER;
  content += '---\n';
  content += `name: "${truncatedName}"\n`;
  content += `description: "${truncatedDesc}"\n`;
  content += '---\n\n';
  content += body;

  return content;
}

// ─── Sync Agents → .agents/skills/{agent-name}/SKILL.md ────────────────────

function syncAgents() {
  const srcDir = path.join(CLAUDE_DIR, 'agents');

  if (!fs.existsSync(srcDir)) {
    console.log('  [skip] .claude/agents/ not found');
    return 0;
  }

  const files = fs.readdirSync(srcDir).filter(f => f.endsWith('.md'));
  let count = 0;

  for (const file of files) {
    const srcPath = path.join(srcDir, file);
    const content = fs.readFileSync(srcPath, 'utf8');
    const { frontmatter, body } = parseFrontmatter(content);

    const agentSlug = frontmatter.name || path.basename(file, '.md');
    const description = frontmatter.description || '';

    // Create .agents/skills/{agent-name}/SKILL.md
    const agentSkillDir = path.join(SKILLS_DIR, agentSlug);
    ensureDir(agentSkillDir);

    const skillContent = buildCodexSkillMd(agentSlug, description, body);
    fs.writeFileSync(path.join(agentSkillDir, 'SKILL.md'), skillContent, 'utf8');
    count++;
  }

  return count;
}

// ─── Sync Skills → .agents/skills/ ─────────────────────────────────────────

function syncSkills() {
  const srcDir = path.join(CLAUDE_DIR, 'skills');

  if (!fs.existsSync(srcDir)) {
    console.log('  [skip] .claude/skills/ not found');
    return 0;
  }

  copyDirRecursive(srcDir, SKILLS_DIR);

  // Count skill directories copied
  const skillDirs = fs.readdirSync(srcDir, { withFileTypes: true })
    .filter(e => e.isDirectory()).length;
  return skillDirs;
}

// ─── Generate .codex/config.toml ────────────────────────────────────────────

function generateConfig() {
  ensureDir(CODEX_DIR);
  const configPath = path.join(CODEX_DIR, 'config.toml');

  // Don't overwrite if user has customized it
  if (fs.existsSync(configPath)) {
    return false;
  }

  const tomlContent = `# 10X Vibe Marketer — Codex Configuration
# Auto-generated. Source of truth: .claude/

[project]
model = "o4-mini"
project_doc_max_bytes = 32768
project_doc_fallback_filenames = ["CLAUDE.md"]

[permissions]
read = "allow"
write = "allow"
bash = "allow"
web_search = "allow"
web_fetch = "allow"

# MCP servers (uncomment and configure as needed)
# [mcp_servers.marketing-db]
# command = "npx"
# args = ["-y", "@anthropic/mcp-postgres", "postgresql://localhost:5432/marketing"]
`;

  fs.writeFileSync(configPath, tomlContent, 'utf8');
  return true;
}

// ─── Generate AGENTS.md ─────────────────────────────────────────────────────

function generateAgentsMd() {
  const agentsMdPath = path.join(ROOT, 'AGENTS.md');

  // Don't overwrite if it already exists
  if (fs.existsSync(agentsMdPath)) {
    return false;
  }

  // Read CLAUDE.md to build a condensed version
  const claudeMdPath = path.join(ROOT, 'CLAUDE.md');
  if (!fs.existsSync(claudeMdPath)) {
    // No CLAUDE.md — create a minimal AGENTS.md
    const minimal = AUTO_GENERATED_HEADER +
      '# 10X Vibe Marketer\n\n' +
      'An autonomous marketing agency powered by agent swarms.\n\n' +
      'When using Codex CLI, each department agent is available as a skill in `.agents/skills/`. ' +
      'For multi-agent orchestration, use the OpenAI Agents SDK.\n';
    fs.writeFileSync(agentsMdPath, minimal, 'utf8');
    return true;
  }

  const claudeContent = fs.readFileSync(claudeMdPath, 'utf8');
  const lines = claudeContent.split(/\r?\n/);

  // Build AGENTS.md by selectively including sections from CLAUDE.md
  let output = '';

  // Track which sections to include/exclude
  let inSection = '';
  let skipSection = false;
  let inArchitectureDiagram = false;
  let inCodeBlock = false;

  // Sections to REMOVE
  const removeSections = [
    '## Architecture',
    '## Tech Stack',
    '## OpenCode Compatibility',
  ];

  // Sections to include (everything else by default)
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];

    // Track code blocks (```)
    if (line.trim().startsWith('```')) {
      inCodeBlock = !inCodeBlock;
    }

    // Detect section headers (## level)
    if (!inCodeBlock && line.match(/^##\s+/)) {
      inSection = line.trim();
      skipSection = removeSections.some(s => inSection.startsWith(s));
    }

    if (skipSection) continue;

    output += line + '\n';
  }

  // Post-process: replace swarm-specific language in "How It Works"
  output = output.replace(
    /##\s+How It Works[\s\S]*?(?=\n##\s)/,
    (match) => {
      // Replace the How It Works section content
      return `## How It Works

1. **You describe what you need** — "Create a content strategy for my SaaS product" or just use a slash command
2. **The 10x CMO analyzes your request** — classifies it, identifies the right department
3. **CMO lists assumptions and asks clarifying questions** — multiple-choice, never open-ended
4. **Specialist agents execute step-by-step instructions** — any model can execute
5. **Quality Judge evaluates everything** before delivery (score 0-100)
6. **Deliverables land in \`output/\`** — reports, content, strategies, visuals, tracking data

When using Codex CLI, each department agent is available as a skill in \`.agents/skills/\`. For multi-agent orchestration, use the OpenAI Agents SDK.

`;
    }
  );

  // Add header comment after banner
  // Find the end of the banner (after the closing ```)
  const bannerEndIdx = output.indexOf('```\n\n');
  if (bannerEndIdx !== -1) {
    const insertPos = bannerEndIdx + 4; // after ```\n
    output = output.substring(0, insertPos) +
      '\n<!-- This file is the Codex CLI project instruction file. For Claude Code, see CLAUDE.md -->\n\n' +
      output.substring(insertPos);
  } else {
    // No banner found, add at the very top
    output = '<!-- This file is the Codex CLI project instruction file. For Claude Code, see CLAUDE.md -->\n\n' + output;
  }

  // Ensure total size is under 32 KiB
  const MAX_SIZE = 32 * 1024;
  if (Buffer.byteLength(output, 'utf8') > MAX_SIZE) {
    // Truncate to fit — cut from the end, add a note
    while (Buffer.byteLength(output, 'utf8') > MAX_SIZE - 200) {
      // Remove last line
      const lastNewline = output.lastIndexOf('\n', output.length - 2);
      if (lastNewline === -1) break;
      output = output.substring(0, lastNewline + 1);
    }
    output += '\n---\n\n*[Truncated to fit 32 KiB limit. See CLAUDE.md for full documentation.]*\n\n*Developed by 10x.in*\n';
  }

  fs.writeFileSync(agentsMdPath, output, 'utf8');
  return true;
}

// ─── Main ───────────────────────────────────────────────────────────────────

function main() {
  console.log('');
  console.log('  10X Vibe Marketer \u2014 Codex Sync');
  console.log('  \u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500');
  console.log('');
  console.log('  Source:  .claude/');
  console.log('  Target:  .agents/ + .codex/');
  console.log('');

  // Clean .agents/skills/ directory for fresh sync (preserve .agents/ root)
  if (fs.existsSync(SKILLS_DIR)) {
    fs.rmSync(SKILLS_DIR, { recursive: true, force: true });
  }
  ensureDir(SKILLS_DIR);

  // Sync agent skills
  console.log('  Syncing agent skills...');
  const agentCount = syncAgents();
  console.log(`  \u2713 ${agentCount} agent skills synced`);

  // Sync orchestrator/other skills
  console.log('  Syncing orchestrator skills...');
  const skillCount = syncSkills();
  console.log(`  \u2713 ${skillCount} skill${skillCount === 1 ? '' : 's'} synced`);

  // Generate .codex/config.toml
  console.log('  Generating config...');
  const configCreated = generateConfig();
  console.log(`  \u2713 .codex/config.toml ${configCreated ? 'created' : 'already exists'}`);

  // Generate AGENTS.md
  console.log('  Generating AGENTS.md...');
  const agentsMdCreated = generateAgentsMd();
  console.log(`  \u2713 AGENTS.md ${agentsMdCreated ? 'created' : 'already exists'}`);

  console.log('');
  console.log('  \u2500\u2500\u2500 Sync Complete \u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500\u2500');
  console.log(`  Agent Skills: ${agentCount}`);
  console.log(`  Other Skills: ${skillCount}`);
  console.log('  Config:       .codex/config.toml');
  console.log('  Instructions: AGENTS.md');
  console.log('');
  console.log('  .agents/ and .codex/ are ready for Codex CLI.');
  console.log('  .claude/ remains unchanged for Claude Code.');
  console.log('');
}

main();
