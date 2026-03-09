/**
 * sync-opencode.js — Generate .opencode/ directory from .claude/ source files
 *
 * Transforms Claude Code agent/command/skill files into OpenCode-compatible format.
 * Source of truth: .claude/ (Claude Code)
 * Generated output: .opencode/ (OpenCode)
 *
 * Usage: node scripts/sync-opencode.js
 * Or:    npm run sync:opencode
 *
 * Developed by 10x.in
 */

const fs = require('fs');
const path = require('path');

const ROOT = path.resolve(__dirname, '..');
const CLAUDE_DIR = path.join(ROOT, '.claude');
const OPENCODE_DIR = path.join(ROOT, '.opencode');

// ─── Agent Configuration Map ────────────────────────────────────────────────

const AGENT_CONFIG = {
  // Department agents — sonnet, full tools
  'seo-specialist':        { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'copywriter':            { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'content-strategist':    { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'social-media-manager':  { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'email-marketer':        { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'outreach-pr-specialist':{ model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'research-analyst':      { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'strategy-planner':      { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'paid-ads-specialist':   { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'brand-creative-director':{ model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'funnel-cro-specialist': { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'community-manager':     { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },

  // Platform agents — sonnet tier
  'platform-linkedin':         { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-twitter':          { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-reddit':           { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-instagram':        { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-facebook':         { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-google-ads':       { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-google-keywords':  { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-youtube':          { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-pinterest':        { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },
  'platform-tiktok':           { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'platform' },

  // Platform agents — haiku tier
  'platform-quora':       { model: 'anthropic/claude-haiku-4-5-20251001', tier: 'platform' },
  'platform-medium':      { model: 'anthropic/claude-haiku-4-5-20251001', tier: 'platform' },
  'platform-producthunt': { model: 'anthropic/claude-haiku-4-5-20251001', tier: 'platform' },

  // Quality judge — sonnet, restricted tools
  'quality-judge': { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'judge' },

  // New marketing department agents (v2.6)
  'geo-specialist':                  { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'competitive-intel-analyst':       { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'marketing-automation-specialist': { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'crm-specialist':                  { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'martech-architect':               { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'crisis-comms-specialist':         { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'content-editor':                  { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'podcast-specialist':              { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'video-marketing-specialist':      { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'affiliate-specialist':            { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'competitive-analyst':             { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'trend-forecaster':                { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },
  'data-analyst':                    { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'department' },

  // Meta/utility agents (v2.6)
  'context-optimizer':               { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'utility' },
  'knowledge-synthesizer':           { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'utility' },
  'prompt-optimizer':                { model: 'anthropic/claude-sonnet-4-5-20250929', tier: 'utility' },
};

// Tool presets — ALL agents get FULL tool access with correct OpenCode tool names
// The agent's markdown instructions guide behavior, YAML does NOT restrict capabilities
// This preserves the full swarm architecture where any agent can spawn sub-agents
//
// OpenCode built-in tools (from https://opencode.ai/docs/tools/):
//   bash, edit, write, read, grep, glob, list, lsp, patch,
//   skill, todowrite, todoread, webfetch, websearch, question, task
const FULL_TOOLS = {
  read: true,
  write: true,
  edit: true,
  bash: true,
  glob: true,
  grep: true,
  list: true,
  patch: true,
  skill: true,
  todoread: true,
  todowrite: true,
  webfetch: true,
  websearch: true,
  question: true,
  task: true,
  lsp: true,
};

const TOOL_PRESETS = {
  department: { ...FULL_TOOLS },
  platform:   { ...FULL_TOOLS },
  judge:      { ...FULL_TOOLS },
};

// Permission presets — all agents get full permissions for all configurable operations
// OpenCode permissions (from https://opencode.ai/docs/permissions/):
//   read, edit, glob, grep, list, bash, task, skill, lsp,
//   todoread, todowrite, webfetch, websearch, codesearch, external_directory
const FULL_PERMISSIONS = { '*': 'allow' };

const PERMISSION_PRESETS = {
  department: { ...FULL_PERMISSIONS },
  platform:   { ...FULL_PERMISSIONS },
  judge:      { ...FULL_PERMISSIONS },
};

const AUTO_GENERATED_HEADER = '<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->\n\n';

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

function serializeToolsYaml(tools, indent) {
  let yaml = '';
  for (const [key, value] of Object.entries(tools)) {
    yaml += `${indent}${key}: ${value}\n`;
  }
  return yaml;
}

function buildOpenCodeAgentFrontmatter(description, config) {
  const tools = TOOL_PRESETS[config.tier] || TOOL_PRESETS.department;
  const permissions = PERMISSION_PRESETS[config.tier] || PERMISSION_PRESETS.department;

  let yaml = '---\n';
  yaml += `description: ${JSON.stringify(description)}\n`;
  yaml += `mode: subagent\n`;
  yaml += `model: ${config.model}\n`;
  yaml += `tools:\n`;
  for (const [key, value] of Object.entries(tools)) {
    yaml += `  ${key}: ${value}\n`;
  }
  yaml += `permissions:\n`;
  for (const [key, value] of Object.entries(permissions)) {
    const yamlKey = key.includes('*') ? `"${key}"` : key;
    yaml += `  ${yamlKey}: ${value}\n`;
  }
  yaml += '---\n';
  return yaml;
}

// ─── Directory Helpers ──────────────────────────────────────────────────────

function ensureDir(dirPath) {
  if (!fs.existsSync(dirPath)) {
    fs.mkdirSync(dirPath, { recursive: true });
  }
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

// ─── Sync Agents ────────────────────────────────────────────────────────────

function syncAgents() {
  const srcDir = path.join(CLAUDE_DIR, 'agents');
  const destDir = path.join(OPENCODE_DIR, 'agents');
  ensureDir(destDir);

  if (!fs.existsSync(srcDir)) {
    console.log('  [skip] .claude/agents/ not found');
    return 0;
  }

  const files = fs.readdirSync(srcDir).filter(f => f.endsWith('.md'));
  let count = 0;

  for (const file of files) {
    const srcPath = path.join(srcDir, file);
    const destPath = path.join(destDir, file);
    const content = fs.readFileSync(srcPath, 'utf8');
    const { frontmatter, body } = parseFrontmatter(content);

    const agentName = frontmatter.name || path.basename(file, '.md');
    const description = frontmatter.description || '';
    const config = AGENT_CONFIG[agentName];

    if (!config) {
      // Unknown agent — copy as-is with basic frontmatter
      const basicFm = `---\ndescription: ${JSON.stringify(description)}\nmode: subagent\nmodel: anthropic/claude-sonnet-4-5-20250929\n---\n`;
      fs.writeFileSync(destPath, AUTO_GENERATED_HEADER + basicFm + body, 'utf8');
      count++;
      continue;
    }

    const newFrontmatter = buildOpenCodeAgentFrontmatter(description, config);
    fs.writeFileSync(destPath, AUTO_GENERATED_HEADER + newFrontmatter + body, 'utf8');
    count++;
  }

  return count;
}

// ─── Sync Commands ──────────────────────────────────────────────────────────

function syncCommands() {
  const srcDir = path.join(CLAUDE_DIR, 'commands');
  const destDir = path.join(OPENCODE_DIR, 'commands');
  ensureDir(destDir);

  if (!fs.existsSync(srcDir)) {
    console.log('  [skip] .claude/commands/ not found');
    return 0;
  }

  const files = fs.readdirSync(srcDir).filter(f => f.endsWith('.md'));
  let count = 0;

  for (const file of files) {
    const srcPath = path.join(srcDir, file);
    const destPath = path.join(destDir, file);
    const content = fs.readFileSync(srcPath, 'utf8');

    // Check if file already has frontmatter
    const { frontmatter, body } = parseFrontmatter(content);
    let description = frontmatter.description || '';

    // If no description in frontmatter, extract from first heading
    if (!description) {
      const headingMatch = content.match(/^#\s+\/[\w-]+\s*[-—]\s*(.+)$/m);
      if (headingMatch) {
        description = headingMatch[1].trim();
      } else {
        description = path.basename(file, '.md');
      }
    }

    // Build OpenCode command file
    const bodyContent = frontmatter.description ? body : content;
    const newFrontmatter = `---\ndescription: ${JSON.stringify(description)}\n---\n`;
    fs.writeFileSync(destPath, AUTO_GENERATED_HEADER + newFrontmatter + bodyContent, 'utf8');
    count++;
  }

  return count;
}

// ─── Sync Skills ────────────────────────────────────────────────────────────

function syncSkills() {
  const srcDir = path.join(CLAUDE_DIR, 'skills');
  const destDir = path.join(OPENCODE_DIR, 'skills');

  if (!fs.existsSync(srcDir)) {
    console.log('  [skip] .claude/skills/ not found');
    return 0;
  }

  copyDirRecursive(srcDir, destDir);

  // Count skill directories
  const skillDirs = fs.readdirSync(srcDir, { withFileTypes: true })
    .filter(e => e.isDirectory()).length;
  return skillDirs;
}

// ─── Generate opencode.json ─────────────────────────────────────────────────

function generateConfig() {
  const configPath = path.join(ROOT, 'opencode.json');

  // Don't overwrite if user has customized it
  if (fs.existsSync(configPath)) {
    console.log('  [skip] opencode.json already exists');
    return false;
  }

  const config = {
    instructions: ['CLAUDE.md'],
    model: 'anthropic/claude-sonnet-4-5-20250929'
  };

  fs.writeFileSync(configPath, JSON.stringify(config, null, 2) + '\n', 'utf8');
  return true;
}

// ─── Main ───────────────────────────────────────────────────────────────────

function main() {
  console.log('');
  console.log('  10X Vibe Marketer — OpenCode Sync');
  console.log('  ─────────────────────────────────');
  console.log('');
  console.log('  Source:  .claude/');
  console.log('  Target:  .opencode/');
  console.log('');

  // Clean .opencode/ directory for fresh sync
  if (fs.existsSync(OPENCODE_DIR)) {
    fs.rmSync(OPENCODE_DIR, { recursive: true, force: true });
  }
  ensureDir(OPENCODE_DIR);

  // Sync each category
  console.log('  Syncing agents...');
  const agentCount = syncAgents();
  console.log(`  ✓ ${agentCount} agents synced`);

  console.log('  Syncing commands...');
  const commandCount = syncCommands();
  console.log(`  ✓ ${commandCount} commands synced`);

  console.log('  Syncing skills...');
  const skillCount = syncSkills();
  console.log(`  ✓ ${skillCount} skills synced`);

  console.log('  Generating config...');
  const configCreated = generateConfig();
  console.log(`  ✓ opencode.json ${configCreated ? 'created' : 'already exists'}`);

  console.log('');
  console.log('  ─── Sync Complete ───────────────');
  console.log(`  Agents:   ${agentCount}`);
  console.log(`  Commands: ${commandCount}`);
  console.log(`  Skills:   ${skillCount}`);
  console.log('');
  console.log('  .opencode/ is ready for OpenCode.');
  console.log('  .claude/ remains unchanged for Claude Code.');
  console.log('');
}

main();
