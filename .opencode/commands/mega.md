<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Access Mega cloud resources"
---

# /mega - Mega Cloud Resources

Access marketing courses, templates, swipe files, and reference materials from your Mega cloud storage. Uses Mega CLI (mega-cmd) to browse and download resources.

## Instructions

When the user runs `/mega`, follow these steps:

### Step 1: Check Mega CLI Availability

Verify that `mega-cmd` is installed and the user is logged in:

```bash
# Check if mega-cmd is available
mega-version
# Check login status
mega-whoami
```

**If mega-cmd is not installed:**
```
============================================
  MEGA CLOUD — Setup Required
============================================

  Mega CLI (mega-cmd) is not installed.

  To install:

  Windows:  Download from https://mega.io/cmd
            Or: winget install Mega.MEGAcmd

  macOS:    brew install megacmd

  Linux:    See https://mega.io/cmd for your distro

  After installing, log in:
    mega-login your@email.com yourpassword

  Then run /mega again.
============================================
```

**If not logged in:**
Prompt the user to log in with `mega-login`.

### Step 2: Determine Mega Task

If the user provided an argument (e.g., `/mega browse`), skip to Step 3 with that selection.

Otherwise, use `AskUserQuestion` to present options:

```
AskUserQuestion({
  questions: [{
    question: "What would you like to do with your Mega cloud resources?",
    header: "Mega Cloud",
    options: [
      { label: "Browse Resources", description: "List folders and files in your Mega cloud storage" },
      { label: "Download Templates", description: "Download marketing templates and frameworks to use locally" },
      { label: "Download Courses", description: "Access marketing courses and training materials" },
      { label: "Download Swipe Files", description: "Get copywriting swipe files, ad examples, and reference materials" },
      { label: "Sync Folder", description: "Sync a Mega folder with your local project for ongoing access" },
      { label: "Upload Outputs", description: "Upload generated deliverables from output/ to your Mega cloud for backup" },
      { label: "Search Files", description: "Search for specific files or folders in your Mega storage" }
    ],
    multiSelect: false
  }]
})
```

### Step 3: Argument Mapping

| Argument | Task Type |
|----------|-----------|
| `browse` or `list` or `ls` | Browse Resources |
| `templates` or `template` | Download Templates |
| `courses` or `course` or `learn` | Download Courses |
| `swipe` or `swipe-files` or `examples` | Download Swipe Files |
| `sync` | Sync Folder |
| `upload` or `backup` | Upload Outputs |
| `search` or `find` | Search Files |

### Step 4: Execute Mega Operations

#### Browse Resources

```bash
# List root directory
mega-ls /

# List specific marketing folders (common structures)
mega-ls /Marketing/
mega-ls /Templates/
mega-ls /Courses/
mega-ls /Swipe-Files/
```

Present the file listing in a clean format:

```
============================================
  MEGA CLOUD — Your Resources
============================================

  /Marketing/
    /Courses/           [X files, Y folders]
    /Templates/         [X files, Y folders]
    /Swipe-Files/       [X files, Y folders]
    /Brand-Assets/      [X files, Y folders]
    /Reference/         [X files, Y folders]

  Select a folder to browse deeper,
  or tell me what you're looking for.
============================================
```

#### Download Templates

```bash
# Download to local resources folder
mega-get /Marketing/Templates/ resources/mega-templates/
```

#### Download Courses

```bash
# Download to local resources folder
mega-get /Marketing/Courses/{course-name}/ resources/mega-courses/
```

#### Download Swipe Files

```bash
# Download to local resources folder
mega-get /Marketing/Swipe-Files/ resources/mega-swipe-files/
```

#### Sync Folder

```bash
# Set up sync between Mega and local folder
mega-sync resources/mega-sync/ /Marketing/
```

#### Upload Outputs

```bash
# Upload generated outputs to Mega for backup
mega-put output/ /Marketing/10x-Outputs/
```

#### Search Files

```bash
# Search for files by name
mega-find / --pattern="*keyword*"
```

### Step 5: Present Results

After any Mega operation:

1. Show what was downloaded/listed with file names and sizes.
2. For downloads: provide local file paths where resources were saved.
3. For uploads: confirm what was uploaded and the Mega path.
4. Offer to integrate downloaded resources into the workflow:

```
AskUserQuestion({
  questions: [{
    question: "What would you like to do with these resources?",
    header: "Next Steps",
    options: [
      { label: "Use as reference", description: "Keep as reference material for future agent tasks" },
      { label: "Feed into a campaign", description: "Use these resources to inform a marketing campaign" },
      { label: "Extract templates", description: "Parse templates and add to resources/templates/ for agent use" },
      { label: "Study and summarize", description: "Have the research analyst summarize key learnings" },
      { label: "Just browsing", description: "No further action needed" }
    ],
    multiSelect: false
  }]
})
```

### Step 6: Integration with Agents

If the user wants to use Mega resources in their workflow:

- **Feed into campaign**: Route to `/campaign` with the downloaded resources as context.
- **Extract templates**: Parse the downloaded files and save structured templates to `resources/templates/`.
- **Study and summarize**: Route to the `research-analyst` agent to analyze and summarize the materials.

### Examples

- `/mega` -- Show the Mega cloud menu
- `/mega browse` -- Browse Mega cloud files
- `/mega templates` -- Download marketing templates
- `/mega courses` -- Access marketing courses
- `/mega swipe` -- Download swipe files
- `/mega upload` -- Backup outputs to Mega
- `/mega search` -- Search for files in Mega

---

*Developed by 10x.in*
