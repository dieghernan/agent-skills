---
name: github-repo-triage
description: >-
  Audit and maintain a personal set of GitHub repositories with gh: normalize
  labels, classify issues and pull requests, review GitHub Discussions, close
  clearly resolved items, clean merged branches, and summarize repository state.
  Use when the user asks to review labels, unlabeled issues, open issues or PRs,
  Discussions answers, branch cleanup, pkgcheck issues, or repo-by-repo GitHub
  triage across many repositories.
compatibility: >-
  Requires the GitHub CLI (gh), authenticated, and PowerShell 7+ (pwsh)
  to run the bundled scripts/github-repo-triage.ps1 snapshot script.
---

# GitHub Repo Triage

## Overview

Use this skill for careful GitHub repository maintenance across a known set of
repositories. Prefer read-only audits first, then apply only clear changes. If a
case is ambiguous, report it instead of changing it.

This skill assumes the GitHub CLI (`gh`) is authenticated and available.

## Core Rules

- Use the GitHub skill or connector instructions first when available.
- Treat the repository list as explicit input. If absent, discover it from the
  user's profile README or ask for it.
- Work repo by repo when classification requires judgment.
- Read issue, PR or Discussion bodies and comments before changing labels or
  state.
- Preserve repo-specific labels when normalizing canonical labels.
- Do not close, delete branches, convert issues or mark Discussion answers
  unless the evidence is clear.
- For live changes, state what will change before applying when the action is
  destructive or hard to undo.

## Canonical Labels

Use `usethis` labels as the portable baseline:

- `breaking change :skull_and_crossbones:`
- `bug`
- `documentation`
- `feature`
- `upkeep`
- `wip`
- `good first issue :heart:`
- `help wanted :heart:`
- `reprex`
- `tidy-dev-day :nerd_face:`

Also include:

- `ai-assisted :robot:` for AI-assisted development or review.

Allowed repo-specific labels include labels such as `bot`, `dependencies`,
`github_actions`, `q&a :grey_question:`, `not-downloading`, package-domain
labels and GitHub default labels. Normalize their descriptions, but do not
delete them unless the user explicitly asks.

See [references/label-policy.md](references/label-policy.md) for the full
label policy: canonical names, colors, descriptions and normalization rules.

## Recommended Workflow

1. **Inventory**
   - List repositories, default branches, labels, open issues, open PRs and
     unlabeled issues/PRs.
   - Use `scripts/github-repo-triage.ps1` for repeatable snapshots.

2. **Label Audit**
   - Confirm all canonical labels exist with the canonical name, color and
     description.
   - Compare non-canonical labels by name and description.
   - Normalize obvious duplicates, e.g. `github-actions` vs `github_actions`.

3. **Issue and PR Classification**
   - Classify open and closed items by reading body and comments.
   - Add thematic labels conservatively.
   - For bot-authored items, add `bot`.
   - For dependency bump PRs, use `dependencies`; add `github_actions` when
     the changed files are GitHub Actions workflows or actions.

4. **Discussions**
   - Use GraphQL for Discussions.
   - For Q&A Discussions, mark an answer only when a specific comment clearly
     resolves the question.
   - If an issue was transferred to a Discussion, keep labels identical between
     the parent issue and the Discussion.
   - If there is no answer comment, do not manufacture one without user
     approval.

5. **Closing Issues**
   - Close only when there is a clear answer, duplicate, completed work or
     explicit maintainer decision.
   - Add a concise closing comment when useful for future readers.
   - Leave pkgcheck or monitor issues open when they contain actionable items,
     unless the user treats them as bot noise.

6. **Branch Cleanup**
   - Never delete default, protected, `gh-pages`, release/documentation or
     history branches unless explicitly requested.
   - Compare branch HEAD to the default branch.
   - Delete only branches with `ahead_by = 0`, no open PR and clear merge
     status (`behind` or `identical`).
   - Keep branches with no common ancestor or API comparison errors.

7. **Final Report**
   - Summarize changes made.
   - Report open items, unlabeled count and any skipped ambiguous cases.
   - Include links for user-actionable items.

## Scripts

Locate this installed skill directory and dot-source its bundled PowerShell
script. Set `$skillRoot` to that directory, not to the current repository:

```powershell
. (Join-Path $skillRoot "scripts/github-repo-triage.ps1")
```

Useful functions:

- `Get-GhRepoItemsAudit -Repos $repos`
- `Get-GhRepoBranchAudit -Repos $repos`
- `Remove-GhMergedBranches -Audit $audit -Delete`
- `Get-GhDiscussionAudit -Owner dieghernan -Name tidyterra`

All mutation helpers require an explicit switch such as `-Delete`.
