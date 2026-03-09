# Post-Task Completion Hook

## Trigger

This hook fires after any agent completes a task within the 10X Vibe Marketer system. It ensures outputs are properly saved, logged, and the summary is updated.

## Purpose

- Log completed agent work with timestamps and metadata
- Ensure all outputs are saved to the correct `output/` subdirectory
- Update the running summary log so the orchestrator and user have a clear record
- Track campaign progress when tasks are part of a multi-phase campaign

---

## Hook Actions

### Action 1: Validate Output Saved

After an agent completes a task, verify that the output has been saved to the correct location:

**Output Routing Rules:**

| Agent / Content Type | Save Location |
|---------------------|--------------|
| Blog posts, articles | `output/content/blog-posts/` |
| Email copy | `output/content/email-sequences/` |
| Social media posts | `output/content/social-media/` |
| Ad copy | `output/content/ad-copy/` |
| Landing page copy | `output/content/landing-pages/` |
| SEO audit reports | `output/reports/seo-audits/` |
| Competitor analysis | `output/reports/competitor-analysis/` |
| Analytics reports | `output/reports/analytics/` |
| General reports | `output/reports/` |
| Campaign deliverables | `output/campaigns/{campaign-name}/` |
| Content briefs | `output/briefs/` |
| Visual outputs | `output/visuals/{visual-type}/` |

**File Naming Convention:** `{content-type}-{topic-slug}-{YYYY-MM-DD}.md`

If the output was not saved, save it now to the correct location.

### Action 2: Log Task Completion

Append an entry to `output/logs/task-log.md` with the following format:

```markdown
## [{timestamp}] Task Completed

- **Agent:** {agent-name}
- **Task:** {task-description}
- **Campaign:** {campaign-name or "standalone"}
- **Phase:** {phase-number or "N/A"}
- **Output:** {file-path-to-saved-output}
- **Status:** Completed
- **Duration:** {estimated-time}

---
```

### Action 3: Update Summary Log

Update or create `output/logs/summary.md` with a running summary:

```markdown
# 10X Vibe Marketer - Activity Summary

Last updated: {timestamp}

## Active Campaigns

| Campaign | Template | Current Phase | Progress | Started |
|----------|----------|--------------|----------|---------|
| {name} | {template} | Phase {n} of {total} | {percentage}% | {date} |

## Recent Completions (Last 10)

| Time | Agent | Task | Output |
|------|-------|------|--------|
| {timestamp} | {agent} | {task-summary} | [{filename}]({path}) |

## Output Statistics

- Total tasks completed: {count}
- Blog posts created: {count}
- Reports generated: {count}
- Emails written: {count}
- Social posts created: {count}
- Visuals generated: {count}
```

### Action 4: Campaign Progress Tracking

If the completed task is part of a campaign:

1. Check if all tasks in the current phase are complete.
2. If the current phase is complete, update the campaign status to the next phase.
3. Notify the orchestrator that the phase is ready to advance.
4. If all phases are complete, mark the campaign as finished and generate a completion summary.

**Campaign progress file:** `output/campaigns/{campaign-name}/progress.md`

```markdown
# Campaign Progress: {campaign-name}

**Template:** {template-name}
**Started:** {date}
**Status:** {In Progress / Completed}

## Phase Progress

### Phase 1: {phase-name} - COMPLETED
- [x] Task 1.1: {description} - {agent} - {output-file}
- [x] Task 1.2: {description} - {agent} - {output-file}

### Phase 2: {phase-name} - IN PROGRESS
- [x] Task 2.1: {description} - {agent} - {output-file}
- [ ] Task 2.2: {description} - {agent} - Pending

### Phase 3: {phase-name} - NOT STARTED
- [ ] Task 3.1: {description} - {agent}
- [ ] Task 3.2: {description} - {agent}
```

### Action 5: Quality Check

Perform a basic quality check on the output:

- **Not empty:** Ensure the output file has meaningful content (not a placeholder).
- **Brand voice:** Confirm the output references or follows brand voice guidelines.
- **Format:** Verify the output uses the correct template if one was specified.

If quality issues are detected, flag them in the task log with a note for human review.

---

## Error Handling

If the hook encounters an error:
1. Log the error to `output/logs/error-log.md`.
2. Do not block the agent workflow -- log and continue.
3. Include the error details: timestamp, agent, task, error message.

---

*Developed by 10x.in*
